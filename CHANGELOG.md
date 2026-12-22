# Changelog

[English](#lang-en) | [Italiano](#lang-it) | [Bahasa Indonesia](#lang-id) | [Deutsch](#lang-de) | [Español](#lang-es) | [Français](#lang-fr) | [Polski](#lang-pl) | [Português](#lang-pt) | [Türkçe](#lang-tr) | [Tiếng Việt](#lang-vi) | [Русский](#lang-ru) | [اردو](#lang-ur) | [العربية](#lang-ar) | [فارسی](#lang-fa) | [मराठी](#lang-mr) | [हिन्दी](#lang-hi) | [বাংলা](#lang-bn) | [简体中文](#lang-zh) | [繁體中文](#lang-zh-Hant) | [日本語](#lang-ja) | [한국어](#lang-ko)

<a id="lang-en"></a>

## English

Version history of **KeePassGo** (formerly **KeePassMobile**) published on Google Play.
Starting from version `1.0.0`, every release is marked with a Git tag.

### 1.1.1 — 2026-12-22

- Fixed key file selection to accept `.keyx` files alongside `.key` on both Android and iOS, and updated the related error message across all 21 languages.
- Key file generation now creates **XML 2.0 (`.keyx`)** files by default (`keepass.keyx`) with a built-in SHA-256 integrity checksum instead of legacy `.key` (XML 1.00).

*Special thanks to Paolo.*

### 1.1.0 — 2026-12-19

- New configurable limit in **Settings → Security** for the generator: up to 65,536 characters for Passwords and up to 3,855 words for Passphrases (slider stays at 64 for convenience).
- Combined mode always within 65,536 characters, with independent preferences across tabs.
- Color-coded full-screen expandable preview with **Copy** and **Regenerate**.
- Visual improvements in Settings (bold values and more readable text).

*Special thanks to Bonfra and Fatima.*

### 1.0.0 — 2026-12-16

- **KeePassMobile** is now called **KeePassGo**.

*Special thanks to Dominik.*

### 0.5.0 — 2026-12-11

- New option in **Settings → Appearance**: *"Show one protected field at a time"*, to automatically hide other visible protected fields or TOTP codes (active when *"Hide passwords"* is enabled).

Summary of the first official release of KeePassMobile (secure KeePass KDBX 3.1–4.1 database management, no telemetry):

- Local files or WebDAV/SFTP sync with encrypted offline cache.
- Biometric unlock, TOTP (2FA), and autofill on Android.
- Password/passphrase generator and local credential security check.
- Groups, tags, templates, custom fields, and light/dark theme in 21 languages.

*Special thanks to Davide.*

### 0.4.2 — 2026-12-11

- Extension filtering and verification (`.kdbx` for databases, `.key` for key files) with dedicated messages.

### 0.4.1 — 2026-12-04

- Improved and standardized the floating action button (`+`) menu on the main screen and database views, with smoother animations and a better adaptive layout.
- Minor stability, accessibility, and resource management improvements.

### 0.4.0 — 2026-12-03

- New expandable quick menu on the **Open database** screen to create a database or open one from a file or server.
- Improved reliability of biometric unlock on Android when waking from the lock screen, preserving saved keys and allowing you to cancel or switch to your password right away.

### 0.3.0 — 2026-11-29

- Global multilingual support (21 languages) and RTL layout.
- Launch directly on the unlock screen of the last used database.
- Safer `.kdbx` file saving: post-write verification, recovery/export on error, attachment merging, and improved WebDAV checks.
- Fixed biometric unlock freezes on Android.
- Fixed bottom margin with the 3-button navigation bar on Android 15+.

### 0.2.0 — 2026-11-28

- Redesigned generator with Password, Passphrase, and Combined modes, color-coded preview, entropy bar, required characters, and editable counters.
- Square (1:1) cropping and clear error messages when importing custom icons.
- *"Empty recycle bin"* button with confirmation in the top bar.
- Expanded **Rifugio Aurora** demo database (colors, icons, favorites, templates, recycle bin, password check), auto-updated if unmodified.
- Reorganized settings and floating notifications.

*Special thanks to Fatima.*

### 0.1.0 — 2026-11-27

First release of KeePassMobile:

- Offline KeePass (`.kdbx`) database management with local encryption and key file support.
- Biometric unlock via Android Keystore, screen protection, and automatic clipboard clearing.
- Android Autofill for apps and browsers.
- Password generator, local security check, and TOTP codes with QR scanning.
- WebDAV (HTTPS) and SFTP synchronization with encrypted offline cache.
- Interface in Italian and English.

<a id="lang-it"></a>

## Italiano

Cronologia delle versioni di **KeePassGo** (in precedenza **KeePassMobile**) pubblicate su Google Play.
A partire dalla versione `1.0.0` ogni rilascio è contrassegnato da un tag Git.

### 1.1.1 — 2026-12-22

- Corretta la selezione dei file chiave per accettare i file `.keyx` oltre ai `.key` su Android e iOS, con relativo messaggio d'errore aggiornato in tutte le 21 lingue.
- La generazione dei file chiave crea ora di default file **XML 2.0 (`.keyx`)** (`keepass.keyx`) con checksum di integrità SHA-256 al posto del vecchio formato `.key` (XML 1.00).

*Un ringraziamento speciale a Paolo.*

### 1.1.0 — 2026-12-19

- Nuovo limite configurabile in **Impostazioni → Sicurezza** per il generatore: fino a 65.536 caratteri per Password e fino a 3.855 parole per Passphrase (lo slider resta fermo a 64 per comodità).
- Modalità Combinata sempre entro i 65.536 caratteri e preferenze indipendenti tra le schede.
- Anteprima espandibile a schermo intero a colori con **Copia** e **Rigenera**.
- Miglioramenti grafici nelle Impostazioni (valori in grassetto e testi più leggibili).

*Un ringraziamento speciale a Bonfra e Fatima.*

### 1.0.0 — 2026-12-16

- **KeePassMobile** ora si chiama **KeePassGo**.

*Un ringraziamento speciale a Dominik.*

### 0.5.0 — 2026-12-11

- Nuova opzione in **Impostazioni → Aspetto**: *"Mostra un campo protetto alla volta"*, per nascondere automaticamente altri campi protetti o codici TOTP già visibili (attiva quando *"Nascondi le password"* è abilitato).

Riepilogo del primo rilascio ufficiale di KeePassMobile (gestione sicura di database KeePass KDBX 3.1–4.1, senza telemetria):

- File locali o sincronizzazione WebDAV/SFTP con cache offline cifrata.
- Sblocco biometrico, TOTP (2FA) e compilazione automatica su Android.
- Generatore di password/passphrase e controllo locale della sicurezza delle credenziali.
- Gruppi, tag, modelli, campi personalizzati e tema chiaro/scuro in 21 lingue.

*Un ringraziamento speciale a Davide.*

### 0.4.2 — 2026-12-11

- Filtro e verifica dell'estensione (`.kdbx` per i database, `.key` per i file chiave) con messaggi dedicati.

### 0.4.1 — 2026-12-04

- Migliorato e uniformato il menu del pulsante flottante (`+`) nella schermata principale e nelle viste del database, con animazioni più fluide e un layout adattivo migliore.
- Piccoli miglioramenti di stabilità, accessibilità e gestione delle risorse.

### 0.4.0 — 2026-12-03

- Nuovo menu rapido espandibile nella schermata **Apri database** per creare un database o aprirne uno da file o da server.
- Migliorata l'affidabilità dello sblocco biometrico su Android al risveglio dallo schermo bloccato, preservando le chiavi salvate e consentendo di annullare o passare subito alla password.

### 0.3.0 — 2026-11-29

- Supporto multilingua globale (21 lingue) e layout RTL.
- Avvio diretto sulla schermata di sblocco dell'ultimo database usato.
- Maggiore sicurezza nel salvataggio dei file `.kdbx`: verifica dopo la scrittura, recupero/esportazione in caso di errore, merge degli allegati e controlli WebDAV migliorati.
- Risolti blocchi dello sblocco biometrico su Android.
- Corretto il margine inferiore con barra di navigazione a 3 tasti su Android 15+.

### 0.2.0 — 2026-11-28

- Generatore rinnovato con modalità Password, Passphrase e Combinata, anteprima a colori, barra dell'entropia, caratteri obbligatori e contatori modificabili.
- Ritaglio quadrato (1:1) ed errori chiari nell'importazione di icone personalizzate.
- Pulsante *"Svuota cestino"* con conferma nella barra in alto.
- Database demo **Rifugio Aurora** ampliato (colori, icone, preferiti, modelli, cestino, controllo password), auto-aggiornato se intatto.
- Impostazioni riorganizzate e notifiche flottanti.

*Un ringraziamento speciale a Fatima.*

### 0.1.0 — 2026-11-27

Prima versione di KeePassMobile:

- Gestione offline di database KeePass (`.kdbx`) con cifratura locale e supporto file chiave.
- Sblocco biometrico tramite Android Keystore, protezione schermo e pulizia automatica degli appunti.
- Compilazione automatica Android (Autofill) per app e browser.
- Generatore di password, verifica locale della sicurezza e codici TOTP con scansione QR.
- Sincronizzazione WebDAV (HTTPS) e SFTP con cache offline cifrata.
- Interfaccia in italiano e inglese.

<a id="lang-id"></a>

## Bahasa Indonesia

Riwayat versi **KeePassGo** (sebelumnya **KeePassMobile**) yang diterbitkan di Google Play.
Mulai versi `1.0.0`, setiap rilis ditandai dengan tag Git.

### 1.1.1 — 2026-12-22

- Memperbaiki pemilihan berkas kunci agar menerima `.keyx` selain `.key` di Android dan iOS, serta memperbarui pesan kesalahan terkait dalam 21 bahasa.
- Pembuatan berkas kunci kini menghasilkan format **XML 2.0 (`.keyx`)** secara default (`keepass.keyx`) dengan checksum integritas SHA-256 menggantikan `.key` lama (XML 1.00).

*Terima kasih khusus kepada Paolo.*

### 1.1.0 — 2026-12-19

- Batas baru yang dapat dikonfigurasi di **Pengaturan → Keamanan** untuk generator: hingga 65.536 karakter untuk Kata Sandi dan hingga 3.855 kata untuk Frasa Sandi (penggeser tetap di 64 demi kemudahan).
- Mode Gabungan selalu dalam batas 65.536 karakter, dengan preferensi terpisah di setiap tab.
- Pratinjau layar penuh yang dapat diperluas dengan kode warna serta tombol **Salin** dan **Buat ulang**.
- Peningkatan tampilan di Pengaturan (nilai dicetak tebal dan teks lebih mudah dibaca).

*Terima kasih khusus kepada Bonfra dan Fatima.*

### 1.0.0 — 2026-12-16

- **KeePassMobile** kini bernama **KeePassGo**.

*Terima kasih khusus kepada Dominik.*

### 0.5.0 — 2026-12-11

- Opsi baru di **Pengaturan → Tampilan**: *"Tampilkan satu isian terlindungi sekaligus"*, untuk menyembunyikan secara otomatis isian terlindungi atau kode TOTP lain yang sedang terlihat (aktif saat *"Sembunyikan kata sandi"* diaktifkan).

Ringkasan rilis resmi pertama KeePassMobile (pengelolaan basis data KeePass KDBX 3.1–4.1 yang aman, tanpa telemetri):

- File lokal atau sinkronisasi WebDAV/SFTP dengan cache offline terenkripsi.
- Buka kunci biometrik, TOTP (2FA), dan isi otomatis di Android.
- Generator kata sandi/frasa sandi dan pemeriksaan keamanan kredensial lokal.
- Grup, tag, templat, kolom kustom, dan tema terang/gelap dalam 21 bahasa.

*Terima kasih khusus kepada Davide.*

### 0.4.2 — 2026-12-11

- Penyaringan dan verifikasi ekstensi (`.kdbx` untuk basis data, `.key` untuk file kunci) dengan pesan khusus.

### 0.4.1 — 2026-12-04

- Menyempurnakan dan menyeragamkan menu tombol mengambang (`+`) di layar utama dan tampilan basis data, dengan animasi lebih halus dan tata letak adaptif yang lebih baik.
- Peningkatan kecil pada stabilitas, aksesibilitas, dan pengelolaan sumber daya.

### 0.4.0 — 2026-12-03

- Menu cepat baru yang dapat diperluas di layar **Buka basis data** untuk membuat basis data atau membukanya dari file atau server.
- Meningkatkan keandalan buka kunci biometrik di Android saat bangun dari layar terkunci, dengan tetap menjaga kunci tersimpan serta memungkinkan Anda membatalkan atau langsung beralih ke kata sandi.

### 0.3.0 — 2026-11-29

- Dukungan multibahasa global (21 bahasa) dan tata letak RTL.
- Mulai langsung di layar buka kunci basis data yang terakhir digunakan.
- Penyimpanan file `.kdbx` lebih aman: verifikasi setelah penulisan, pemulihan/ekspor saat terjadi kesalahan, penggabungan lampiran, dan pemeriksaan WebDAV yang ditingkatkan.
- Memperbaiki pembekuan buka kunci biometrik di Android.
- Memperbaiki margin bawah dengan bilah navigasi 3 tombol di Android 15+.

### 0.2.0 — 2026-11-28

- Generator yang diperbarui dengan mode Kata Sandi, Frasa Sandi, dan Gabungan, pratinjau berwarna, bilah entropi, karakter wajib, dan penghitung yang dapat diedit.
- Pemotongan persegi (1:1) dan pesan kesalahan yang jelas saat mengimpor ikon kustom.
- Tombol *"Kosongkan tempat sampah"* dengan konfirmasi di bilah atas.
- Basis data demo **Rifugio Aurora** diperluas (warna, ikon, favorit, templat, tempat sampah, pemeriksaan kata sandi), diperbarui otomatis jika belum diubah.
- Pengaturan ditata ulang dan notifikasi mengambang.

*Terima kasih khusus kepada Fatima.*

### 0.1.0 — 2026-11-27

Rilis pertama KeePassMobile:

- Pengelolaan basis data KeePass (`.kdbx`) offline dengan enkripsi lokal dan dukungan file kunci.
- Buka kunci biometrik melalui Android Keystore, perlindungan layar, dan pembersihan papan klip otomatis.
- Isi otomatis Android (Autofill) untuk aplikasi dan browser.
- Generator kata sandi, pemeriksaan keamanan lokal, dan kode TOTP dengan pemindaian QR.
- Sinkronisasi WebDAV (HTTPS) dan SFTP dengan cache offline terenkripsi.
- Antarmuka dalam bahasa Italia dan Inggris.

<a id="lang-de"></a>

## Deutsch

Versionsverlauf von **KeePassGo** (zuvor **KeePassMobile**), veröffentlicht bei Google Play.
Ab Version `1.0.0` ist jede Veröffentlichung mit einem Git-Tag versehen.

### 1.1.1 — 2026-12-22

- Schlüsseldatei-Auswahl korrigiert: Neben `.key` werden auf Android und iOS nun auch `.keyx`-Dateien akzeptiert; die zugehörige Fehlermeldung wurde in allen 21 Sprachen aktualisiert.
- Die Erstellung von Schlüsseldateien erzeugt jetzt standardmäßig **XML 2.0 (`.keyx`)** (`keepass.keyx`) mit SHA-256-Integritätsprüfsumme statt des alten `.key`-Formats (XML 1.00).

*Besonderer Dank an Paolo.*

### 1.1.0 — 2026-12-19

- Neues konfigurierbares Limit unter **Einstellungen → Sicherheit** für den Generator: bis zu 65.536 Zeichen für Passwörter und bis zu 3.855 Wörter für Passphrases (der Schieberegler bleibt der Einfachheit halber bei 64).
- Kombinierter Modus stets innerhalb von 65.536 Zeichen, mit unabhängigen Einstellungen je Tab.
- Farbig hervorgehobene, im Vollbild erweiterbare Vorschau mit **Kopieren** und **Neu generieren**.
- Optische Verbesserungen in den Einstellungen (fettgedruckte Werte und besser lesbare Texte).

*Besonderer Dank an Bonfra und Fatima.*

### 1.0.0 — 2026-12-16

- **KeePassMobile** heißt jetzt **KeePassGo**.

*Besonderer Dank an Dominik.*

### 0.5.0 — 2026-12-11

- Neue Option unter **Einstellungen → Darstellung**: *„Nur ein geschütztes Feld gleichzeitig anzeigen“*, um andere sichtbare geschützte Felder oder TOTP-Codes automatisch auszublenden (aktiv, wenn *„Passwörter ausblenden“* aktiviert ist).

Zusammenfassung der ersten offiziellen Veröffentlichung von KeePassMobile (sichere Verwaltung von KeePass-Datenbanken KDBX 3.1–4.1, ohne Telemetrie):

- Lokale Dateien oder WebDAV/SFTP-Synchronisierung mit verschlüsseltem Offline-Cache.
- Biometrische Entsperrung, TOTP (2FA) und Autofill unter Android.
- Passwort-/Passphrase-Generator und lokale Sicherheitsprüfung von Zugangsdaten.
- Gruppen, Tags, Vorlagen, benutzerdefinierte Felder sowie helles/dunkles Design in 21 Sprachen.

*Besonderer Dank an Davide.*

### 0.4.2 — 2026-12-11

- Filterung und Prüfung der Dateiendung (`.kdbx` für Datenbanken, `.key` für Schlüsseldateien) mit eigenen Hinweismeldungen.

### 0.4.1 — 2026-12-04

- Das Menü des schwebenden Aktionsbuttons (`+`) auf dem Hauptbildschirm und in den Datenbankansichten wurde verbessert und vereinheitlicht, mit flüssigeren Animationen und einem besseren adaptiven Layout.
- Kleinere Verbesserungen bei Stabilität, Barrierefreiheit und Ressourcenverwaltung.

### 0.4.0 — 2026-12-03

- Neues ausklappbares Schnellmenü auf dem Bildschirm **Datenbank öffnen**, um eine Datenbank zu erstellen oder aus einer Datei bzw. von einem Server zu öffnen.
- Verbesserte Zuverlässigkeit der biometrischen Entsperrung unter Android beim Aufwecken aus dem Sperrbildschirm; gespeicherte Schlüssel bleiben erhalten und es lässt sich sofort abbrechen oder zum Passwort wechseln.

### 0.3.0 — 2026-11-29

- Weltweite Mehrsprachigkeit (21 Sprachen) und RTL-Layout.
- Direkter Start auf dem Entsperrbildschirm der zuletzt verwendeten Datenbank.
- Mehr Sicherheit beim Speichern von `.kdbx`-Dateien: Prüfung nach dem Schreibvorgang, Wiederherstellung/Export im Fehlerfall, Zusammenführen von Anhängen und verbesserte WebDAV-Prüfungen.
- Hänger bei der biometrischen Entsperrung unter Android behoben.
- Unterer Rand bei 3-Tasten-Navigationsleiste ab Android 15 korrigiert.

### 0.2.0 — 2026-11-28

- Überarbeiteter Generator mit den Modi Passwort, Passphrase und Kombiniert, farbiger Vorschau, Entropie-Balken, Pflichtzeichen und bearbeitbaren Zählern.
- Quadratischer Zuschnitt (1:1) und klare Fehlermeldungen beim Import benutzerdefinierter Symbole.
- Schaltfläche *„Papierkorb leeren“* mit Bestätigung in der oberen Leiste.
- Erweiterte Demo-Datenbank **Rifugio Aurora** (Farben, Symbole, Favoriten, Vorlagen, Papierkorb, Passwortprüfung), wird automatisch aktualisiert, sofern unverändert.
- Neu organisierte Einstellungen und schwebende Benachrichtigungen.

*Besonderer Dank an Fatima.*

### 0.1.0 — 2026-11-27

Erste Version von KeePassMobile:

- Offline-Verwaltung von KeePass-Datenbanken (`.kdbx`) mit lokaler Verschlüsselung und Unterstützung für Schlüsseldateien.
- Biometrische Entsperrung über den Android Keystore, Bildschirmschutz und automatisches Leeren der Zwischenablage.
- Android-Autofill für Apps und Browser.
- Passwortgenerator, lokale Sicherheitsprüfung und TOTP-Codes mit QR-Scan.
- WebDAV- (HTTPS) und SFTP-Synchronisierung mit verschlüsseltem Offline-Cache.
- Oberfläche auf Italienisch und Englisch.

<a id="lang-es"></a>

## Español

Historial de versiones de **KeePassGo** (anteriormente **KeePassMobile**) publicadas en Google Play.
A partir de la versión `1.0.0`, cada lanzamiento está marcado con una etiqueta de Git.

### 1.1.1 — 2026-12-22

- Se corrigió la selección de archivos de clave para aceptar archivos `.keyx` además de `.key` en Android e iOS, y se actualizó el mensaje de error en los 21 idiomas.
- La generación de archivos de clave ahora crea por defecto archivos **XML 2.0 (`.keyx`)** (`keepass.keyx`) con suma de comprobación SHA-256 en lugar del antiguo formato `.key` (XML 1.00).

*Un agradecimiento especial a Paolo.*

### 1.1.0 — 2026-12-19

- Nuevo límite configurable en **Ajustes → Seguridad** para el generador: hasta 65.536 caracteres para Contraseña y hasta 3.855 palabras para Frase de contraseña (el control deslizante permanece en 64 por comodidad).
- Modo Combinada siempre dentro de 65.536 caracteres y preferencias independientes entre pestañas.
- Vista previa ampliable a pantalla completa en colores con **Copiar** y **Regenerar**.
- Mejoras visuales en Ajustes (valores en negrita y textos más legibles).

*Un agradecimiento especial a Bonfra y Fatima.*

### 1.0.0 — 2026-12-16

- **KeePassMobile** ahora se llama **KeePassGo**.

*Un agradecimiento especial a Dominik.*

### 0.5.0 — 2026-12-11

- Nueva opción en **Ajustes → Apariencia**: *«Mostrar un campo protegido a la vez»*, para ocultar automáticamente otros campos protegidos o códigos TOTP ya visibles (activa cuando *«Ocultar contraseñas»* está habilitado).

Resumen del primer lanzamiento oficial de KeePassMobile (gestión segura de bases de datos KeePass KDBX 3.1–4.1, sin telemetría):

- Archivos locales o sincronización WebDAV/SFTP con caché sin conexión cifrada.
- Desbloqueo biométrico, TOTP (2FA) y autorrelleno en Android.
- Generador de contraseñas/frases de contraseña y comprobación local de seguridad de las credenciales.
- Grupos, etiquetas, plantillas, campos personalizados y tema claro/oscuro en 21 idiomas.

*Un agradecimiento especial a Davide.*

### 0.4.2 — 2026-12-11

- Filtro y verificación de la extensión (`.kdbx` para bases de datos, `.key` para archivos de clave) con mensajes dedicados.

### 0.4.1 — 2026-12-04

- Se ha mejorado y unificado el menú del botón flotante (`+`) en la pantalla principal y en las vistas de la base de datos, con animaciones más fluidas y un mejor diseño adaptable.
- Pequeñas mejoras de estabilidad, accesibilidad y gestión de recursos.

### 0.4.0 — 2026-12-03

- Nuevo menú rápido desplegable en la pantalla **Abrir base de datos** para crear una base de datos o abrir una desde un archivo o servidor.
- Se ha mejorado la fiabilidad del desbloqueo biométrico en Android al reactivar el dispositivo desde la pantalla de bloqueo, preservando las claves guardadas y permitiendo cancelar o pasar enseguida a la contraseña.

### 0.3.0 — 2026-11-29

- Soporte multilingüe global (21 idiomas) y diseño RTL.
- Inicio directo en la pantalla de desbloqueo de la última base de datos utilizada.
- Mayor seguridad al guardar archivos `.kdbx`: verificación tras la escritura, recuperación/exportación en caso de error, fusión de adjuntos y comprobaciones de WebDAV mejoradas.
- Corregidos bloqueos del desbloqueo biométrico en Android.
- Corregido el margen inferior con barra de navegación de 3 botones en Android 15+.

### 0.2.0 — 2026-11-28

- Generador renovado con modos Contraseña, Frase de contraseña y Combinada, vista previa en colores, barra de entropía, caracteres obligatorios y contadores editables.
- Recorte cuadrado (1:1) y errores claros al importar iconos personalizados.
- Botón *«Vaciar papelera»* con confirmación en la barra superior.
- Base de datos de demostración **Rifugio Aurora** ampliada (colores, iconos, favoritos, plantillas, papelera, comprobación de contraseñas), actualizada automáticamente si está intacta.
- Ajustes reorganizados y notificaciones flotantes.

*Un agradecimiento especial a Fatima.*

### 0.1.0 — 2026-11-27

Primera versión de KeePassMobile:

- Gestión sin conexión de bases de datos KeePass (`.kdbx`) con cifrado local y soporte para archivos de clave.
- Desbloqueo biométrico mediante Android Keystore, protección de pantalla y borrado automático del portapapeles.
- Autorrelleno de Android (Autofill) para aplicaciones y navegadores.
- Generador de contraseñas, comprobación local de seguridad y códigos TOTP con escaneo QR.
- Sincronización WebDAV (HTTPS) y SFTP con caché sin conexión cifrada.
- Interfaz en italiano e inglés.

<a id="lang-fr"></a>

## Français

Historique des versions de **KeePassGo** (anciennement **KeePassMobile**) publiées sur Google Play.
À partir de la version `1.0.0`, chaque publication est marquée par un tag Git.

### 1.1.1 — 2026-12-22

- Correction de la sélection des fichiers clés afin d'accepter les fichiers `.keyx` en plus de `.key` sur Android et iOS, avec mise à jour du message d'erreur dans les 21 langues.
- La génération de fichiers clés crée désormais par défaut des fichiers **XML 2.0 (`.keyx`)** (`keepass.keyx`) avec somme de contrôle SHA-256 à la place de l'ancien format `.key` (XML 1.00).

*Un merci tout particulier à Paolo.*

### 1.1.0 — 2026-12-19

- Nouvelle limite configurable dans **Paramètres → Sécurité** pour le générateur : jusqu’à 65 536 caractères pour Mot de passe et jusqu’à 3 855 mots pour Phrase secrète (le curseur reste fixé à 64 pour plus de confort).
- Mode Combiné toujours limité à 65 536 caractères, avec des préférences indépendantes entre les onglets.
- Aperçu extensible en plein écran en couleur avec **Copier** et **Régénérer**.
- Améliorations graphiques dans les Paramètres (valeurs en gras et textes plus lisibles).

*Un merci tout particulier à Bonfra et Fatima.*

### 1.0.0 — 2026-12-16

- **KeePassMobile** s’appelle désormais **KeePassGo**.

*Un merci tout particulier à Dominik.*

### 0.5.0 — 2026-12-11

- Nouvelle option dans **Paramètres → Apparence** : *« Afficher un seul champ protégé à la fois »*, pour masquer automatiquement les autres champs protégés ou codes TOTP déjà visibles (active lorsque *« Masquer les mots de passe »* est activé).

Résumé de la première version officielle de KeePassMobile (gestion sécurisée de bases KeePass KDBX 3.1–4.1, sans télémétrie) :

- Fichiers locaux ou synchronisation WebDAV/SFTP avec cache hors ligne chiffré.
- Déverrouillage biométrique, TOTP (2FA) et saisie automatique sur Android.
- Générateur de mots de passe/phrases secrètes et vérification locale de la sécurité des identifiants.
- Groupes, étiquettes, modèles, champs personnalisés et thème clair/sombre en 21 langues.

*Un merci tout particulier à Davide.*

### 0.4.2 — 2026-12-11

- Filtrage et vérification de l’extension (`.kdbx` pour les bases de données, `.key` pour les fichiers clés) avec messages dédiés.

### 0.4.1 — 2026-12-04

- Amélioration et harmonisation du menu du bouton flottant (`+`) sur l’écran principal et dans les vues de la base, avec des animations plus fluides et une meilleure mise en page adaptative.
- Petites améliorations de stabilité, d’accessibilité et de gestion des ressources.

### 0.4.0 — 2026-12-03

- Nouveau menu rapide déroulant sur l’écran **Ouvrir une base** pour créer une base ou en ouvrir une depuis un fichier ou un serveur.
- Fiabilité accrue du déverrouillage biométrique sur Android au réveil de l’écran verrouillé, tout en préservant les clés enregistrées et en permettant d’annuler ou de passer immédiatement au mot de passe.

### 0.3.0 — 2026-11-29

- Prise en charge multilingue globale (21 langues) et mise en page RTL.
- Démarrage direct sur l’écran de déverrouillage de la dernière base utilisée.
- Enregistrement plus sûr des fichiers `.kdbx` : vérification après écriture, récupération/export en cas d’erreur, fusion des pièces jointes et contrôles WebDAV améliorés.
- Correction de blocages du déverrouillage biométrique sur Android.
- Correction de la marge inférieure avec la barre de navigation à 3 boutons sur Android 15+.

### 0.2.0 — 2026-11-28

- Générateur repensé avec modes Mot de passe, Phrase secrète et Combiné, aperçu en couleur, barre d’entropie, caractères obligatoires et compteurs modifiables.
- Recadrage carré (1:1) et messages d’erreur clairs lors de l’importation d’icônes personnalisées.
- Bouton *« Vider la corbeille »* avec confirmation dans la barre supérieure.
- Base de démonstration **Rifugio Aurora** enrichie (couleurs, icônes, favoris, modèles, corbeille, contrôle des mots de passe), mise à jour automatiquement si intacte.
- Paramètres réorganisés et notifications flottantes.

*Un merci tout particulier à Fatima.*

### 0.1.0 — 2026-11-27

Première version de KeePassMobile :

- Gestion hors ligne de bases KeePass (`.kdbx`) avec chiffrement local et prise en charge des fichiers clés.
- Déverrouillage biométrique via Android Keystore, protection d’écran et vidage automatique du presse-papiers.
- Saisie automatique Android (Autofill) pour les applications et navigateurs.
- Générateur de mots de passe, vérification locale de la sécurité et codes TOTP avec scan QR.
- Synchronisation WebDAV (HTTPS) et SFTP avec cache hors ligne chiffré.
- Interface en italien et en anglais.

<a id="lang-pl"></a>

## Polski

Historia wersji **KeePassGo** (wcześniej **KeePassMobile**) opublikowanych w Google Play.
Od wersji `1.0.0` każde wydanie jest oznaczone tagiem Git.

### 1.1.1 — 2026-12-22

- Poprawiono wybór plików kluczy, aby akceptować pliki `.keyx` obok `.key` na Androidzie i iOS, oraz zaktualizowano odpowiedni komunikat błędu we wszystkich 21 językach.
- Generowanie plików kluczy tworzy teraz domyślnie pliki **XML 2.0 (`.keyx`)** (`keepass.keyx`) z sumą kontrolną SHA-256 zamiast starszego formatu `.key` (XML 1.00).

*Szczególne podziękowania dla Paolo.*

### 1.1.0 — 2026-12-19

- Nowy konfigurowalny limit w **Ustawienia → Bezpieczeństwo** dla generatora: do 65 536 znaków dla haseł i do 3 855 słów dla fraz hasłowych (suwak pozostaje na 64 dla wygody).
- Tryb Łączone zawsze w granicach 65 536 znaków, z niezależnymi preferencjami między kartami.
- Kolorowy podgląd rozszerzany na pełny ekran z przyciskami **Kopiuj** i **Wygeneruj ponownie**.
- Poprawki wizualne w Ustawieniach (pogrubione wartości i czytelniejsze teksty).

*Szczególne podziękowania dla Bonfry i Fatimy.*

### 1.0.0 — 2026-12-16

- **KeePassMobile** nazywa się teraz **KeePassGo**.

*Szczególne podziękowania dla Dominika.*

### 0.5.0 — 2026-12-11

- Nowa opcja w **Ustawienia → Wygląd**: *„Pokazuj jedno chronione pole naraz”*, automatycznie ukrywająca inne widoczne pola chronione lub kody TOTP (aktywna, gdy włączone jest *„Ukrywaj hasła”*).

Podsumowanie pierwszego oficjalnego wydania KeePassMobile (bezpieczne zarządzanie bazami danych KeePass KDBX 3.1–4.1, bez telemetrii):

- Pliki lokalne lub synchronizacja WebDAV/SFTP z szyfrowaną pamięcią podręczną offline.
- Odblokowanie biometryczne, TOTP (2FA) i autouzupełnianie na Androidzie.
- Generator haseł/fraz hasłowych i lokalna kontrola bezpieczeństwa poświadczeń.
- Grupy, tagi, szablony, pola niestandardowe oraz jasny/ciemny motyw w 21 językach.

*Szczególne podziękowania dla Davide.*

### 0.4.2 — 2026-12-11

- Filtrowanie i weryfikacja rozszerzenia (`.kdbx` dla baz danych, `.key` dla plików klucza) z dedykowanymi komunikatami.

### 0.4.1 — 2026-12-04

- Ulepszono i ujednolicono menu pływającego przycisku (`+`) na ekranie głównym oraz w widokach bazy danych, z płynniejszymi animacjami i lepszym układem adaptacyjnym.
- Drobne poprawki stabilności, dostępności i zarządzania zasobami.

### 0.4.0 — 2026-12-03

- Nowe rozwijane szybkie menu na ekranie **Otwórz bazę danych** pozwalające utworzyć bazę lub otworzyć ją z pliku albo serwera.
- Poprawiono niezawodność odblokowania biometrycznego na Androidzie po wybudzeniu z ekranu blokady, z zachowaniem zapisanych kluczy oraz możliwością anulowania lub natychmiastowego przejścia do hasła.

### 0.3.0 — 2026-11-29

- Globalna obsługa wielu języków (21 języków) i układu RTL.
- Bezpośrednie uruchamianie na ekranie odblokowania ostatnio używanej bazy danych.
- Większe bezpieczeństwo zapisu plików `.kdbx`: weryfikacja po zapisie, odzyskiwanie/eksport w razie błędu, scalanie załączników i ulepszone sprawdzenia WebDAV.
- Naprawiono zawieszanie się odblokowania biometrycznego na Androidzie.
- Poprawiono dolny margines przy 3-przyciskowym pasku nawigacji w Androidzie 15+.

### 0.2.0 — 2026-11-28

- Odświeżony generator z trybami Hasło, Fraza hasłowa i Łączone, kolorowym podglądem, paskiem entropii, wymaganymi znakami i edytowalnymi licznikami.
- Kwadratowe kadrowanie (1:1) i jasne komunikaty błędów przy imporcie niestandardowych ikon.
- Przycisk *„Opróżnij kosz”* z potwierdzeniem na górnym pasku.
- Rozbudowana baza demonstracyjna **Rifugio Aurora** (kolory, ikony, ulubione, szablony, kosz, kontrola haseł), aktualizowana automatycznie, jeśli nie została zmieniona.
- Przeorganizowane ustawienia i pływające powiadomienia.

*Szczególne podziękowania dla Fatimy.*

### 0.1.0 — 2026-11-27

Pierwsza wersja KeePassMobile:

- Zarządzanie bazami danych KeePass (`.kdbx`) offline z lokalnym szyfrowaniem i obsługą plików klucza.
- Odblokowanie biometryczne przez Android Keystore, ochrona ekranu i automatyczne czyszczenie schowka.
- Autouzupełnianie Android (Autofill) dla aplikacji i przeglądarek.
- Generator haseł, lokalna kontrola bezpieczeństwa i kody TOTP ze skanowaniem QR.
- Synchronizacja WebDAV (HTTPS) i SFTP z szyfrowaną pamięcią podręczną offline.
- Interfejs w języku włoskim i angielskim.

<a id="lang-pt"></a>

## Português

Histórico de versões do **KeePassGo** (anteriormente **KeePassMobile**) publicadas no Google Play.
A partir da versão `1.0.0`, cada lançamento é marcado com uma tag Git.

### 1.1.1 — 2026-12-22

- Corrigida a seleção de arquivos de chave para aceitar `.keyx` além de `.key` no Android e iOS, com a mensagem de erro atualizada em todos os 21 idiomas.
- A geração de arquivos de chave agora cria por padrão arquivos **XML 2.0 (`.keyx`)** (`keepass.keyx`) com soma de verificação SHA-256 no lugar do formato antigo `.key` (XML 1.00).

*Um agradecimento especial a Paolo.*

### 1.1.0 — 2026-12-19

- Novo limite configurável em **Configurações → Segurança** para o gerador: até 65.536 caracteres para Senha e até 3.855 palavras para Frase-senha (o controle deslizante permanece em 64 por comodidade).
- Modo Combinada sempre dentro de 65.536 caracteres, com preferências independentes entre as abas.
- Pré-visualização expansível em tela cheia e colorida com **Copiar** e **Gerar novamente**.
- Melhorias visuais nas Configurações (valores em negrito e textos mais legíveis).

*Um agradecimento especial a Bonfra e Fatima.*

### 1.0.0 — 2026-12-16

- O **KeePassMobile** agora se chama **KeePassGo**.

*Um agradecimiento especial a Dominik.*

### 0.5.0 — 2026-12-11

- Nova opção em **Configurações → Aparência**: *"Mostrar um campo protegido de cada vez"*, para ocultar automaticamente outros campos protegidos ou códigos TOTP já visíveis (ativa quando *"Ocultar senhas"* está habilitado).

Resumo do primeiro lançamento oficial do KeePassMobile (gerenciamento seguro de bancos de dados KeePass KDBX 3.1–4.1, sem telemetria):

- Arquivos locais ou sincronização WebDAV/SFTP com cache offline criptografado.
- Desbloqueio biométrico, TOTP (2FA) e preenchimento automático no Android.
- Gerador de senhas/frases-senha e verificação local de segurança das credenciais.
- Grupos, tags, modelos, campos personalizados e tema claro/escuro em 21 idiomas.

*Um agradecimento especial a Davide.*

### 0.4.2 — 2026-12-11

- Filtro e verificação de extensão (`.kdbx` para bancos de dados, `.key` para arquivos de chave) com mensagens dedicadas.

### 0.4.1 — 2026-12-04

- Melhorado e padronizado o menu do botão flutuante (`+`) na tela principal e nas visualizações do banco de dados, com animações mais fluidas e um layout adaptativo melhor.
- Pequenas melhorias de estabilidade, acessibilidade e gerenciamento de recursos.

### 0.4.0 — 2026-12-03

- Novo menu rápido expansível na tela **Abrir banco de dados** para criar um banco de dados ou abrir um a partir de um arquivo ou servidor.
- Melhorada a confiabilidade do desbloqueio biométrico no Android ao despertar da tela bloqueada, preservando as chaves salvas e permitindo cancelar ou alternar imediatamente para a senha.

### 0.3.0 — 2026-11-29

- Suporte multilíngue global (21 idiomas) e layout RTL.
- Abertura direta na tela de desbloqueio do último banco de dados usado.
- Maior segurança ao salvar arquivos `.kdbx`: verificação após a gravação, recuperação/exportação em caso de erro, mesclagem de anexos e verificações WebDAV aprimoradas.
- Corrigidos travamentos do desbloqueio biométrico no Android.
- Corrigida a margem inferior com barra de navegação de 3 botões no Android 15+.

### 0.2.0 — 2026-11-28

- Gerador renovado com modos Senha, Frase-senha e Combinada, pré-visualização colorida, barra de entropia, caracteres obrigatórios e contadores editáveis.
- Corte quadrado (1:1) e mensagens de erro claras ao importar ícones personalizados.
- Botão *"Esvaziar lixeira"* com confirmação na barra superior.
- Banco de dados de demonstração **Rifugio Aurora** ampliado (cores, ícones, favoritos, modelos, lixeira, verificação de senhas), atualizado automaticamente se não tiver sido alterado.
- Configurações reorganizadas e notificações flutuantes.

*Um agradecimento especial a Fatima.*

### 0.1.0 — 2026-11-27

Primeira versão do KeePassMobile:

- Gerenciamento offline de bancos de dados KeePass (`.kdbx`) com criptografia local e suporte a arquivos de chave.
- Desbloqueio biométrico via Android Keystore, proteção de tela e limpeza automática da área de transferência.
- Preenchimento automático do Android (Autofill) para apps e navegadores.
- Gerador de senhas, verificação local de segurança e códigos TOTP com leitura de QR.
- Sincronização WebDAV (HTTPS) e SFTP com cache offline criptografado.
- Interface em italiano e inglês.

<a id="lang-tr"></a>

## Türkçe

Google Play’de yayınlanan **KeePassGo** (eski adıyla **KeePassMobile**) sürüm geçmişi.
`1.0.0` sürümünden itibaren her sürüm bir Git etiketiyle işaretlenir.

### 1.1.1 — 2026-12-22

- Android ve iOS'ta `.key` dosyalarının yanı sıra `.keyx` anahtar dosyalarının da seçilebilmesi için hata düzeltildi ve ilgili hata mesajı 21 dilde güncellendi.
- Anahtar dosyası oluşturma artık eski `.key` (XML 1.00) yerine SHA-256 bütünlük sağlama toplamına sahip **XML 2.0 (`.keyx`)** (`keepass.keyx`) dosyaları üretir.

*Paolo'ya özel teşekkürler.*

### 1.1.0 — 2026-12-19

- Oluşturucu için **Ayarlar → Güvenlik** altında yeni yapılandırılabilir sınır: Parola için 65.536 karaktere, Parola öbeği için 3.855 kelimeye kadar (kaydırıcı kullanım kolaylığı için 64’te kalır).
- Birleşik mod her zaman 65.536 karakter sınırı içinde kalır ve sekmeler arasında bağımsız tercihler sunar.
- **Kopyala** ve **Yeniden oluştur** düğmeli, renk kodlu tam ekran genişletilebilir önizleme.
- Ayarlar bölümünde görsel iyileştirmeler (kalın değerler ve daha okunaklı metinler).

*Bonfra ve Fatima’ya özel teşekkürler.*

### 1.0.0 — 2026-12-16

- **KeePassMobile** artık **KeePassGo** adını taşıyor.

*Dominik’e özel teşekkürler.*

### 0.5.0 — 2026-12-11

- **Ayarlar → Görünüm** altında yeni seçenek: *"Aynı anda yalnızca bir korumalı alan göster"*; halihazırda görünür olan diğer korumalı alanları veya TOTP kodlarını otomatik olarak gizler (*"Parolaları gizle"* etkinken çalışır).

KeePassMobile’ın ilk resmi sürümünün özeti (telemetri olmadan güvenli KeePass KDBX 3.1–4.1 veritabanı yönetimi):

- Yerel dosyalar veya şifreli çevrimdışı önbellekli WebDAV/SFTP senkronizasyonu.
- Android’de biyometrik kilit açma, TOTP (2FA) ve otomatik doldurma.
- Parola/parola öbeği oluşturucu ve yerel kimlik bilgisi güvenlik denetimi.
- 21 dilde gruplar, etiketler, şablonlar, özel alanlar ve açık/koyu tema.

*Davide’ye özel teşekkürler.*

### 0.4.2 — 2026-12-11

- Özel mesajlarla uzantı filtreleme ve doğrulama (veritabanları için `.kdbx`, anahtar dosyaları için `.key`).

### 0.4.1 — 2026-12-04

- Ana ekrandaki ve veritabanı görünümlerindeki kayan işlem düğmesi (`+`) menüsü daha akıcı animasyonlar ve daha iyi uyarlanabilir düzenle geliştirilip standartlaştırıldı.
- Kararlılık, erişilebilirlik ve kaynak yönetiminde küçük iyileştirmeler.

### 0.4.0 — 2026-12-03

- **Veritabanı aç** ekranında bir veritabanı oluşturmak veya dosya ya da sunucudan açmak için yeni genişletilebilir hızlı menü.
- Android’de kilit ekranından uyanırken biyometrik kilit açma güvenilirliği artırıldı; kayıtlı anahtarlar korunur ve işlemi iptal edip hemen parolaya geçebilirsiniz.

### 0.3.0 — 2026-11-29

- Küresel çoklu dil desteği (21 dil) ve RTL düzeni.
- Doğrudan son kullanılan veritabanının kilit açma ekranında başlama.
- Daha güvenli `.kdbx` dosyası kaydetme: yazma sonrası doğrulama, hata durumunda kurtarma/dışa aktarma, ek birleştirme ve geliştirilmiş WebDAV denetimleri.
- Android’de biyometrik kilit açma donmaları giderildi.
- Android 15+’te 3 düğmeli gezinme çubuğundaki alt kenar boşluğu düzeltildi.

### 0.2.0 — 2026-11-28

- Parola, Parola öbeği ve Birleşik modları, renkli önizleme, entropi çubuğu, zorunlu karakterler ve düzenlenebilir sayaçlarla yenilenen oluşturucu.
- Özel simge içe aktarımında kare (1:1) kırpma ve anlaşılır hata mesajları.
- Üst çubukta onaylı *"Geri dönüşüm kutusunu boşalt"* düğmesi.
- Genişletilmiş **Rifugio Aurora** demo veritabanı (renkler, simgeler, favoriler, şablonlar, geri dönüşüm kutusu, parola denetimi); değiştirilmediyse otomatik güncellenir.
- Yeniden düzenlenen ayarlar ve kayan bildirimler.

*Fatima’ya özel teşekkürler.*

### 0.1.0 — 2026-11-27

KeePassMobile’ın ilk sürümü:

- Yerel şifreleme ve anahtar dosyası desteğiyle çevrimdışı KeePass (`.kdbx`) veritabanı yönetimi.
- Android Keystore ile biyometrik kilit açma, ekran koruması ve otomatik pano temizleme.
- Uygulamalar ve tarayıcılar için Android Otomatik Doldurma (Autofill).
- Parola oluşturucu, yerel güvenlik denetimi ve QR taramalı TOTP kodları.
- Şifreli çevrimdışı önbellekli WebDAV (HTTPS) ve SFTP senkronizasyonu.
- İtalyanca ve İngilizce arayüz.

<a id="lang-vi"></a>

## Tiếng Việt

Lịch sử phiên bản của **KeePassGo** (trước đây là **KeePassMobile**) được phát hành trên Google Play.
Kể từ phiên bản `1.0.0`, mỗi bản phát hành đều được đánh dấu bằng thẻ Git.

### 1.1.1 — 2026-12-22

- Sửa lỗi chọn tệp khóa để chấp nhận tệp `.keyx` cùng với `.key` trên Android và iOS, đồng thời cập nhật thông báo lỗi tương ứng trong tất cả 21 ngôn ngữ.
- Việc tạo tệp khóa hiện mặc định tạo tệp **XML 2.0 (`.keyx`)** (`keepass.keyx`) kèm mã kiểm tra toàn vẹn SHA-256 thay cho định dạng cũ `.key` (XML 1.00).

*Xin gửi lời cảm ơn đặc biệt đến Paolo.*

### 1.1.0 — 2026-12-19

- Giới hạn mới có thể cấu hình trong **Cài đặt → Bảo mật** cho trình tạo: tối đa 65.536 ký tự cho Mật khẩu và tối đa 3.855 từ cho Cụm mật khẩu (thanh trượt vẫn giữ ở 64 cho tiện dụng).
- Chế độ Kết hợp luôn trong giới hạn 65.536 ký tự, với tùy chọn độc lập giữa các thẻ.
- Bản xem trước toàn màn hình có thể mở rộng theo màu sắc kèm nút **Sao chép** và **Tạo lại**.
- Cải thiện giao diện trong Cài đặt (giá trị in đậm và văn bản dễ đọc hơn).

*Xin gửi lời cảm ơn đặc biệt đến Bonfra và Fatima.*

### 1.0.0 — 2026-12-16

- **KeePassMobile** nay có tên là **KeePassGo**.

*Xin gửi lời cảm ơn đặc biệt đến Dominik.*

### 0.5.0 — 2026-12-11

- Tùy chọn mới trong **Cài đặt → Giao diện**: *"Chỉ hiển thị một trường được bảo vệ mỗi lần"*, giúp tự động ẩn các trường được bảo vệ hoặc mã TOTP khác đang hiển thị (hoạt động khi bật *"Ẩn mật khẩu"*).

Tóm tắt bản phát hành chính thức đầu tiên của KeePassMobile (quản lý cơ sở dữ liệu KeePass KDBX 3.1–4.1 an toàn, không thu thập dữ liệu đo từ xa):

- Tệp cục bộ hoặc đồng bộ WebDAV/SFTP với bộ nhớ đệm ngoại tuyến được mã hóa.
- Mở khóa sinh trắc học, TOTP (2FA) và tự động điền trên Android.
- Trình tạo mật khẩu/cụm mật khẩu và kiểm tra bảo mật thông tin đăng nhập cục bộ.
- Nhóm, thẻ, mẫu, trường tùy chỉnh và giao diện sáng/tối bằng 21 ngôn ngữ.

*Xin gửi lời cảm ơn đặc biệt đến Davide.*

### 0.4.2 — 2026-12-11

- Lọc và xác minh phần mở rộng (`.kdbx` cho cơ sở dữ liệu, `.key` cho tệp khóa) với thông báo riêng.

### 0.4.1 — 2026-12-04

- Cải thiện và đồng nhất menu của nút nổi (`+`) trên màn hình chính và các chế độ xem cơ sở dữ liệu, với hoạt ảnh mượt mà hơn và bố cục thích ứng tốt hơn.
- Các cải tiến nhỏ về độ ổn định, khả năng tiếp cận và quản lý tài nguyên.

### 0.4.0 — 2026-12-03

- Menu nhanh mở rộng mới trên màn hình **Mở cơ sở dữ liệu** để tạo cơ sở dữ liệu hoặc mở từ tệp hay máy chủ.
- Cải thiện độ tin cậy của mở khóa sinh trắc học trên Android khi đánh thức từ màn hình khóa, bảo toàn khóa đã lưu và cho phép hủy hoặc chuyển ngay sang mật khẩu.

### 0.3.0 — 2026-11-29

- Hỗ trợ đa ngôn ngữ toàn cầu (21 ngôn ngữ) và bố cục RTL.
- Khởi động trực tiếp vào màn hình mở khóa của cơ sở dữ liệu dùng gần nhất.
- Lưu tệp `.kdbx` an toàn hơn: xác minh sau khi ghi, khôi phục/xuất khi gặp lỗi, hợp nhất tệp đính kèm và cải thiện kiểm tra WebDAV.
- Khắc phục lỗi treo khi mở khóa sinh trắc học trên Android.
- Sửa lề dưới với thanh điều hướng 3 nút trên Android 15+.

### 0.2.0 — 2026-11-28

- Trình tạo được làm mới với các chế độ Mật khẩu, Cụm mật khẩu và Kết hợp, xem trước theo màu, thanh entropy, ký tự bắt buộc và bộ đếm có thể chỉnh sửa.
- Cắt vuông (1:1) và thông báo lỗi rõ ràng khi nhập biểu tượng tùy chỉnh.
- Nút *"Dọn sạch thùng rác"* có xác nhận trên thanh trên cùng.
- Cơ sở dữ liệu mẫu **Rifugio Aurora** được mở rộng (màu sắc, biểu tượng, mục yêu thích, mẫu, thùng rác, kiểm tra mật khẩu), tự động cập nhật nếu chưa bị chỉnh sửa.
- Cài đặt được sắp xếp lại và thông báo nổi.

*Xin gửi lời cảm ơn đặc biệt đến Fatima.*

### 0.1.0 — 2026-11-27

Phiên bản đầu tiên của KeePassMobile:

- Quản lý cơ sở dữ liệu KeePass (`.kdbx`) ngoại tuyến với mã hóa cục bộ và hỗ trợ tệp khóa.
- Mở khóa sinh trắc học qua Android Keystore, bảo vệ màn hình và tự động xóa bảng nhớ tạm.
- Tự động điền Android (Autofill) cho ứng dụng và trình duyệt.
- Trình tạo mật khẩu, kiểm tra bảo mật cục bộ và mã TOTP với quét QR.
- Đồng bộ WebDAV (HTTPS) và SFTP với bộ nhớ đệm ngoại tuyến được mã hóa.
- Giao diện bằng tiếng Ý và tiếng Anh.

<a id="lang-ru"></a>

## Русский

История версий **KeePassGo** (ранее **KeePassMobile**), опубликованных в Google Play.
Начиная с версии `1.0.0`, каждый выпуск отмечен тегом Git.

### 1.1.1 — 2026-12-22

- Исправлен выбор файлов ключей: теперь на Android и iOS принимаются файлы `.keyx` наряду с `.key`, а соответствующее сообщение об ошибке обновлено во всех 21 языках.
- Создание файлов ключей теперь по умолчанию использует формат **XML 2.0 (`.keyx`)** (`keepass.keyx`) с контрольной суммой SHA-256 вместо устаревшего `.key` (XML 1.00).

*Особая благодарность Paolo.*

### 1.1.0 — 2026-12-19

- Новый настраиваемый лимит в разделе **Настройки → Безопасность** для генератора: до 65 536 символов для паролей и до 3 855 слов для парольных фраз (ползунок остаётся на 64 для удобства).
- Режим «Смешанный» всегда ограничен 65 536 символами, настройки независимы между вкладками.
- Полноэкранный разворачиваемый цветной предпросмотр с кнопками **Копировать** и **Создать заново**.
- Визуальные улучшения в Настройках (полужирные значения и более читаемый текст).

*Особая благодарность Бонфре (Bonfra) и Фатиме (Fatima).*

### 1.0.0 — 2026-12-16

- **KeePassMobile** теперь называется **KeePassGo**.

*Особая благодарность Доминику (Dominik).*

### 0.5.0 — 2026-12-11

- Новая опция в разделе **Настройки → Оформление**: *«Показывать по одному защищённому полю»*, чтобы автоматически скрывать другие открытые защищённые поля или коды TOTP (работает при включённой опции *«Скрывать пароли»*).

Краткий обзор первого официального выпуска KeePassMobile (безопасное управление базами данных KeePass KDBX 3.1–4.1, без телеметрии):

- Локальные файлы или синхронизация WebDAV/SFTP с зашифрованным офлайн-кэшем.
- Биометрическая разблокировка, TOTP (2FA) и автозаполнение на Android.
- Генератор паролей/парольных фраз и локальная проверка надёжности учётных данных.
- Группы, теги, шаблоны, пользовательские поля и светлая/тёмная тема на 21 языке.

*Особая благодарность Давиде (Davide).*

### 0.4.2 — 2026-12-11

- Фильтрация и проверка расширения (`.kdbx` для баз данных, `.key` для файлов ключей) с отдельными сообщениями.

### 0.4.1 — 2026-12-04

- Улучшено и унифицировано меню плавающей кнопки (`+`) на главном экране и в представлениях базы данных, с более плавной анимацией и улучшенной адаптивной вёрсткой.
- Небольшие улучшения стабильности, доступности и управления ресурсами.

### 0.4.0 — 2026-12-03

- Новое раскрывающееся быстрое меню на экране **Открыть базу данных** для создания базы данных или открытия её из файла либо с сервера.
- Повышена надёжность биометрической разблокировки на Android при выходе из экрана блокировки: сохранённые ключи сохраняются, а операцию можно отменить или сразу перейти к вводу пароля.

### 0.3.0 — 2026-11-29

- Глобальная поддержка 21 языка и раскладки RTL.
- Прямой запуск на экране разблокировки последней использованной базы данных.
- Более безопасное сохранение файлов `.kdbx`: проверка после записи, восстановление/экспорт при ошибке, объединение вложений и улучшенные проверки WebDAV.
- Исправлены зависания биометрической разблокировки на Android.
- Исправлен нижний отступ при 3-кнопочной панели навигации на Android 15+.

### 0.2.0 — 2026-11-28

- Обновлённый генератор с режимами «Пароль», «Парольная фраза» и «Смешанный», цветным предпросмотром, шкалой энтропии, обязательными символами и редактируемыми счётчиками.
- Квадратная обрезка (1:1) и понятные сообщения об ошибках при импорте пользовательских значков.
- Кнопка *«Очистить корзину»* с подтверждением на верхней панели.
- Расширена демонстрационная база **Rifugio Aurora** (цвета, значки, избранное, шаблоны, корзина, проверка паролей), автоматически обновляется, если не была изменена.
- Переработанные настройки и всплывающие уведомления.

*Особая благодарность Фатиме (Fatima).*

### 0.1.0 — 2026-11-27

Первая версия KeePassMobile:

- Офлайн-управление базами данных KeePass (`.kdbx`) с локальным шифрованием и поддержкой файлов ключей.
- Биометрическая разблокировка через Android Keystore, защита экрана и автоматическая очистка буфера обмена.
- Автозаполнение Android (Autofill) для приложений и браузеров.
- Генератор паролей, локальная проверка безопасности и коды TOTP со сканированием QR.
- Синхронизация WebDAV (HTTPS) и SFTP с зашифрованным офлайн-кэшем.
- Интерфейс на итальянском и английском языках.

<a id="lang-ur"></a>

## اردو

Google Play پر شائع **KeePassGo** (سابقہ **KeePassMobile**) کی ورژن تاریخ۔
ورژن `1.0.0` سے ہر ریلیز کو Git ٹیگ سے نشان زد کیا جاتا ہے۔

### 1.1.1 — 2026-12-22

- اینڈرائیڈ اور iOS پر `.key` کے ساتھ `.keyx` کلید فائلیں بھی منتخب کرنے کی خرابی ٹھیک کر دی گئی اور متعلقہ پیغام تمام 21 زبانوں میں اپ ڈیٹ کر دیا گیا۔
- کلید فائل بنانے پر اب پرانے `.key` (XML 1.00) کے بجائے SHA-256 چیک سم کے ساتھ **XML 2.0 (`.keyx`)** (`keepass.keyx`) فائلیں بطور ڈیفالٹ بنائی جاتی ہیں۔

*Paolo کا خصوصی شکریہ۔*

### 1.1.0 — 2026-12-19

- جنریٹر کے لیے **ترتیبات → سلامتی** میں نئی قابلِ ترتیب حد: پاس ورڈ کے لیے 65,536 حروف تک اور پاس فریز کے لیے 3,855 الفاظ تک (سہولت کے لیے سلائیڈر 64 پر رہتا ہے)۔
- مشترکہ موڈ ہمیشہ 65,536 حروف کے اندر رہتا ہے اور ہر ٹیب کی ترجیحات الگ الگ ہوتی ہیں۔
- **کاپی کریں** اور **دوبارہ بنائیں** کے ساتھ رنگین فل اسکرین پھیلایا جا سکنے والا پیش منظر۔
- ترتیبات میں بصری بہتری (موٹے الفاظ میں قدریں اور زیادہ پڑھنے کے قابل متن)۔

*Bonfra اور Fatima کا خصوصی شکریہ۔*

### 1.0.0 — 2026-12-16

- **KeePassMobile** اب **KeePassGo** کہلاتا ہے۔

*Dominik کا خصوصی شکریہ۔*

### 0.5.0 — 2026-12-11

- **ترتیبات → ظاہری شکل** میں نیا اختیار: *"ایک وقت میں صرف ایک محفوظ فیلڈ دکھائیں"*، تاکہ پہلے سے دکھائی دینے والے دوسرے محفوظ فیلڈز یا TOTP کوڈز خودکار طور پر چھپ جائیں (*"پاس ورڈ چھپائیں"* فعال ہونے پر کام کرتا ہے)۔

KeePassMobile کی پہلی باضابطہ ریلیز کا خلاصہ (بغیر کسی ٹیلی میٹری کے محفوظ KeePass KDBX 3.1–4.1 ڈیٹابیس مینجمنٹ):

- مقامی فائلیں یا خفیہ کردہ آف لائن کیشے کے ساتھ WebDAV/SFTP ہم آہنگی۔
- Android پر بایومیٹرک ان لاک، TOTP (2FA) اور آٹو فل۔
- پاس ورڈ/پاس فریز جنریٹر اور اسناد کی مقامی سیکیورٹی جانچ۔
- 21 زبانوں میں گروپس، ٹیگز، ٹیمپلیٹس، کسٹم فیلڈز اور لائٹ/ڈارک تھیم۔

*Davide کا خصوصی شکریہ۔*

### 0.4.2 — 2026-12-11

- مخصوص پیغامات کے ساتھ ایکسٹینشن فلٹرنگ اور تصدیق (ڈیٹابیس کے لیے `.kdbx` اور کلیدی فائلوں کے لیے `.key`)۔

### 0.4.1 — 2026-12-04

- مرکزی اسکرین اور ڈیٹابیس ویوز میں فلوٹنگ بٹن (`+`) مینو کو زیادہ ہموار اینیمیشنز اور بہتر ایڈاپٹیو لے آؤٹ کے ساتھ بہتر اور یکساں بنایا گیا۔
- استحکام، رسائی اور وسائل کے انتظام میں چھوٹی بہتری۔

### 0.4.0 — 2026-12-03

- **ڈیٹابیس کھولیں** اسکرین پر نیا کھلنے والا فوری مینو، تاکہ ڈیٹابیس بنایا جا سکے یا فائل یا سرور سے کھولا جا سکے۔
- لاک اسکرین سے جاگنے پر Android میں بایومیٹرک ان لاک کا اعتماد بہتر بنایا گیا، محفوظ کلیدیں برقرار رہتی ہیں اور آپ فوراً منسوخ کر کے پاس ورڈ پر جا سکتے ہیں۔

### 0.3.0 — 2026-11-29

- عالمی کثیر لسانی معاونت (21 زبانیں) اور RTL لے آؤٹ۔
- آخری بار استعمال ہونے والے ڈیٹابیس کی ان لاک اسکرین پر براہِ راست آغاز۔
- `.kdbx` فائلوں کی زیادہ محفوظ بچت: لکھنے کے بعد تصدیق، خرابی کی صورت میں بحالی/ایکسپورٹ، منسلکات کا انضمام اور بہتر WebDAV چیکس۔
- Android پر بایومیٹرک ان لاک کے رکنے کے مسائل حل کیے گئے۔
- Android 15+ پر 3 بٹن نیویگیشن بار کے ساتھ نچلا مارجن درست کیا گیا۔

### 0.2.0 — 2026-11-28

- پاس ورڈ، پاس فریز اور مشترکہ موڈز، رنگین پیش منظر، اینٹروپی بار، لازمی حروف اور قابلِ ترمیم کاؤنٹرز کے ساتھ نیا جنریٹر۔
- حسبِ ضرورت آئیکنز درآمد کرتے وقت مربع (1:1) کراپنگ اور واضح خرابی کے پیغامات۔
- اوپری بار میں تصدیق کے ساتھ *"ردی کی ٹوکری خالی کریں"* بٹن۔
- **Rifugio Aurora** ڈیمو ڈیٹابیس کو وسعت دی گئی (رنگ، آئیکنز، پسندیدہ، ٹیمپلیٹس، ردی کی ٹوکری، پاس ورڈ جانچ)، غیر تبدیل شدہ ہونے پر خودکار طور پر اپ ڈیٹ ہوتا ہے۔
- دوبارہ ترتیب دی گئی ترتیبات اور فلوٹنگ اطلاعات۔

*Fatima کا خصوصی شکریہ۔*

### 0.1.0 — 2026-11-27

KeePassMobile کا پہلا ورژن:

- مقامی خفیہ کاری اور کلیدی فائل سپورٹ کے ساتھ آف لائن KeePass (`.kdbx`) ڈیٹابیس مینجمنٹ۔
- Android Keystore کے ذریعے بایومیٹرک ان لاک، اسکرین پروٹیکشن اور کلپ بورڈ کی خودکار صفائی۔
- ایپس اور براؤزرز کے لیے Android آٹو فل (Autofill)۔
- پاس ورڈ جنریٹر، مقامی سیکیورٹی جانچ اور QR اسکیننگ کے ساتھ TOTP کوڈز۔
- خفیہ کردہ آف لائن کیشے کے ساتھ WebDAV (HTTPS) اور SFTP ہم آہنگی۔
- اطالوی اور انگریزی میں انٹرفیس۔

<a id="lang-ar"></a>

## العربية

سجل إصدارات **KeePassGo** (سابقاً **KeePassMobile**) المنشورة على Google Play.
اعتباراً من الإصدار `1.0.0`، يتم وسم كل إصدار بوسم Git.

### 1.1.1 — 2026-12-22

- إصلاح اختيار ملفات المفاتيح لقبول ملفات `.keyx` إلى جانب `.key` على Android وiOS، مع تحديث رسالة الخطأ في جميع اللغات الـ21.
- أصبح إنشاء ملف المفتاح يولّد افتراضيًا ملفات **XML 2.0 (`.keyx`)** (`keepass.keyx`) مع تدقيق سلامة SHA-256 بدلًا من تنسيق `.key` القديم (XML 1.00).

*شكر خاص لـ Paolo.*

### 1.1.0 — 2026-12-19

- حد جديد قابل للتخصيص في **الإعدادات → الأمان** للمولّد: حتى 65,536 حرفاً لكلمة المرور وحتى 3,855 كلمة لعبارة المرور (يبقى شريط التمرير عند 64 للسهولة).
- يبقى الوضع المدمج دائماً ضمن 65,536 حرفاً مع تفضيلات مستقلة بين التبويبات.
- معاينة ملوّنة قابلة للتوسيع بملء الشاشة مع زري **نسخ** و**إعادة التوليد**.
- تحسينات مرئية في الإعدادات (قيم بخط عريض ونصوص أكثر وضوحاً).

*شكر خاص لـ Bonfra وFatima.*

### 1.0.0 — 2026-12-16

- أصبح اسم **KeePassMobile** الآن **KeePassGo**.

*شكر خاص لـ Dominik.*

### 0.5.0 — 2026-12-11

- خيار جديد في **الإعدادات → المظهر**: *«إظهار حقل محمي واحد في كل مرة»*، لإخفاء الحقول المحمية الأخرى أو رموز TOTP الظاهرة تلقائياً (يعمل عند تفعيل *«إخفاء كلمات المرور»*).

ملخص الإصدار الرسمي الأول من KeePassMobile (إدارة آمنة لقواعد بيانات KeePass بصيغة KDBX 3.1–4.1 دون قياس عن بُعد):

- ملفات محلية أو مزامنة WebDAV/SFTP مع ذاكرة تخزين مؤقت مشفّرة دون اتصال.
- فتح القفل بالبصمة/الوجه ورموز TOTP (2FA) والملء التلقائي على Android.
- مولّد كلمات/عبارات مرور وفحص محلي لأمان بيانات الاعتماد.
- مجموعات ووسوم وقوالب وحقول مخصصة ومظهر فاتح/داكن بـ 21 لغة.

*شكر خاص لـ Davide.*

### 0.4.2 — 2026-12-11

- تصفية الامتدادات والتحقق منها (`.kdbx` لقواعد البيانات، `.key` لملفات المفاتيح) مع رسائل مخصصة.

### 0.4.1 — 2026-12-04

- تحسين وتوحيد قائمة الزر العائم (`+`) في الشاشة الرئيسية وطرق عرض قاعدة البيانات، مع رسوم متحركة أكثر سلاسة وتخطيط متكيّف أفضل.
- تحسينات طفيفة في الاستقرار وإمكانية الوصول وإدارة الموارد.

### 0.4.0 — 2026-12-03

- قائمة سريعة جديدة قابلة للتوسيع في شاشة **فتح قاعدة بيانات** لإنشاء قاعدة بيانات أو فتحها من ملف أو خادم.
- تحسين موثوقية الفتح البيومتري على Android عند الاستيقاظ من شاشة القفل، مع الحفاظ على المفاتيح المحفوظة وإتاحة الإلغاء أو الانتقال فوراً إلى كلمة المرور.

### 0.3.0 — 2026-11-29

- دعم عالمي متعدد اللغات (21 لغة) وتخطيط RTL.
- البدء مباشرة على شاشة فتح قفل آخر قاعدة بيانات مستخدمة.
- حفظ أكثر أماناً لملفات `.kdbx`: التحقق بعد الكتابة، والاستعادة/التصدير عند الخطأ، ودمج المرفقات، وتحسين فحوصات WebDAV.
- إصلاح تجمد الفتح البيومتري على Android.
- تصحيح الهامش السفلي مع شريط التنقل ذي الأزرار الثلاثة في Android 15+.

### 0.2.0 — 2026-11-28

- مولّد محدّث بأوضاع كلمة المرور وعبارة المرور ومدمج، مع معاينة ملوّنة وشريط الإنتروبيا وأحرف إلزامية وعدّادات قابلة للتعديل.
- اقتصاص مربع (1:1) ورسائل خطأ واضحة عند استيراد أيقونات مخصصة.
- زر *«إفراغ سلة المحذوفات»* مع تأكيد في الشريط العلوي.
- توسيع قاعدة البيانات التجريبية **Rifugio Aurora** (الألوان والأيقونات والمفضلة والقوالب وسلة المحذوفات وفحص كلمات المرور) وتُحدَّث تلقائياً إن لم تُعدَّل.
- إعادة تنظيم الإعدادات والإشعارات العائمة.

*شكر خاص لـ Fatima.*

### 0.1.0 — 2026-11-27

الإصدار الأول من KeePassMobile:

- إدارة قواعد بيانات KeePass (`.kdbx`) دون اتصال مع تشفير محلي ودعم ملفات المفاتيح.
- الفتح البيومتري عبر Android Keystore وحماية الشاشة والمسح التلقائي للحافظة.
- الملء التلقائي على Android (Autofill) للتطبيقات والمتصفحات.
- مولّد كلمات مرور وفحص محلي للأمان ورموز TOTP مع مسح QR.
- مزامنة WebDAV (HTTPS) وSFTP مع ذاكرة تخزين مؤقت مشفّرة دون اتصال.
- واجهة باللغتين الإيطالية والإنجليزية.

<a id="lang-fa"></a>

## فارسی

تاریخچه نسخه‌های **KeePassGo** (سابقاً **KeePassMobile**) منتشرشده در Google Play.
از نسخه `1.0.0` به بعد، هر انتشار با یک تگ Git نشانه‌گذاری می‌شود.

### 1.1.1 — 2026-12-22

- رفع اشکال انتخاب فایل کلید برای پذیرش فایل‌های `.keyx` در کنار `.key` روی Android و iOS و به‌روزرسانی پیام خطای مربوطه در هر ۲۱ زبان.
- ساخت فایل کلید اکنون به‌صورت پیش‌فرض فایل **XML 2.0 (`.keyx`)** (`keepass.keyx`) با بررسی یکپارچگی SHA-256 به‌جای قالب قدیمی `.key` (XML 1.00) تولید می‌کند.

*سپاس ویژه از Paolo.*

### 1.1.0 — 2026-12-19

- محدودیت قابل تنظیم جدید در **تنظیمات → امنیت** برای مولد: تا 65,536 نویسه برای گذرواژه و تا 3,855 واژه برای عبارت عبور (اسلایدر برای راحتی روی 64 باقی می‌ماند).
- حالت ترکیبی همیشه در محدوده 65,536 نویسه باقی می‌ماند و تنظیمات مستقل بین زبانه‌ها دارد.
- پیش‌نمایش رنگی تمام‌صفحه قابل گسترش با دکمه‌های **کپی** و **تولید مجدد**.
- بهبودهای ظاهری در تنظیمات (مقادیر پررنگ و متن خواناتر).

*سپاس ویژه از Bonfra و Fatima.*

### 1.0.0 — 2026-12-16

- نام **KeePassMobile** اکنون به **KeePassGo** تغییر یافته است.

*سپاس ویژه از Dominik.*

### 0.5.0 — 2026-12-11

- گزینه جدید در **تنظیمات → ظاهر**: *«نمایش تنها یک فیلد محافظت‌شده در هر زمان»*، برای پنهان کردن خودکار سایر فیلدهای محافظت‌شده یا کدهای TOTP قابل مشاهده (زمانی فعال است که *«پنهان کردن گذرواژه‌ها»* روشن باشد).

خلاصه نخستین انتشار رسمی KeePassMobile (مدیریت امن پایگاه‌داده‌های KeePass KDBX 3.1–4.1، بدون تله‌متری):

- فایل‌های محلی یا همگام‌سازی WebDAV/SFTP با حافظه پنهان آفلاین رمزگذاری‌شده.
- باز کردن قفل بیومتریک، TOTP (2FA) و تکمیل خودکار در Android.
- مولد گذرواژه/عبارت عبور و بررسی محلی امنیت اطلاعات کاربری.
- گروه‌ها، برچسب‌ها، الگوها، فیلدهای سفارشی و پوسته روشن/تاریک به 21 زبان.

*سپاس ویژه از Davide.*

### 0.4.2 — 2026-12-11

- فیلتر و بررسی پسوند فایل (`.kdbx` برای پایگاه‌های داده و `.key` برای فایل‌های کلید) با پیام‌های اختصاصی.

### 0.4.1 — 2026-12-04

- بهبود و یکپارچه‌سازی منوی دکمه شناور (`+`) در صفحه اصلی و نماهای پایگاه داده، با انیمیشن‌های روان‌تر و چیدمان تطبیقی بهتر.
- بهبودهای جزئی در پایداری، دسترس‌پذیری و مدیریت منابع.

### 0.4.0 — 2026-12-03

- منوی سریع بازشونده جدید در صفحه **باز کردن پایگاه داده** برای ایجاد پایگاه داده یا باز کردن آن از فایل یا سرور.
- بهبود قابلیت اطمینان باز کردن قفل بیومتریک در Android هنگام بیدار شدن از صفحه قفل، با حفظ کلیدهای ذخیره‌شده و امکان لغو یا جابه‌جایی فوری به گذرواژه.

### 0.3.0 — 2026-11-29

- پشتیبانی چندزبانه جهانی (21 زبان) و چیدمان RTL.
- شروع مستقیم در صفحه باز کردن قفل آخرین پایگاه داده استفاده‌شده.
- ذخیره امن‌تر فایل‌های `.kdbx`: بررسی پس از نوشتن، بازیابی/خروجی در صورت بروز خطا، ادغام پیوست‌ها و بررسی‌های بهبودیافته WebDAV.
- رفع مشکل گیر کردن باز کردن قفل بیومتریک در Android.
- اصلاح حاشیه پایینی در نوار ناوبری سه‌دکمه‌ای در Android 15+.

### 0.2.0 — 2026-11-28

- مولد بازطراحی‌شده با حالت‌های گذرواژه، عبارت عبور و ترکیبی، پیش‌نمایش رنگی، نوار آنتروپی، نویسه‌های الزامی و شمارنده‌های قابل ویرایش.
- برش مربعی (1:1) و پیام‌های خطای روشن هنگام وارد کردن آیکون‌های سفارشی.
- دکمه *«خالی کردن سطل زباله»* همراه با تأیید در نوار بالا.
- گسترش پایگاه داده نمونه **Rifugio Aurora** (رنگ‌ها، آیکون‌ها، علاقه‌مندی‌ها، الگوها، سطل زباله، بررسی گذرواژه)؛ در صورت دست‌نخورده بودن به‌طور خودکار به‌روزرسانی می‌شود.
- تنظیمات بازآرایی‌شده و اعلان‌های شناور.

*سپاس ویژه از Fatima.*

### 0.1.0 — 2026-11-27

نخستین نسخه KeePassMobile:

- مدیریت آفلاین پایگاه‌های داده KeePass (`.kdbx`) با رمزگذاری محلی و پشتیبانی از فایل کلید.
- باز کردن قفل بیومتریک از طریق Android Keystore، محافظت از صفحه و پاک‌سازی خودکار کلیپ‌بورد.
- تکمیل خودکار Android (Autofill) برای برنامه‌ها و مرورگرها.
- مولد گذرواژه، بررسی محلی امنیت و کدهای TOTP با اسکن QR.
- همگام‌سازی WebDAV (HTTPS) و SFTP با حافظه پنهان آفلاین رمزگذاری‌شده.
- رابط کاربری به زبان‌های ایتالیایی و انگلیسی.

<a id="lang-mr"></a>

## मराठी

Google Play वर प्रकाशित **KeePassGo** (पूर्वीचे **KeePassMobile**) चा आवृत्ती इतिहास.
आवृत्ती `1.0.0` पासून प्रत्येक प्रकाशन Git टॅगने चिन्हांकित केले जाते.

### 1.1.1 — 2026-12-22

- Android आणि iOS वर `.key` सोबतच `.keyx` की फाइल्स निवडता येण्यासाठी दुरुस्ती केली असून संबंधित त्रुटी संदेश सर्व 21 भाषांमध्ये अद्यतनित केला आहे.
- की फाइल तयार करताना आता जुन्या `.key` (XML 1.00) ऐवजी SHA-256 तपासणीसह **XML 2.0 (`.keyx`)** (`keepass.keyx`) फाइल्स डीफॉल्टनुसार तयार होतात.

*Paolo यांचे विशेष आभार.*

### 1.1.0 — 2026-12-19

- जनरेटरसाठी **सेटिंग्ज → सुरक्षा** मध्ये नवीन कॉन्फिगर करण्यायोग्य मर्यादा: पासवर्डसाठी 65,536 वर्णांपर्यंत आणि पासफ्रेजसाठी 3,855 शब्दांपर्यंत (सोयीसाठी स्लायडर 64 वरच राहतो).
- संयुक्त मोड नेहमी 65,536 वर्णांच्या आत राहतो आणि प्रत्येक टॅबसाठी स्वतंत्र प्राधान्ये असतात.
- **कॉपी करा** आणि **पुन्हा तयार करा** यांसह रंगीत फुल-स्क्रीन विस्तारता येणारे पूर्वावलोकन.
- सेटिंग्जमध्ये दृश्य सुधारणा (ठळक मूल्ये आणि अधिक वाचनीय मजकूर).

*Bonfra आणि Fatima यांचे विशेष आभार.*

### 1.0.0 — 2026-12-16

- **KeePassMobile** आता **KeePassGo** म्हणून ओळखले जाते.

*Dominik यांचे विशेष आभार.*

### 0.5.0 — 2026-12-11

- **सेटिंग्ज → दिसणे** मध्ये नवीन पर्याय: *"एका वेळी फक्त एक संरक्षित फील्ड दाखवा"*, ज्यामुळे इतर दिसणारी संरक्षित फील्ड्स किंवा TOTP कोड आपोआप लपवले जातात (*"पासवर्ड लपवा"* सक्षम असताना सक्रिय).

KeePassMobile च्या पहिल्या अधिकृत प्रकाशनाचा सारांश (टेलिमेट्रीशिवाय सुरक्षित KeePass KDBX 3.1–4.1 डेटाबेस व्यवस्थापन):

- स्थानिक फाइल्स किंवा एन्क्रिप्टेड ऑफलाइन कॅशेसह WebDAV/SFTP सिंक.
- Android वर बायोमेट्रिक अनलॉक, TOTP (2FA) आणि ऑटोफिल.
- पासवर्ड/पासफ्रेज जनरेटर आणि स्थानिक क्रेडेन्शियल सुरक्षा तपासणी.
- 21 भाषांमध्ये गट, टॅग, टेम्पलेट्स, सानुकूल फील्ड्स आणि लाईट/डार्क थीम.

*Davide यांचे विशेष आभार.*

### 0.4.2 — 2026-12-11

- स्वतंत्र संदेशांसह एक्स्टेंशन फिल्टरिंग आणि पडताळणी (डेटाबेससाठी `.kdbx`, की फाइल्ससाठी `.key`).

### 0.4.1 — 2026-12-04

- मुख्य स्क्रीन आणि डेटाबेस दृश्यांमधील फ्लोटिंग बटण (`+`) मेनू अधिक स्मूथ अ‍ॅनिमेशन आणि चांगल्या अ‍ॅडॅप्टिव्ह लेआउटसह सुधारित व एकसमान केला.
- स्थिरता, सुलभता आणि संसाधन व्यवस्थापनात लहान सुधारणा.

### 0.4.0 — 2026-12-03

- डेटाबेस तयार करण्यासाठी किंवा फाइल अथवा सर्व्हरवरून उघडण्यासाठी **डेटाबेस उघडा** स्क्रीनवर नवीन विस्तारणारा द्रुत मेनू.
- लॉक स्क्रीनवरून जागृत होताना Android वर बायोमेट्रिक अनलॉकची विश्वासार्हता सुधारली; जतन केलेल्या की जपल्या जातात आणि लगेच रद्द करून पासवर्डवर जाता येते.

### 0.3.0 — 2026-11-29

- जागतिक बहुभाषिक समर्थन (21 भाषा) आणि RTL लेआउट.
- शेवटच्या वापरलेल्या डेटाबेसच्या अनलॉक स्क्रीनवर थेट सुरुवात.
- `.kdbx` फाइल्सचे अधिक सुरक्षित जतन: लेखनानंतर पडताळणी, त्रुटी आल्यास पुनर्प्राप्ती/निर्यात, संलग्नक विलीनीकरण आणि सुधारित WebDAV तपासण्या.
- Android वर बायोमेट्रिक अनलॉक अडकण्याच्या समस्या सोडवल्या.
- Android 15+ वर 3-बटण नेव्हिगेशन बारसाठी तळाचा मार्जिन दुरुस्त केला.

### 0.2.0 — 2026-11-28

- पासवर्ड, पासफ्रेज आणि संयुक्त मोड, रंगीत पूर्वावलोकन, एन्ट्रॉपी बार, अनिवार्य वर्ण आणि संपादन करण्यायोग्य काउंटर्ससह सुधारित जनरेटर.
- सानुकूल चिन्हे आयात करताना चौरस (1:1) क्रॉपिंग आणि स्पष्ट त्रुटी संदेश.
- वरच्या बारमध्ये पुष्टीकरणासह *"कचरापेटी रिकामी करा"* बटण.
- **Rifugio Aurora** डेमो डेटाबेसचा विस्तार (रंग, चिन्हे, आवडते, टेम्पलेट्स, कचरापेटी, पासवर्ड तपासणी); बदलला नसल्यास आपोआप अपडेट होतो.
- पुनर्रचित सेटिंग्ज आणि फ्लोटिंग सूचना.

*Fatima यांचे विशेष आभार.*

### 0.1.0 — 2026-11-27

KeePassMobile ची पहिली आवृत्ती:

- स्थानिक एन्क्रिप्शन आणि की फाइल समर्थनासह ऑफलाइन KeePass (`.kdbx`) डेटाबेस व्यवस्थापन.
- Android Keystore द्वारे बायोमेट्रिक अनलॉक, स्क्रीन संरक्षण आणि आपोआप क्लिपबोर्ड साफ करणे.
- अ‍ॅप्स आणि ब्राउझरसाठी Android ऑटोफिल (Autofill).
- पासवर्ड जनरेटर, स्थानिक सुरक्षा तपासणी आणि QR स्कॅनिंगसह TOTP कोड.
- एन्क्रिप्टेड ऑफलाइन कॅशेसह WebDAV (HTTPS) आणि SFTP सिंक्रोनायझेशन.
- इटालियन आणि इंग्रजीमध्ये इंटरफेस.

<a id="lang-hi"></a>

## हिन्दी

Google Play पर प्रकाशित **KeePassGo** (पूर्व में **KeePassMobile**) का संस्करण इतिहास।
संस्करण `1.0.0` से प्रत्येक रिलीज़ को Git टैग से चिह्नित किया जाता है।

### 1.1.1 — 2026-12-22

- Android और iOS पर `.key` के साथ `.keyx` कुंजी फ़ाइलों को भी चुनने के लिए सुधार किया गया और संबंधित त्रुटि संदेश सभी 21 भाषाओं में अपडेट किया गया।
- कुंजी फ़ाइल बनाते समय अब पुराने `.key` (XML 1.00) के बजाय SHA-256 अखंडता जाँच वाली **XML 2.0 (`.keyx`)** (`keepass.keyx`) फ़ाइलें डिफ़ॉल्ट रूप से बनती हैं।

*Paolo का विशेष धन्यवाद।*

### 1.1.0 — 2026-12-19

- जनरेटर के लिए **सेटिंग्स → सुरक्षा** में नई कॉन्फ़िगर करने योग्य सीमा: पासवर्ड के लिए 65,536 अक्षरों तक और पासफ़्रेज़ के लिए 3,855 शब्दों तक (सुविधा के लिए स्लाइडर 64 पर रहता है)।
- संयुक्त मोड हमेशा 65,536 अक्षरों के भीतर रहता है, जिसमें टैब के बीच स्वतंत्र प्राथमिकताएँ होती हैं।
- **कॉपी करें** और **पुनः जेनरेट करें** के साथ रंगीन फ़ुल-स्क्रीन विस्तार योग्य पूर्वावलोकन।
- सेटिंग्स में दृश्य सुधार (गहरे/बोल्ड मान और अधिक पठनीय टेक्स्ट)।

*Bonfra और Fatima का विशेष धन्यवाद।*

### 1.0.0 — 2026-12-16

- **KeePassMobile** का नाम अब **KeePassGo** है।

*Dominik का विशेष धन्यवाद।*

### 0.5.0 — 2026-12-11

- **सेटिंग्स → दिखावट** में नया विकल्प: *"एक बार में केवल एक सुरक्षित फ़ील्ड दिखाएँ"*, ताकि पहले से दिखाई देने वाले अन्य सुरक्षित फ़ील्ड या TOTP कोड अपने आप छिप जाएँ (*"पासवर्ड छिपाएँ"* सक्षम होने पर सक्रिय)।

KeePassMobile की पहली आधिकारिक रिलीज़ का सारांश (बिना टेलीमेट्री के सुरक्षित KeePass KDBX 3.1–4.1 डेटाबेस प्रबंधन):

- स्थानीय फ़ाइलें या एन्क्रिप्टेड ऑफ़लाइन कैश के साथ WebDAV/SFTP सिंक।
- Android पर बायोमेट्रिक अनलॉक, TOTP (2FA) और ऑटोफ़िल।
- पासवर्ड/पासफ़्रेज़ जनरेटर और स्थानीय क्रेडेंशियल सुरक्षा जाँच।
- 21 भाषाओं में समूह, टैग, टेम्पलेट, कस्टम फ़ील्ड और लाइट/डार्क थीम।

*Davide का विशेष धन्यवाद।*

### 0.4.2 — 2026-12-11

- समर्पित संदेशों के साथ एक्सटेंशन फ़िल्टरिंग और सत्यापन (डेटाबेस के लिए `.kdbx`, कुंजी फ़ाइलों के लिए `.key`)।

### 0.4.1 — 2026-12-04

- मुख्य स्क्रीन और डेटाबेस दृश्यों में फ़्लोटिंग बटन (`+`) मेनू को अधिक सहज एनीमेशन और बेहतर अनुकूल लेआउट के साथ सुधारा और एकरूप किया गया।
- स्थिरता, सुगम्यता और संसाधन प्रबंधन में छोटे सुधार।

### 0.4.0 — 2026-12-03

- नया डेटाबेस बनाने या फ़ाइल अथवा सर्वर से खोलने के लिए **डेटाबेस खोलें** स्क्रीन पर नया विस्तार योग्य त्वरित मेनू।
- लॉक स्क्रीन से जागने पर Android में बायोमेट्रिक अनलॉक की विश्वसनीयता में सुधार; सहेजी गई कुंजियाँ सुरक्षित रहती हैं और आप तुरंत रद्द करके पासवर्ड पर जा सकते हैं।

### 0.3.0 — 2026-11-29

- वैश्विक बहुभाषी समर्थन (21 भाषाएँ) और RTL लेआउट।
- अंतिम बार उपयोग किए गए डेटाबेस की अनलॉक स्क्रीन पर सीधी शुरुआत।
- `.kdbx` फ़ाइलों को अधिक सुरक्षित रूप से सहेजना: लिखने के बाद सत्यापन, त्रुटि होने पर पुनर्प्राप्ति/निर्यात, अटैचमेंट मर्ज और बेहतर WebDAV जाँच।
- Android पर बायोमेट्रिक अनलॉक के अटकने की समस्याएँ हल की गईं।
- Android 15+ पर 3-बटन नेविगेशन बार के साथ निचले मार्जिन को ठीक किया गया।

### 0.2.0 — 2026-11-28

- पासवर्ड, पासफ़्रेज़ और संयुक्त मोड, रंगीन पूर्वावलोकन, एन्ट्रॉपी बार, अनिवार्य अक्षर और संपादन योग्य काउंटर के साथ नया जनरेटर।
- कस्टम आइकन आयात करते समय वर्गाकार (1:1) क्रॉपिंग और स्पष्ट त्रुटि संदेश।
- शीर्ष बार में पुष्टि के साथ *"रीसायकल बिन खाली करें"* बटन।
- **Rifugio Aurora** डेमो डेटाबेस का विस्तार (रंग, आइकन, पसंदीदा, टेम्पलेट, रीसायकल बिन, पासवर्ड जाँच); बिना बदलाव के रहने पर स्वतः अपडेट होता है।
- पुनर्व्यवस्थित सेटिंग्स और फ़्लोटिंग सूचनाएँ।

*Fatima का विशेष धन्यवाद।*

### 0.1.0 — 2026-11-27

KeePassMobile का पहला संस्करण:

- स्थानीय एन्क्रिप्शन और कुंजी फ़ाइल समर्थन के साथ ऑफ़लाइन KeePass (`.kdbx`) डेटाबेस प्रबंधन।
- Android Keystore के माध्यम से बायोमेट्रिक अनलॉक, स्क्रीन सुरक्षा और स्वचालित क्लिपबोर्ड साफ़ करना।
- ऐप्स और ब्राउज़र के लिए Android ऑटोफ़िल (Autofill)।
- पासवर्ड जनरेटर, स्थानीय सुरक्षा जाँच और QR स्कैनिंग के साथ TOTP कोड।
- एन्क्रिप्टेड ऑफ़लाइन कैश के साथ WebDAV (HTTPS) और SFTP सिंक्रोनाइज़ेशन।
- इतालवी और अंग्रेज़ी में इंटरफ़ेस।

<a id="lang-bn"></a>

## বাংলা

Google Play-তে প্রকাশিত **KeePassGo** (পূর্বে **KeePassMobile**)-এর সংস্করণ ইতিহাস।
সংস্করণ `1.0.0` থেকে প্রতিটি রিলিজ একটি Git ট্যাগ দিয়ে চিহ্নিত করা হয়।

### 1.1.1 — 2026-12-22

- Android ও iOS-এ `.key`-এর পাশাপাশি `.keyx` কী ফাইল নির্বাচনের ত্রুটি ঠিক করা হয়েছে এবং সংশ্লিষ্ট বার্তাটি ২১টি ভাষাতেই হালনাগাদ করা হয়েছে।
- কী ফাইল তৈরি করলে এখন পুরোনো `.key` (XML 1.00)-এর বদলে SHA-256 যাচাইকরণসহ **XML 2.0 (`.keyx`)** (`keepass.keyx`) ফাইল ডিফল্টভাবে তৈরি হয়।

*Paolo-কে বিশেষ ধন্যবাদ।*

### 1.1.0 — 2026-12-19

- জেনারেটরের জন্য **সেটিংস → নিরাপত্তা**-এ নতুন কনফিগারযোগ্য সীমা: পাসওয়ার্ডের জন্য সর্বোচ্চ ৬৫,৫৩৬ অক্ষর এবং পাসফ্রেজের জন্য সর্বোচ্চ ৩,৮৫৫ শব্দ (সুবিধার জন্য স্লাইডারটি ৬৪-এ থাকে)।
- সম্মিলিত মোড সর্বদা ৬৫,৫৩৬ অক্ষরের মধ্যে থাকে এবং প্রতিটি ট্যাবের পছন্দ আলাদা থাকে।
- **কপি করুন** ও **পুনরায় তৈরি করুন** বোতামসহ রঙিন পূর্ণ-স্ক্রিন প্রসারণযোগ্য প্রিভিউ।
- সেটিংসে দৃশ্যমান উন্নতি (গাঢ়/বোল্ড মান এবং আরও স্পষ্ট লেখা)।

*Bonfra এবং Fatima-কে বিশেষ ধন্যবাদ।*

### 1.0.0 — 2026-12-16

- **KeePassMobile**-এর নতুন নাম এখন **KeePassGo**।

*Dominik-কে বিশেষ ধন্যবাদ।*

### 0.5.0 — 2026-12-11

- **সেটিংস → চেহারা**-এ নতুন বিকল্প: *"একবারে একটি সুরক্ষিত ফিল্ড দেখান"*, যা আগে থেকে দৃশ্যমান অন্যান্য সুরক্ষিত ফিল্ড বা TOTP কোড স্বয়ংক্রিয়ভাবে লুকিয়ে রাখে (*"পাসওয়ার্ড লুকান"* চালু থাকলে সক্রিয়)।

KeePassMobile-এর প্রথম আনুষ্ঠানিক রিলিজের সারসংক্ষেপ (কোনো টেলিমেট্রি ছাড়া নিরাপদ KeePass KDBX 3.1–4.1 ডেটাবেস ব্যবস্থাপনা):

- স্থানীয় ফাইল অথবা এনক্রিপ্টেড অফলাইন ক্যাশসহ WebDAV/SFTP সিঙ্ক।
- Android-এ বায়োমেট্রিক আনলক, TOTP (2FA) এবং অটোফিল।
- পাসওয়ার্ড/পাসফ্রেজ জেনারেটর এবং স্থানীয় ক্রেডেনশিয়াল নিরাপত্তা যাচাই।
- ২১টি ভাষায় গ্রুপ, ট্যাগ, টেমপ্লেট, কাস্টম ফিল্ড এবং লাইট/ডার্ক থিম।

*Davide-কে বিশেষ ধন্যবাদ।*

### 0.4.2 — 2026-12-11

- নির্দিষ্ট বার্তাসহ এক্সটেনশন ফিল্টারিং ও যাচাইকরণ (ডেটাবেসের জন্য `.kdbx`, কী ফাইলের জন্য `.key`)।

### 0.4.1 — 2026-12-04

- আরও মসৃণ অ্যানিমেশন ও উন্নত অ্যাডাপ্টিভ লেআউটসহ প্রধান স্ক্রিন এবং ডেটাবেস ভিউগুলোতে ফ্লোটিং বোতাম (`+`) মেনু উন্নত ও অভিন্ন করা হয়েছে।
- স্থিতিশীলতা, অ্যাক্সেসিবিলিটি এবং রিসোর্স ব্যবস্থাপনায় ছোটখাটো উন্নতি।

### 0.4.0 — 2026-12-03

- নতুন ডেটাবেস তৈরি করতে অথবা ফাইল বা সার্ভার থেকে খুলতে **ডেটাবেস খুলুন** স্ক্রিনে নতুন প্রসারণযোগ্য দ্রুত মেনু।
- লক স্ক্রিন থেকে জেগে ওঠার সময় Android-এ বায়োমেট্রিক আনলকের নির্ভরযোগ্যতা উন্নত করা হয়েছে; সংরক্ষিত কী অক্ষত থাকে এবং আপনি সাথে সাথে বাতিল করে পাসওয়ার্ডে যেতে পারেন।

### 0.3.0 — 2026-11-29

- বৈশ্বিক বহুভাষিক সমর্থন (২১টি ভাষা) এবং RTL লেআউট।
- সর্বশেষ ব্যবহৃত ডেটাবেসের আনলক স্ক্রিনে সরাসরি চালু হওয়া।
- আরও নিরাপদ `.kdbx` ফাইল সংরক্ষণ: লেখার পর যাচাই, ত্রুটির ক্ষেত্রে পুনরুদ্ধার/এক্সপোর্ট, অ্যাটাচমেন্ট মার্জ এবং উন্নত WebDAV পরীক্ষা।
- Android-এ বায়োমেট্রিক আনলক আটকে যাওয়ার সমস্যা সমাধান করা হয়েছে।
- Android 15+-এ ৩-বোতাম নেভিগেশন বারের সাথে নিচের মার্জিন ঠিক করা হয়েছে।

### 0.2.0 — 2026-11-28

- পাসওয়ার্ড, পাসফ্রেজ ও সম্মিলিত মোড, রঙিন প্রিভিউ, এন্ট্রপি বার, বাধ্যতামূলক অক্ষর এবং সম্পাদনাযোগ্য কাউন্টারসহ নতুন জেনারেটর।
- কাস্টম আইকন আমদানির সময় বর্গাকার (১:১) ক্রপিং এবং স্পষ্ট ত্রুটি বার্তা।
- উপরের বারে নিশ্চিতকরণসহ *"রিসাইকেল বিন খালি করুন"* বোতাম।
- বর্ধিত **Rifugio Aurora** ডেমো ডেটাবেস (রঙ, আইকন, প্রিয় তালিকা, টেমপ্লেট, রিসাইকেল বিন, পাসওয়ার্ড যাচাই); অপরিবর্তিত থাকলে স্বয়ংক্রিয়ভাবে আপডেট হয়।
- পুনর্বিন্যস্ত সেটিংস এবং ভাসমান বিজ্ঞপ্তি।

*Fatima-কে বিশেষ ধন্যবাদ।*

### 0.1.0 — 2026-11-27

KeePassMobile-এর প্রথম সংস্করণ:

- স্থানীয় এনক্রিপশন ও কী ফাইল সমর্থনসহ অফলাইন KeePass (`.kdbx`) ডেটাবেস ব্যবস্থাপনা।
- Android Keystore-এর মাধ্যমে বায়োমেট্রিক আনলক, স্ক্রিন সুরক্ষা এবং স্বয়ংক্রিয় ক্লিপবোর্ড পরিষ্কার।
- অ্যাপ এবং ব্রাউজারের জন্য Android অটোফিল (Autofill)।
- পাসওয়ার্ড জেনারেটর, স্থানীয় নিরাপত্তা যাচাই এবং QR স্ক্যানসহ TOTP কোড।
- এনক্রিপ্টেড অফলাইন ক্যাশসহ WebDAV (HTTPS) ও SFTP সিঙ্ক্রোনাইজেশন।
- ইতালীয় ও ইংরেজি ইন্টারফেস।

<a id="lang-zh"></a>

## 简体中文

在 Google Play 发布的 **KeePassGo**（原名 **KeePassMobile**）版本历史。
自 `1.0.0` 版本起，每次发布均以 Git 标签标记。

### 1.1.1 — 2026-12-22

- 修复密钥文件选择问题：在 Android 和 iOS 上现在同时支持 `.key` 与 `.keyx` 文件，并更新了全部 21 种语言的相关错误提示。
- 生成密钥文件时现在默认创建带 SHA-256 完整性校验的 **XML 2.0 (`.keyx`)**（`keepass.keyx`），取代旧版 `.key`（XML 1.00）。

*特别感谢 Paolo。*

### 1.1.0 — 2026-12-19

- 在**设置 → 安全**中新增生成器可配置上限：密码最多 65,536 个字符，密码短语最多 3,855 个单词（为方便使用，滑块仍停留在 64）。
- 组合模式始终限制在 65,536 个字符以内，各标签页偏好相互独立。
- 可全屏展开的彩色编码预览，支持**复制**和**重新生成**。
- 设置界面视觉优化（数值加粗，文本更易阅读）。

*特别感谢 Bonfra 和 Fatima。*

### 1.0.0 — 2026-12-16

- **KeePassMobile** 现已更名为 **KeePassGo**。

*特别感谢 Dominik。*

### 0.5.0 — 2026-12-11

- 在**设置 → 外观**中新增选项：*“一次仅显示一个受保护字段”*，可自动隐藏其他已显示的受保护字段或 TOTP 验证码（在启用*“隐藏密码”*时生效）。

KeePassMobile 首个正式版概要（无遥测，安全管理 KeePass KDBX 3.1–4.1 数据库）：

- 本地文件或带加密离线缓存的 WebDAV/SFTP 同步。
- Android 生物识别解锁、TOTP（2FA）和自动填充。
- 密码/密码短语生成器与本地凭据安全检查。
- 支持 21 种语言的分组、标签、模板、自定义字段及浅色/深色主题。

*特别感谢 Davide。*

### 0.4.2 — 2026-12-11

- 文件扩展名过滤与校验（数据库为 `.kdbx`，密钥文件为 `.key`），并提供专属提示信息。

### 0.4.1 — 2026-12-04

- 改进并统一了主界面和数据库视图中的悬浮按钮（`+`）菜单，动画更流畅，自适应布局更佳。
- 稳定性、无障碍体验与资源管理的小幅改进。

### 0.4.0 — 2026-12-03

- 在**打开数据库**界面新增可展开的快捷菜单，用于创建数据库或从文件、服务器打开。
- 提升了 Android 从锁屏唤醒时生物识别解锁的可靠性，保留已保存密钥，并支持取消或立即切换至密码解锁。

### 0.3.0 — 2026-11-29

- 全球多语言支持（21 种语言）及 RTL 布局。
- 启动时直接进入上次使用数据库的解锁界面。
- 更安全的 `.kdbx` 文件保存：写入后校验、出错时恢复/导出、附件合并以及更完善的 WebDAV 检查。
- 修复了 Android 上生物识别解锁卡死的问题。
- 修复了 Android 15+ 三键导航栏下的底部边距问题。

### 0.2.0 — 2026-11-28

- 全新设计的生成器，包含密码、密码短语与组合模式、彩色预览、熵值条、必选字符及可编辑计数器。
- 导入自定义图标时支持正方形（1:1）裁剪及清晰的错误提示。
- 顶部栏新增带确认的*“清空回收站”*按钮。
- 扩充 **Rifugio Aurora** 演示数据库（颜色、图标、收藏、模板、回收站、密码检查），若未修改则自动更新。
- 重新组织的设置界面与悬浮通知。

*特别感谢 Fatima。*

### 0.1.0 — 2026-11-27

KeePassMobile 首个版本：

- 离线管理 KeePass（`.kdbx`）数据库，支持本地加密和密钥文件。
- 通过 Android Keystore 进行生物识别解锁，提供屏幕保护和剪贴板自动清理。
- 适用于应用和浏览器的 Android 自动填充（Autofill）。
- 密码生成器、本地安全检查以及支持二维码扫描的 TOTP 验证码。
- 带加密离线缓存的 WebDAV（HTTPS）和 SFTP 同步。
- 提供意大利语和英语界面。

<a id="lang-zh-Hant"></a>

## 繁體中文

在 Google Play 發布的 **KeePassGo**（原名 **KeePassMobile**）版本歷史。
自 `1.0.0` 版本起，每次發布皆以 Git 標籤標記。

### 1.1.1 — 2026-12-22

- 修正金鑰檔案選取問題：在 Android 與 iOS 上現在同時支援 `.key` 與 `.keyx` 檔案，並更新全部 21 種語言的相關錯誤訊息。
- 產生金鑰檔案時現在預設建立具備 SHA-256 完整性校驗的 **XML 2.0 (`.keyx`)**（`keepass.keyx`），取代舊版 `.key`（XML 1.00）。

*特別感謝 Paolo。*

### 1.1.0 — 2026-12-19

- 在**設定 → 安全**中新增產生器可設定上限：密碼最多 65,536 個字元，通行片語最多 3,855 個字詞（為方便操作，滑桿仍維持在 64）。
- 組合模式始終限制於 65,536 個字元內，且各分頁偏好相互獨立。
- 可展開為全螢幕的彩色編碼預覽，附有**複製**與**重新產生**。
- 設定畫面視覺改善（數值加粗、文字更易閱讀）。

*特別感謝 Bonfra 與 Fatima。*

### 1.0.0 — 2026-12-16

- **KeePassMobile** 現已更名為 **KeePassGo**。

*特別感謝 Dominik。*

### 0.5.0 — 2026-12-11

- 在**設定 → 外觀**中新增選項：*「一次僅顯示一個受保護欄位」*，會自動隱藏其他已顯示的受保護欄位或 TOTP 驗證碼（於啟用*「隱藏密碼」*時生效）。

KeePassMobile 首個正式版摘要（無遙測，安全管理 KeePass KDBX 3.1–4.1 資料庫）：

- 本機檔案或具備加密離線快取的 WebDAV/SFTP 同步。
- Android 生物辨識解鎖、TOTP（2FA）與自動填入。
- 密碼/通行片語產生器及本機憑證安全性檢查。
- 支援 21 種語言的群組、標籤、範本、自訂欄位與淺色/深色主題。

*特別感謝 Davide。*

### 0.4.2 — 2026-12-11

- 副檔名篩選與驗證（資料庫為 `.kdbx`，金鑰檔為 `.key`），並提供專屬提示訊息。

### 0.4.1 — 2026-12-04

- 改善並統一主畫面與資料庫檢視中的浮動按鈕（`+`）選單，動畫更流暢且自適應版面更佳。
- 穩定性、無障礙支援與資源管理的小幅改善。

### 0.4.0 — 2026-12-03

- 在**開啟資料庫**畫面新增可展開的快捷選單，可建立資料庫或從檔案、伺服器開啟。
- 提升 Android 從鎖定畫面喚醒時生物辨識解鎖的可靠性，保留已儲存的金鑰，並可立即取消或改用密碼。

### 0.3.0 — 2026-11-29

- 全球多語言支援（21 種語言）與 RTL 版面配置。
- 啟動時直接進入上次使用資料庫的解鎖畫面。
- 更安全的 `.kdbx` 檔案儲存：寫入後驗證、錯誤時復原/匯出、附件合併與改善後的 WebDAV 檢查。
- 修正 Android 上生物辨識解鎖卡住的問題。
- 修正 Android 15+ 三鍵導覽列下的底部邊距。

### 0.2.0 — 2026-11-28

- 全新設計的產生器，支援密碼、通行片語與組合模式、彩色預覽、熵值條、必選字元與可編輯計數器。
- 匯入自訂圖示時提供正方形（1:1）裁切及清晰的錯誤訊息。
- 頂部列新增附確認的*「清空資源回收筒」*按鈕。
- 擴充 **Rifugio Aurora** 示範資料庫（顏色、圖示、最愛、範本、資源回收筒、密碼檢查），未修改時會自動更新。
- 重新整理的設定與浮動通知。

*特別感謝 Fatima。*

### 0.1.0 — 2026-11-27

KeePassMobile 第一個版本：

- 離線管理 KeePass（`.kdbx`）資料庫，支援本機加密與金鑰檔。
- 透過 Android Keystore 進行生物辨識解鎖、螢幕保護與自動清除剪貼簿。
- 適用於應用程式與瀏覽器的 Android 自動填入（Autofill）。
- 密碼產生器、本機安全性檢查與支援 QR 掃描的 TOTP 驗證碼。
- 具備加密離線快取的 WebDAV（HTTPS）與 SFTP 同步。
- 提供義大利文與英文介面。

<a id="lang-ja"></a>

## 日本語

Google Play で公開された **KeePassGo**（旧 **KeePassMobile**）のバージョン履歴です。
バージョン `1.0.0` 以降、各リリースには Git タグが付与されています。

### 1.1.1 — 2026-12-22

- Android と iOS で `.key` に加えて `.keyx` キーファイルも選択できるように修正し、関連するエラーメッセージを全21言語で更新しました。
- キーファイル生成時、従来の `.key`（XML 1.00）の代わりに SHA-256 整合性チェックサム付きの **XML 2.0（`.keyx`）**（`keepass.keyx`）を既定で作成するようになりました。

*Paolo への特別な感謝を込めて。*

### 1.1.0 — 2026-12-19

- ジェネレーター用に **設定 → セキュリティ** で上限を設定可能に：パスワードは最大 65,536 文字、パスフレーズは最大 3,855 語（使いやすさのためスライダーは 64 のまま）。
- 組み合わせモードは常に 65,536 文字以内に収まり、タブごとに独立した設定を保持。
- **コピー** と **再生成** を備えた、色分け対応の全画面展開プレビュー。
- 設定画面の視認性向上（値の太字表示と読みやすいテキスト）。

*Bonfra と Fatima への特別な感謝を込めて。*

### 1.0.0 — 2026-12-16

- **KeePassMobile** は **KeePassGo** に名称変更されました。

*Dominik への特別な感謝を込めて。*

### 0.5.0 — 2026-12-11

- **設定 → 外観** に新しいオプション *「保護フィールドを一度に 1 つだけ表示」* を追加。すでに表示されている他の保護フィールドや TOTP コードを自動的に隠します（*「パスワードを隠す」* が有効なときに動作）。

KeePassMobile 初回公式リリースの概要（テレメトリーなしの安全な KeePass KDBX 3.1–4.1 データベース管理）：

- ローカルファイル、または暗号化オフラインキャッシュ付き WebDAV/SFTP 同期。
- Android での生体認証ロック解除、TOTP（2FA）、自動入力。
- パスワード／パスフレーズ生成と認証情報のローカル安全性チェック。
- 21 言語対応のグループ、タグ、テンプレート、カスタムフィールド、ライト／ダークテーマ。

*Davide への特別な感謝を込めて。*

### 0.4.2 — 2026-12-11

- 専用メッセージ付きの拡張子フィルタリングと検証（データベースは `.kdbx`、キーファイルは `.key`）。

### 0.4.1 — 2026-12-04

- メイン画面とデータベースビューのフローティングボタン（`+`）メニューを改善・統一し、より滑らかなアニメーションと優れたレスポンシブレイアウトを実現。
- 安定性、アクセシビリティ、リソース管理の軽微な改善。

### 0.4.0 — 2026-12-03

- **データベースを開く** 画面に、データベースの作成やファイル・サーバーからの読み込みを行う展開式クイックメニューを追加。
- ロック画面復帰時の Android 生体認証ロック解除の信頼性を向上。保存された鍵を保持し、すぐにキャンセルまたはパスワード入力へ切り替え可能。

### 0.3.0 — 2026-11-29

- グローバル多言語対応（21 言語）と RTL レイアウト。
- 前回使用したデータベースのロック解除画面で直接起動。
- `.kdbx` ファイル保存の安全性向上：書き込み後の検証、エラー時の復元／エクスポート、添付ファイルのマージ、WebDAV チェックの強化。
- Android での生体認証ロック解除のフリーズを修正。
- Android 15+ の 3 ボタンナビゲーションバーにおける下部余白を修正。

### 0.2.0 — 2026-11-28

- パスワード／パスフレーズ／組み合わせモード、色付きプレビュー、エントロピーバー、必須文字、編集可能なカウンターを備えた刷新版ジェネレーター。
- カスタムアイコンのインポート時に正方形（1:1）トリミングと分かりやすいエラーメッセージを追加。
- 上部バーに確認付きの *「ごみ箱を空にする」* ボタンを追加。
- デモデータベース **Rifugio Aurora** を拡充（色、アイコン、お気に入り、テンプレート、ごみ箱、パスワードチェック）。未変更の場合は自動更新。
- 設定画面の再構成とフローティング通知。

*Fatima への特別な感謝を込めて。*

### 0.1.0 — 2026-11-27

KeePassMobile の初回バージョン：

- ローカル暗号化とキーファイル対応によるオフライン KeePass（`.kdbx`）データベース管理。
- Android Keystore による生体認証ロック解除、画面保護、クリップボードの自動消去。
- アプリ・ブラウザ向けの Android 自動入力（Autofill）。
- パスワード生成、ローカル安全性チェック、QR スキャン対応 TOTP コード。
- 暗号化オフラインキャッシュ付き WebDAV（HTTPS）および SFTP 同期。
- イタリア語および英語のインターフェース。

<a id="lang-ko"></a>

## 한국어

Google Play에 출시된 **KeePassGo**(이전 이름 **KeePassMobile**)의 버전 기록입니다.
`1.0.0` 버전부터 모든 릴리스는 Git 태그로 표시됩니다.

### 1.1.1 — 2026-12-22

- Android와 iOS에서 `.key`와 함께 `.keyx` 키 파일도 선택할 수 있도록 수정하고 관련 오류 메시지를 21개 언어 모두에서 업데이트했습니다.
- 키 파일 생성 시 이제 기존 `.key`(XML 1.00) 대신 SHA-256 무결성 체크섬이 포함된 **XML 2.0(`.keyx`)**(`keepass.keyx`)을 기본으로 생성합니다.

*Paolo에게 특별한 감사를 전합니다.*

### 1.1.0 — 2026-12-19

- 생성기를 위해 **설정 → 보안**에 새 구성 가능 제한 추가: 비밀번호 최대 65,536자, 암호문구 최대 3,855단어(편의를 위해 슬라이더는 64로 유지).
- 조합 모드는 항상 65,536자 이내로 유지되며 탭별로 독립적인 설정을 제공합니다.
- **복사** 및 **다시 생성**이 포함된 색상 구분 전체 화면 확장 미리보기.
- 설정 화면 시각적 개선(굵은 값 표시 및 더 읽기 쉬운 텍스트).

*Bonfra와 Fatima에게 특별한 감사를 전합니다.*

### 1.0.0 — 2026-12-16

- **KeePassMobile**의 이름이 **KeePassGo**로 변경되었습니다.

*Dominik에게 특별한 감사를 전합니다.*

### 0.5.0 — 2026-12-11

- **설정 → 모양**에 새 옵션 *"한 번에 하나의 보호된 필드만 표시"* 추가: 이미 표시된 다른 보호된 필드나 TOTP 코드를 자동으로 숨깁니다(*"비밀번호 숨기기"* 활성화 시 작동).

KeePassMobile 첫 공식 릴리스 요약(원격 분석 없는 안전한 KeePass KDBX 3.1–4.1 데이터베이스 관리):

- 로컬 파일 또는 암호화된 오프라인 캐시를 사용하는 WebDAV/SFTP 동기화.
- Android 생체 인식 잠금 해제, TOTP(2FA) 및 자동 완성.
- 비밀번호/암호문구 생성기 및 로컬 자격 증명 보안 검사.
- 21개 언어 지원 그룹, 태그, 템플릿, 사용자 지정 필드 및 라이트/다크 테마.

*Davide에게 특별한 감사를 전합니다.*

### 0.4.2 — 2026-12-11

- 전용 안내 메시지와 함께 확장자 필터링 및 검증(데이터베이스 `.kdbx`, 키 파일 `.key`).

### 0.4.1 — 2026-12-04

- 메인 화면과 데이터베이스 보기의 플로팅 버튼(`+`) 메뉴를 더욱 부드러운 애니메이션과 향상된 반응형 레이아웃으로 개선하고 통일했습니다.
- 안정성, 접근성 및 리소스 관리의 소규모 개선.

### 0.4.0 — 2026-12-03

- 데이터베이스를 만들거나 파일 또는 서버에서 열 수 있는 새로운 확장형 빠른 메뉴를 **데이터베이스 열기** 화면에 추가했습니다.
- 잠금 화면에서 깨어날 때 Android 생체 인식 잠금 해제의 신뢰성을 개선했으며, 저장된 키를 보존하고 즉시 취소하거나 비밀번호로 전환할 수 있습니다.

### 0.3.0 — 2026-11-29

- 글로벌 다국어 지원(21개 언어) 및 RTL 레이아웃.
- 마지막으로 사용한 데이터베이스의 잠금 해제 화면에서 바로 시작.
- 더욱 안전한 `.kdbx` 파일 저장: 쓰기 후 검증, 오류 시 복구/내보내기, 첨부 파일 병합 및 WebDAV 검사 강화.
- Android에서 생체 인식 잠금 해제가 멈추는 문제 수정.
- Android 15+의 3버튼 내비게이션 바 하단 여백 수정.

### 0.2.0 — 2026-11-28

- 비밀번호, 암호문구, 조합 모드, 색상 미리보기, 엔트로피 막대, 필수 문자 및 편집 가능한 카운터를 갖춘 개선된 생성기.
- 사용자 지정 아이콘 가져오기 시 정사각형(1:1) 자르기 및 명확한 오류 메시지.
- 상단 바에 확인 기능이 포함된 *"휴지통 비우기"* 버튼 추가.
- 데모 데이터베이스 **Rifugio Aurora** 확장(색상, 아이콘, 즐겨찾기, 템플릿, 휴지통, 비밀번호 검사), 수정되지 않은 경우 자동 업데이트.
- 재구성된 설정 및 플로팅 알림.

*Fatima에게 특별한 감사를 전합니다.*

### 0.1.0 — 2026-11-27

KeePassMobile 첫 번째 버전:

- 로컬 암호화 및 키 파일 지원을 포함한 오프라인 KeePass(`.kdbx`) 데이터베이스 관리.
- Android Keystore 기반 생체 인식 잠금 해제, 화면 보호 및 클립보드 자동 지우기.
- 앱 및 브라우저용 Android 자동 완성(Autofill).
- 비밀번호 생성기, 로컬 보안 검사 및 QR 스캔 기반 TOTP 코드.
- 암호화된 오프라인 캐시를 사용하는 WebDAV(HTTPS) 및 SFTP 동기화.
- 이탈리아어 및 영어 인터페이스.
