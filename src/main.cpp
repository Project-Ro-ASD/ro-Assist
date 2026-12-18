// SPDX-License-Identifier: GPL-3.0-or-later
#include "roassist/tourbackend.h"

#include <QApplication>
#include <QCommandLineParser>
#include <QIcon>
#include <QLocale>
#include <QQmlApplicationEngine>
#include <QQuickWindow>
#include <QQuickStyle>
#include <QTimer>
#include <QTranslator>

namespace {

void configureDesktopIntegration(QApplication &app)
{
    QCoreApplication::setApplicationName(QStringLiteral("ro-assist"));
    QCoreApplication::setApplicationVersion(QStringLiteral(APP_VERSION));
    QCoreApplication::setOrganizationName(QStringLiteral("Project-Ro-ASD"));
    QCoreApplication::setOrganizationDomain(QStringLiteral("github.com/Project-Ro-ASD"));
    app.setDesktopFileName(QStringLiteral("ro-assist"));
    app.setWindowIcon(QIcon::fromTheme(QStringLiteral("ro-assist"),
                                       QIcon(QStringLiteral(":/brand/ro-assist.svg"))));

    // Plasma'da denetimler sistem temasından (Ro-Style) çizilsin.
    if (qEnvironmentVariableIsEmpty("QT_QUICK_CONTROLS_STYLE")) {
        QQuickStyle::setStyle(QStringLiteral("org.kde.desktop"));
    }
}

void installTranslation(QApplication &app, const QLocale &locale)
{
    auto *translator = new QTranslator(&app);
    // Çeviri yoksa kaynak dil (İngilizce) kalır.
    if (translator->load(locale, QStringLiteral("ro-assist"), QStringLiteral("_"),
                         QStringLiteral(":/i18n"))) {
        QCoreApplication::installTranslator(translator);
    }
    app.setLayoutDirection(locale.textDirection());
}

} // namespace

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);

    QCommandLineParser parser;
    parser.setApplicationDescription(QStringLiteral("Ro-ASD welcome tour"));
    parser.addHelpOption();
    parser.addVersionOption();
    const QCommandLineOption autostartOption(QStringLiteral("autostart"),
                                             QStringLiteral("Launch from the desktop autostart entry."));
    const QCommandLineOption smokeTestOption(QStringLiteral("smoke-test"),
                                             QStringLiteral("Walk through every page and exit."));
    const QCommandLineOption resetOption(QStringLiteral("reset-welcome"),
                                         QStringLiteral("Show the tour again on the next login."));
    const QCommandLineOption languageOption(QStringLiteral("language"),
                                            QStringLiteral("Interface language, for example tr or pt_BR."),
                                            QStringLiteral("code"));
    const QCommandLineOption pageOption(QStringLiteral("page"),
                                        QStringLiteral("Open the tour at this page (0 = welcome)."),
                                        QStringLiteral("index"));
    const QCommandLineOption screenshotOption(QStringLiteral("screenshot"),
                                              QStringLiteral("Save a window screenshot after a delay and exit (QA)."),
                                              QStringLiteral("file"));
    const QCommandLineOption delayOption(QStringLiteral("screenshot-delay"),
                                         QStringLiteral("Delay before --screenshot in milliseconds."),
                                         QStringLiteral("ms"), QStringLiteral("1500"));
    parser.addOptions({autostartOption, smokeTestOption, resetOption, languageOption, pageOption,
                       screenshotOption, delayOption});
    parser.process(app);

    if (parser.isSet(resetOption)) {
        TourBackend::resetCompleted();
        return 0;
    }
    if (parser.isSet(autostartOption) && TourBackend::hasCompleted()) {
        return 0;
    }

    configureDesktopIntegration(app);

    QLocale locale = QLocale::system();
    if (parser.isSet(languageOption)) {
        locale = QLocale(parser.value(languageOption));
        QLocale::setDefault(locale);
    }
    installTranslation(app, locale);

    QQmlApplicationEngine engine;
    engine.setInitialProperties({
        {QStringLiteral("startPage"), parser.value(pageOption).toInt()},
        {QStringLiteral("smokeTest"), parser.isSet(smokeTestOption)},
    });
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed, &app,
                     [] { QCoreApplication::exit(1); }, Qt::QueuedConnection);
    engine.loadFromModule("org.roasd.RoAssist", "Main");
    if (engine.rootObjects().isEmpty()) {
        return 1;
    }

    if (parser.isSet(screenshotOption)) {
        auto *window = qobject_cast<QQuickWindow *>(engine.rootObjects().constFirst());
        const QString file = parser.value(screenshotOption);
        QTimer::singleShot(parser.value(delayOption).toInt(), &app, [window, file] {
            const bool saved = window && window->grabWindow().save(file);
            QCoreApplication::exit(saved ? 0 : 4);
        });
    }

    if (parser.isSet(smokeTestOption)) {
        // Main.qml tüm sayfaları dolaşıp kendisi çıkar; takılırsa zaman aşımı hata sayılır.
        QTimer::singleShot(20000, &app, [] { QCoreApplication::exit(2); });
    }
    return app.exec();
}
