#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickStyle>
#include <QFont>

#ifdef AERIS_HAVE_KWINDOWSYSTEM
#include <KWindowEffects>
#include <QQuickWindow>
#endif

#include <cstdlib>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    QGuiApplication::setApplicationName("AERIS Desktop");
    QGuiApplication::setOrganizationName("AERIS OS");
    QQuickStyle::setStyle("Basic");

    QFont interfaceFont;
    interfaceFont.setFamilies({ "Inter", "Helvetica Neue", "Arial" });
    interfaceFont.setStyleStrategy(QFont::PreferAntialias);
    app.setFont(interfaceFont);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(EXIT_FAILURE); },
        Qt::QueuedConnection
    );

    engine.loadFromModule("AerisShell", "Main");

#ifdef AERIS_HAVE_KWINDOWSYSTEM
    for (QObject *object : engine.rootObjects()) {
        if (auto *window = qobject_cast<QQuickWindow *>(object)) {
            if (KWindowEffects::isEffectAvailable(KWindowEffects::BlurBehind))
                KWindowEffects::enableBlurBehind(window, true);
        }
    }
#endif
    return app.exec();
}
