# Dr. Sena — Dental Universe
Unity 6 (6000.0.38f1) başlangıç prototipi. Unity ile derlenip test edilmedi. Gerçekçi modeller, ses ve klinik doğruluk içermez.

## Kurulum
1. Unity Hub üzerinden belirtilen Unity sürümünü, Android Build Support, SDK/NDK ve OpenJDK modülleriyle kur.
2. ZIP'i aç; Unity Hub > Add > Add project from disk ile DrSena klasörünü seç.
3. Unity menüsünde Dr Sena > Create prototype scene seç. Play ile dene.
4. File > Build Profiles > Android > Switch Platform. Build ile APK oluştur. Alternatif: Unity komut satırında -batchmode -quit -projectPath <klasör> -buildTarget Android -executeMethod BuildClinic.Android -logFile build.log.
5. GitHub'da boş depo oluştur. ZIP içindeki klasörün içeriğini (Assets, Packages, ProjectSettings, .gitignore, README.md, ROADMAP.md) yükle. Unity açıldıktan sonra oluşan .meta dosyalarını da commit et. Library klasörünü yükleme.

## Mevcut prototip
Basit 3D klinik, 10 milyon TL, sınırsız para, koltuk satın alma, rastgele hasta ve 12 vaka etiketi, örnek beş aşamalı tedavi akışı, yerel kayıt, Furkan mesajı. Gerçek tedavi fiziği veya AI yok.
