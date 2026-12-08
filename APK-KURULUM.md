# Android APK derleme

Bu paket mevcut Unity prototipini Android ARM64 (Android 8+) için yapılandırır. Tam sinematik oyun değildir; Unity derlemesi bu ortamda test edilmemiştir.

## GitHub
ZIP içeriğini (Assets, Packages, ProjectSettings ve gizli .github klasörü dahil) depo köküne yükleyin. Mac terminalinde:

```sh
git init
git add .
git commit -m 'Android APK setup'
git branch -M main
git remote add origin https://github.com/KULLANICI/DEPO.git
git push -u origin main
```

GameCI lisans kurulumunu https://game.ci/docs/github/activation/ adresinden tamamlayın. GitHub Settings > Secrets and variables > Actions bölümünde lisans türünüz için gereken UNITY_LICENSE, UNITY_EMAIL, UNITY_PASSWORD değerlerini ekleyin. Bunları kaynak koda yazmayın. Actions > Android APK > Run workflow. Başarılı olursa Artifacts > DrSena-Android dosyasını indirin ve ZIP içindeki APK'yı çıkarın.

## Yerel alternatif
Unity Hub ile 6000.0.38f1 ve Android Build Support, SDK/NDK, OpenJDK kurun. Projeyi açın. Dr Sena > Create prototype scene. File > Build Profiles > Android > Switch Platform > Build (APK, App Bundle kapalı). Alternatif olarak batchmode ile BuildClinic.Android çalıştırılabilir. APK debug imzalıdır, mağaza yayını için ayrıca imzalama gerekir.
