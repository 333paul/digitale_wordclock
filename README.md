# Digital WordClock

Eine moderne, digitale Wortuhr als plattformübergreifende Flutter-Anwendung für Web, Android, iOS, Windows, macOS und Linux. Die Uhr zeigt die aktuelle Uhrzeit in deutschen Worten an und lässt sich optional mit einer physischen LED-WordClock (ESP-Mikrocontroller) verbinden.

🔗 **Live-Demo im Browser:** [https://333paul.github.io/digitale_wordclock/](https://333paul.github.io/digitale_wordclock/)

---

## ✨ Funktionen

* **Deutsche Wortuhr-Logik:** Zeigt die Uhrzeit in ausgeschriebenen Worten an (z. B. *„ES IST VIERTEL NACH FÜNF“*) inklusive der vier Minutenpunkte in den Ecken.
* **Individuelle Farb-Themes:** Verschiedene Farbprofile (Weiß, Gold/Warmweiß, Violett, Blau, Türkis) passend zur Umgebung.
* **ESP-Hardware-Anbindung:** Kommuniziert über HTTP im lokalen Netzwerk direkt mit einer ESP-gesteuerten Wortuhr.
* **Benachrichtigungs-Indikator (Android):** Erkennt über einen nativen `NotificationListenerService`, ob ungelesene Benachrichtigungen auf dem Smartphone vorliegen, und gibt dies an die Uhr weiter.
* **Plattformübergreifend & Responsive:** Läuft flüssig im Browser, auf dem Desktop (Windows/macOS/Linux) sowie auf Smartphones.

---

## 📸 Screenshots

| Klassisch (Weiß) | Gold / Warmweiß | Violett |
| :---: | :---: | :---: |
| ![WordClock Weiß](docs/screenshots/screenshot_0.png) | ![WordClock Gold](docs/screenshots/screenshot_2.png) | ![WordClock Violett](docs/screenshots/screenshot_3.png) |

| Blau | Türkis (Hochformat) |
| :---: | :---: |
| ![WordClock Blau](docs/screenshots/screenshot_4.png) | ![WordClock Türkis](docs/screenshots/screenshot_5.png) |

---

## 🚀 Installation & Lokale Entwicklung

### Voraussetzungen
* [Flutter SDK](https://flutter.dev)
* Optional: Android Studio / Xcode / Visual Studio (je nach gewünschter Zielplattform)

### Projekt lokal ausführen

```bash
# 1. Repository klonen
git clone https://github.com

# 2. In das Flutter-App-Verzeichnis wechseln
cd digitale_wordclock/app

# 3. Abhängigkeiten installieren
flutter pub get

# 4. App starten (z. B. Chrome, Windows oder Android)
flutter run
```

---

## 📂 Projektstruktur

* `app/lib/main.dart` – Gesamte UI-Logik, Wortuhr-Berechnung und HTTP-Schnittstelle zum ESP.
* `app/android/app/src/main/kotlin/com/example/mywordclock/` – Native Android-Integration (`MainActivity.kt` & `NotifListenerService.kt`) für den Zugriff auf Benachrichtigungen.
* `docs/screenshots/` – Bildmaterial für die Dokumentation.
