// SPDX-License-Identifier: GPL-3.0-or-later
#include "roassist/tourbackend.h"

#include <QDir>
#include <QFile>
#include <QStandardPaths>
#include <QTemporaryDir>
#include <QTest>

class TourBackendTest : public QObject
{
    Q_OBJECT

private slots:
    void initTestCase()
    {
        QStandardPaths::setTestModeEnabled(true);
    }

    void packageIds_data()
    {
        QTest::addColumn<QString>("id");
        QTest::addColumn<bool>("valid");
        QTest::newRow("music") << QStringLiteral("ro-music") << true;
        QTest::newRow("plus") << QStringLiteral("gtk+3") << true;
        QTest::newRow("empty") << QString() << false;
        QTest::newRow("dotdot") << QStringLiteral("ro..music") << false;
        QTest::newRow("space") << QStringLiteral("ro music") << false;
        QTest::newRow("slash") << QStringLiteral("ro/music") << false;
        QTest::newRow("unknown") << QStringLiteral("Unknown") << false;
        QTest::newRow("leading-dash") << QStringLiteral("-music") << false;
    }

    void packageIds()
    {
        QFETCH(QString, id);
        QFETCH(bool, valid);
        QCOMPARE(TourBackend::isValidPackageId(id), valid);
    }

    void desktopIds_data()
    {
        QTest::addColumn<QString>("id");
        QTest::addColumn<bool>("valid");
        QTest::newRow("reverse-dns") << QStringLiteral("org.roasd.RoMusic") << true;
        QTest::newRow("plain") << QStringLiteral("ro-gallery") << true;
        QTest::newRow("path") << QStringLiteral("../evil") << false;
        QTest::newRow("absolute") << QStringLiteral("/usr/bin/x") << false;
        QTest::newRow("plus") << QStringLiteral("a+b") << false;
    }

    void desktopIds()
    {
        QFETCH(QString, id);
        QFETCH(bool, valid);
        QCOMPARE(TourBackend::isValidDesktopId(id), valid);
    }

    void installedFollowsDesktopFile()
    {
        const QString dir = QStandardPaths::writableLocation(QStandardPaths::ApplicationsLocation);
        QVERIFY(QDir().mkpath(dir));
        const QString path = dir + QStringLiteral("/org.example.TourTest.desktop");
        QFile f(path);
        QVERIFY(f.open(QIODevice::WriteOnly));
        f.write("[Desktop Entry]\nType=Application\nName=Test\nExec=true\n");
        f.close();

        TourBackend backend;
        QVERIFY(backend.isInstalled(QStringLiteral("org.example.TourTest")));
        QVERIFY(!backend.isInstalled(QStringLiteral("org.example.Missing")));
        QVERIFY(!backend.isInstalled(QStringLiteral("../org.example.TourTest")));
        QFile::remove(path);
    }

    void onlyHttpsLinksOpen()
    {
        TourBackend backend;
        QVERIFY(!backend.openUrl(QStringLiteral("http://www.ro-asd.org")));
        QVERIFY(!backend.openUrl(QStringLiteral("file:///etc/passwd")));
        QVERIFY(!backend.openUrl(QStringLiteral("not a url")));
    }

    void completedFlagRoundTrip()
    {
        TourBackend::resetCompleted();
        QVERIFY(!TourBackend::hasCompleted());
        TourBackend backend;
        backend.markCompleted();
        QVERIFY(TourBackend::hasCompleted());
        TourBackend::resetCompleted();
        QVERIFY(!TourBackend::hasCompleted());
    }
};

QTEST_GUILESS_MAIN(TourBackendTest)
#include "tourbackend_test.moc"
