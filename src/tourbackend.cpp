// SPDX-License-Identifier: GPL-3.0-or-later
#include "roassist/tourbackend.h"

#include <QDBusConnection>
#include <QDBusMessage>
#include <QDBusPendingCallWatcher>
#include <QDBusPendingReply>
#include <QDesktopServices>
#include <QFileInfo>
#include <QProcess>
#include <QRegularExpression>
#include <QSettings>
#include <QStandardPaths>
#include <QUrl>

namespace {

constexpr auto kStoreDesktopId = "org.projectro.RoStore";
constexpr auto kStoreService = "org.projectro.RoStore";
constexpr auto kStorePath = "/org/projectro/RoStore/Navigation";
constexpr auto kStoreInterface = "org.projectro.RoStore.Navigation1";
// Uygulama Mağazası soğuk başlangıçta en çok 20 sn bekletir (docs/navigation/README.md).
constexpr int kStoreTimeoutMs = 25000;

QSettings makeSettings()
{
    return QSettings(QSettings::IniFormat, QSettings::UserScope,
                     QStringLiteral("Project-Ro-ASD"), QStringLiteral("ro-assist"));
}

} // namespace

TourBackend::TourBackend(QObject *parent)
    : QObject(parent)
{
}

bool TourBackend::isValidDesktopId(const QString &desktopId)
{
    static const QRegularExpression re(QStringLiteral("\\A[A-Za-z0-9][A-Za-z0-9._-]{0,127}\\z"));
    return re.match(desktopId).hasMatch() && !desktopId.contains(QStringLiteral(".."));
}

bool TourBackend::isValidPackageId(const QString &packageId)
{
    static const QRegularExpression re(QStringLiteral("\\A[A-Za-z0-9][A-Za-z0-9._+-]{0,127}\\z"));
    return re.match(packageId).hasMatch() && !packageId.contains(QStringLiteral(".."))
        && packageId.compare(QStringLiteral("unknown"), Qt::CaseInsensitive) != 0;
}

QString TourBackend::desktopFilePath(const QString &desktopId)
{
    if (!isValidDesktopId(desktopId)) {
        return {};
    }
    return QStandardPaths::locate(QStandardPaths::ApplicationsLocation,
                                  desktopId + QStringLiteral(".desktop"));
}

bool TourBackend::isInstalled(const QString &desktopId) const
{
    return !desktopFilePath(desktopId).isEmpty();
}

bool TourBackend::launch(const QString &desktopId)
{
    const QString path = desktopFilePath(desktopId);
    if (path.isEmpty()) {
        return false;
    }
    // KDE oturumunda kioclient, uygulamayı kendi masaüstü girdisiyle (Exec, simge,
    // başlangıç bildirimi) başlatır. KDE dışında gtk-launch yedektir.
    if (QProcess::startDetached(QStringLiteral("kioclient"), {QStringLiteral("exec"), path})) {
        return true;
    }
    return QProcess::startDetached(QStringLiteral("gtk-launch"), {desktopId});
}

void TourBackend::showInStore(const QString &packageId)
{
    if (!isValidPackageId(packageId)) {
        launch(QString::fromLatin1(kStoreDesktopId));
        return;
    }
    QDBusMessage call = QDBusMessage::createMethodCall(
        QString::fromLatin1(kStoreService), QString::fromLatin1(kStorePath),
        QString::fromLatin1(kStoreInterface), QStringLiteral("OpenPackage"));
    call << packageId << QString();
    auto *watcher = new QDBusPendingCallWatcher(
        QDBusConnection::sessionBus().asyncCall(call, kStoreTimeoutMs), this);
    connect(watcher, &QDBusPendingCallWatcher::finished, this, [this](QDBusPendingCallWatcher *w) {
        const QDBusPendingReply<> reply = *w;
        if (reply.isError()) {
            // Hizmet yok ya da paket bulunamadı: mağazayı en azından açık bırak.
            launch(QString::fromLatin1(kStoreDesktopId));
        }
        w->deleteLater();
    });
}

bool TourBackend::openUrl(const QString &url)
{
    const QUrl target(url);
    if (!target.isValid() || target.scheme() != QStringLiteral("https")) {
        return false;
    }
    return QDesktopServices::openUrl(target);
}

void TourBackend::markCompleted()
{
    QSettings s = makeSettings();
    s.setValue(QStringLiteral("welcome/completed"), true);
    s.sync();
}

bool TourBackend::hasCompleted()
{
    QSettings s = makeSettings();
    // autostart/welcomeShown: 0.2.x sürümlerinden kalan anahtar.
    return s.value(QStringLiteral("welcome/completed"),
                   s.value(QStringLiteral("autostart/welcomeShown"), false))
        .toBool();
}

void TourBackend::resetCompleted()
{
    QSettings s = makeSettings();
    s.setValue(QStringLiteral("welcome/completed"), false);
    s.remove(QStringLiteral("autostart/welcomeShown"));
    s.sync();
}
