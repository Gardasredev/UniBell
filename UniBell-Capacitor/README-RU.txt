UniBell — проект для упаковки текущего интерфейса в Android APK через Capacitor.

ЧТО УЖЕ ПОДГОТОВЛЕНО
- Текущий интерфейс UniBell помещён в www/index.html.
- Настроено имя приложения UniBell.
- Задан Android application ID: com.unibell.school.
- Подключены Capacitor Core и Android.

ЧТО НУЖНО ДЛЯ СБОРКИ
- Windows 10/11
- Node.js LTS: https://nodejs.org/
- Android Studio: https://developer.android.com/studio
- Android SDK (установить через Android Studio)

ПОШАГОВО (в папке этого проекта)
1. Распакуйте архив.
2. Откройте терминал в папке UniBell-Capacitor.
3. Выполните:
   npm install
4. Добавьте Android-проект:
   npx cap add android
5. Синхронизируйте веб-файлы:
   npx cap sync android
6. Откройте Android Studio:
   npx cap open android
7. В Android Studio выберите Build > Build Bundle(s) / APK(s) > Build APK(s).

Готовый APK обычно находится здесь:
android/app/build/outputs/apk/debug/app-debug.apk

ВАЖНО
Это подготовленный Capacitor-проект, а не уже собранный APK.
Для первого создания Android-папки и компиляции необходимы Node.js и Android SDK.
Интерфейс работает внутри Android WebView. Настоящие Android-виджеты, импорт фото/OCR,
локальное долговременное сохранение настроек и нативные уведомления пока не подключены.
СБОРКА БЕЗ ANDROID STUDIO (через GitHub Actions)
1. Создайте аккаунт на https://github.com/ (если его ещё нет).
2. Создайте новый пустой репозиторий с именем UniBell.
3. Загрузите в репозиторий ВСЕ файлы из этой папки, включая скрытую папку .github.
4. Откройте вкладку Actions в репозитории.
5. Выберите workflow "Build UniBell APK" и нажмите Run workflow.
6. Дождитесь зелёной галочки успешной сборки.
7. Откройте завершённый запуск workflow и скачайте артефакт UniBell-debug-apk.
8. Внутри ZIP будет app-debug.apk. Перешлите APK на Android и установите.

Android Studio на своём компьютере не нужна: сборка выполняется на серверах GitHub.
Для загрузки файлов можно пользоваться сайтом GitHub в браузере.\n