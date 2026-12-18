// SPDX-License-Identifier: GPL-3.0-or-later
#pragma once

#include <QObject>
#include <QString>
#include <QtQml/qqmlregistration.h>

// Tur arayüzünün masaüstüyle konuştuğu tek yer: uygulama açma, Uygulama Mağazası'nda
// gösterme, bağlantı açma ve "tur görüldü" bilgisini saklama. Ayrıcalıklı işlem yapmaz.
class TourBackend : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

public:
    explicit TourBackend(QObject *parent = nullptr);

    // Uygulamanın .desktop dosyası sistemde var mı (ör. "org.roasd.RoMusic").
    Q_INVOKABLE bool isInstalled(const QString &desktopId) const;

    // Uygulamayı masaüstü girdisiyle başlatır; başarısızsa false döner.
    Q_INVOKABLE bool launch(const QString &desktopId);

    // Uygulama Mağazası'nda paketin sayfasını açar (org.projectro.RoStore.Navigation1).
    // Hizmet yanıt vermezse mağazayı düz olarak başlatır.
    Q_INVOKABLE void showInStore(const QString &packageId);

    // Yalnız https bağlantılarını açar.
    Q_INVOKABLE bool openUrl(const QString &url);

    // Tur bir kez görüldü; açılışta kendiliğinden başlatma bir daha gösterilmez.
    Q_INVOKABLE void markCompleted();

    static bool hasCompleted();
    static void resetCompleted();

    // Paket kimliği Uygulama Mağazası sözleşmesinin kurallarına uyuyor mu.
    static bool isValidPackageId(const QString &packageId);
    // Masaüstü kimliği güvenli mi (yol ayırıcı, boşluk vb. yok).
    static bool isValidDesktopId(const QString &desktopId);

    static QString desktopFilePath(const QString &desktopId);
};
