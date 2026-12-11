import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L10n
/// returned by `L10n.of(context)`.
///
/// Applications need to include `L10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L10n.localizationsDelegates,
///   supportedLocales: L10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L10n.supportedLocales
/// property.
abstract class L10n {
  L10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L10n of(BuildContext context) {
    return Localizations.of<L10n>(context, L10n)!;
  }

  static const LocalizationsDelegate<L10n> delegate = _L10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// main.dart
  ///
  /// In en, this message translates to:
  /// **'Opening shared document...'**
  String get msg6f3e533a;

  /// main.dart
  ///
  /// In en, this message translates to:
  /// **'Parsing secure content stream'**
  String get msgbca59325;

  /// main.dart
  ///
  /// In en, this message translates to:
  /// **'Z3nF113 needs storage permission to seamlessly manage, organize, and display your media files.'**
  String get z3nf113;

  /// No description provided for @e.
  ///
  /// In en, this message translates to:
  /// **'Failed to clear cache directory: {e}'**
  String e(Object e);

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Internal Storage'**
  String get msg21cefa9b;

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'LAN/SMB'**
  String get smb;

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Items moved successfully'**
  String get msg05d3c93c;

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Items copied successfully'**
  String get msgb7e3a1c2;

  /// No description provided for @e1.
  ///
  /// In en, this message translates to:
  /// **'Transfer failed: {e}'**
  String e1(Object e);

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Operation cancelled'**
  String get msga45bac47;

  /// No description provided for @e2.
  ///
  /// In en, this message translates to:
  /// **'Failed to connect to remote server: {e}'**
  String e2(Object e);

  /// No description provided for @e3.
  ///
  /// In en, this message translates to:
  /// **'Error creating folder: {e}'**
  String e3(Object e);

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Compression limit exceeded'**
  String get msg3df5ef6c;

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Unknown Artist'**
  String get msg5e32276d;

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Local Folders'**
  String get msg497ec49d;

  /// No description provided for @e4.
  ///
  /// In en, this message translates to:
  /// **'Failed to download remote file: {e}'**
  String e4(Object e);

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Cannot move folder to itself or same location'**
  String get msg6b9ca1dd;

  /// No description provided for @e5.
  ///
  /// In en, this message translates to:
  /// **'Failed to move items: {e}'**
  String e5(Object e);

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Cannot copy folder to itself or same location'**
  String get msg5238524c;

  /// No description provided for @e6.
  ///
  /// In en, this message translates to:
  /// **'Failed to copy items: {e}'**
  String e6(Object e);

  /// providers\media_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get msgc806d0fa;

  /// providers\media_provider.dart
  ///
  /// In en, this message translates to:
  /// **'APK'**
  String get msg03070d08;

  /// providers\media_provider.dart
  ///
  /// In en, this message translates to:
  /// **'FTP Share'**
  String get ftp;

  /// providers\media_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Web Share'**
  String get web;

  /// providers\media_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Device Gallery (Auto)'**
  String get msge86bd662;

  /// providers\media_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Device Audio Library (Auto)'**
  String get msg16166a01;

  /// providers\media_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Internal Storage (Scan All Folders)'**
  String get msgbb34b7ec;

  /// providers\media_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Device Gallery (Screenshots)'**
  String get msg26a1f2d9;

  /// services\apk_installer_service.dart
  ///
  /// In en, this message translates to:
  /// **'Extracting APK package...'**
  String get msg39e11368;

  /// services\apk_installer_service.dart
  ///
  /// In en, this message translates to:
  /// **'No installable APK found in package'**
  String get apk;

  /// services\apk_installer_service.dart
  ///
  /// In en, this message translates to:
  /// **'Cannot launch split APK installer'**
  String get apk1;

  /// services\background_archive_service.dart
  ///
  /// In en, this message translates to:
  /// **'Compressing files'**
  String get msg2f0138ad;

  /// services\background_archive_service.dart
  ///
  /// In en, this message translates to:
  /// **'Archive created successfully'**
  String get msga2292820;

  /// services\background_archive_service.dart
  ///
  /// In en, this message translates to:
  /// **'Extracting archive'**
  String get msg0683ca6b;

  /// services\background_archive_service.dart
  ///
  /// In en, this message translates to:
  /// **'Archive extracted successfully'**
  String get msg1f216eda;

  /// services\background_archive_service.dart
  ///
  /// In en, this message translates to:
  /// **'Operation failed'**
  String get msg5fa802be;

  /// services\background_archive_service.dart
  ///
  /// In en, this message translates to:
  /// **'Yes/No'**
  String get msg8fccf382;

  /// services\background_archive_service.dart
  ///
  /// In en, this message translates to:
  /// **'Extraction successful. Open location?'**
  String get msgc18fb099;

  /// services\background_archive_service.dart
  ///
  /// In en, this message translates to:
  /// **'Compression successful. Open location?'**
  String get msg_compress_open_location;

  /// services\background_archive_service.dart
  ///
  /// In en, this message translates to:
  /// **'No compressible files found'**
  String get msg4367e85a;

  /// services\background_archive_service.dart
  ///
  /// In en, this message translates to:
  /// **'Unsupported format'**
  String get msg60a4545d;

  /// services\background_archive_service.dart
  ///
  /// In en, this message translates to:
  /// **'No archive files found'**
  String get msg226519e7;

  /// services\folder_share_service.dart
  ///
  /// In en, this message translates to:
  /// **'No items to share.'**
  String get msg88d150c7;

  /// No description provided for @e7.
  ///
  /// In en, this message translates to:
  /// **'Error reading shared file: {e}'**
  String e7(Object e);

  /// services\remote\lan_client.dart
  ///
  /// In en, this message translates to:
  /// **'Z3nF113 LAN/SMB Virtual Storage Bridge\n'**
  String get z3nf113smbvirtualstoragebridgen;

  /// services\remote\saf_client.dart
  ///
  /// In en, this message translates to:
  /// **'New Folder'**
  String get msgf3a485df;

  /// services\remote\saf_client.dart
  ///
  /// In en, this message translates to:
  /// **'New File'**
  String get msge48a7157;

  /// services\settings_backup_service.dart
  ///
  /// In en, this message translates to:
  /// **'Settings backed up to Z3nF113/Backups/Settings/'**
  String get z3nf113backupssettings;

  /// services\settings_backup_service.dart
  ///
  /// In en, this message translates to:
  /// **'Please select a valid .json settings backup file'**
  String get json;

  /// No description provided for @e8.
  ///
  /// In en, this message translates to:
  /// **'Settings restore failed: {e}'**
  String e8(Object e);

  /// No description provided for @url.
  ///
  /// In en, this message translates to:
  /// **'Cannot open link {url}'**
  String url(Object url);

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'About Z3nF113'**
  String get z3nf1131;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'v1.0.43 (View)'**
  String get v1041;

  /// Button label to view changelog on the about screen
  ///
  /// In en, this message translates to:
  /// **'Version updates'**
  String get ui_view_update;

  /// No description provided for @update_github_check.
  ///
  /// In en, this message translates to:
  /// **'GitHub version check'**
  String get update_github_check;

  /// No description provided for @update_current_version.
  ///
  /// In en, this message translates to:
  /// **'Current version: {version}'**
  String update_current_version(String version);

  /// No description provided for @update_checking.
  ///
  /// In en, this message translates to:
  /// **'Checking for updates…'**
  String get update_checking;

  /// No description provided for @update_latest.
  ///
  /// In en, this message translates to:
  /// **'You\'re on the latest version'**
  String get update_latest;

  /// No description provided for @update_new_version.
  ///
  /// In en, this message translates to:
  /// **'New version available: {version}'**
  String update_new_version(String version);

  /// No description provided for @update_check_failed.
  ///
  /// In en, this message translates to:
  /// **'Update check failed. Check your network and try again.'**
  String get update_check_failed;

  /// No description provided for @update_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get update_retry;

  /// No description provided for @update_dialog_ignore.
  ///
  /// In en, this message translates to:
  /// **'Ignore'**
  String get update_dialog_ignore;

  /// No description provided for @update_dialog_update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update_dialog_update;

  /// No description provided for @update_startup_prompt.
  ///
  /// In en, this message translates to:
  /// **'Prompt on startup'**
  String get update_startup_prompt;

  /// No description provided for @update_dialog_no_remind.
  ///
  /// In en, this message translates to:
  /// **'Don\'t remind again'**
  String get update_dialog_no_remind;

  /// No description provided for @update_prompt_off_hint.
  ///
  /// In en, this message translates to:
  /// **'Startup update prompts turned off. Re-enable it on the Version Update page.'**
  String get update_prompt_off_hint;

  /// No description provided for @update_changelog_empty.
  ///
  /// In en, this message translates to:
  /// **'No changelog provided for this version'**
  String get update_changelog_empty;

  /// No description provided for @update_ignored_hint.
  ///
  /// In en, this message translates to:
  /// **'Startup prompt for this version is ignored'**
  String get update_ignored_hint;

  /// No description provided for @update_download_install.
  ///
  /// In en, this message translates to:
  /// **'Download & Install'**
  String get update_download_install;

  /// No description provided for @update_downloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading update…'**
  String get update_downloading;

  /// No description provided for @update_download_failed.
  ///
  /// In en, this message translates to:
  /// **'Download failed. Please try again.'**
  String get update_download_failed;

  /// No description provided for @update_view_github.
  ///
  /// In en, this message translates to:
  /// **'View on GitHub'**
  String get update_view_github;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Z3nF113 is a beautiful, smooth, open-source file manager and offline media center built with Flutter. Designed for ultimate performance, clean glassmorphism aesthetics, and seamless user experience.'**
  String get z3nf113flutter;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Blazing Fast'**
  String get msga12ebf50;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Stateless caching & async scanning'**
  String get msgfccb5a01;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Encrypted Secure Workspace'**
  String get msg6d8fbdac;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Supports FTP, LAN, SFTP and WebDAV'**
  String get ftpsftpwebdav;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Beautiful Interface'**
  String get msge8f352b9;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'AMOLED Pure Black & Vibrant Themes'**
  String get amoled;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Star on Repository'**
  String get msge8069659;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Join Telegram Channel'**
  String get telegram;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Share App with Friends'**
  String get msg5f84adea;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Recommend Z3nF113, a beautiful offline file manager and media center: https://github.com/l930203811/ZenFile/releases'**
  String get z3nf113httpsgithubcoml930203811z3nf113releases;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'View GitHub Source'**
  String get github;

  /// No description provided for @officialWebsite.
  ///
  /// In en, this message translates to:
  /// **'Visit the Official Website'**
  String get officialWebsite;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Contact: 930203811@qq.com'**
  String get sequeldpdnsorg;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Email copied to clipboard'**
  String get msged8518d7;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'QQ group number copied to clipboard'**
  String get qq;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Crafted by n1g31'**
  String get bysequel;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Modifications © 2026 Z3nF113. All rights reserved.'**
  String get z3nf1132;

  /// About screen derived-from-NFile attribution
  ///
  /// In en, this message translates to:
  /// **'Based on NFile by Senzme. Original copyright © 2026 NFile.'**
  String get based_on_nfile;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your support keeps me going ❤️'**
  String get msg138d3725;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Alipay'**
  String get msgccd097a7;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'WeChat Pay'**
  String get msgbffe28c8;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Long press image to save to gallery. Thank you for your support!'**
  String get msg0537b04e;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Download Z3nF113'**
  String get z3nf113v1041;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'123 Cloud Drive'**
  String get msg9d287020;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'115 Cloud Drive'**
  String get msgb2b41b6a;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Baidu Netdisk'**
  String get msg77ee718b;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Quark Cloud Drive'**
  String get msgbff1432a;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'PikPak Cloud Drive'**
  String get msge03395d0;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Added full SVG support (thumbnail preview & viewing)'**
  String get svg;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Added archive format color coding (zip/rar/7z/tar/gz each have unique colors)'**
  String get ziprar7ztargz;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Added remote file download-before-play feature'**
  String get msg09a6e11b;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Fixed issue where extraction couldn\'t jump to browse page from category page'**
  String get msg1c3206b8;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Fixed page freeze issues with \'View Cache Directory\' and \'Open Location After Extraction\''**
  String get msgb1e4da91;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Optimized file date format to yyyy-MM-dd'**
  String get yyyymmdd;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Optimized default 24-hour time display'**
  String get msg4c425252;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Fully optimized path bar (more compact breadcrumb buttons and arrow styles)'**
  String get msg1eaf4abb;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Tab bar and path bar moved up to give more space for file list'**
  String get msgd3381817;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Dual-window header area streamlined (height reduced by 30%)'**
  String get msg342688b2;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remote server replaces inactive tab in dual-window mode'**
  String get msg8954452f;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Back gesture optimized: returns clear selection instead of exiting page when items selected'**
  String get msgac5a0315;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Two-finger right swipe opens drawer, two-finger left swipe switches category/browse page'**
  String get msg1904388e;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Added two-finger swipe toggle (can be disabled in General & Behavior settings)'**
  String get msg2762c070;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Progress bar changed to circular ring style with percentage in center'**
  String get msg48dca69a;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remote path compatibility fix (Windows platform path separator issue)'**
  String get windows;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Address bar toggle now controls styled path breadcrumbs'**
  String get msg65eefc98;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Default home page setting (choose category or browse page as startup)'**
  String get msg96a6856a;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'New app installer icon (natural Zen style)'**
  String get msg250213fd;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Circular percentage progress bar (shown during copy/move)'**
  String get msg7f53e8b1;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Progress bar auto-closes after successful operation, no manual confirmation needed'**
  String get msg051469b5;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'File operation menu changed to bottom popup (no longer covers tab bar)'**
  String get msge4c4d5e2;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Selection mode action bar moved to bottom (with selected count indicator)'**
  String get msga33dbb51;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Fixed: click to enter app details after switching icon'**
  String get msge6c84f11;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Fixed: abnormal local page switch after remote copy'**
  String get msg46b8ca8f;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Text viewer long-press menu supports copy and select all'**
  String get msgb3dea5f5;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Drag-and-drop popup layout optimized (more compact)'**
  String get msga4c92214;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Category page icons support circle/square background toggle'**
  String get msg32854144;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Category icon shape setting (switch in Appearance & Theme)'**
  String get msg3a93e257;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Z3nF113 First Release'**
  String get z3nf1133;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Multi-tab Support'**
  String get msg47b760ed;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remote Server Connection (FTP/SFTP/WebDAV/SMB)'**
  String get ftpsftpwebdavsmb;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'File Encryption Vault'**
  String get msg4b736dfb;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'FTP/WebDAV Server Features'**
  String get ftpwebdav;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Custom Theme & Appearance Settings'**
  String get msg03257c2d;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remote server file drag-and-drop operation optimization'**
  String get msg5cce42e6;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Custom app desktop icon feature improved'**
  String get msg074f1ce7;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Long press in remote server file list may trigger drag-and-drop popup (will be fixed in next version)'**
  String get msg5c66ffab;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'If you have any suggestions or find bugs, please feedback via email 930203811@qq.com or QQ group 792408214.'**
  String get bug1sequeldpdnsorgqq792408214;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Long press to save image'**
  String get msgd054a84c;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Image load failed'**
  String get msgb3b83e12;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Storage permission required to save image'**
  String get msgc2790d54;

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Image saved to gallery'**
  String get msg1292d351;

  /// No description provided for @e9.
  ///
  /// In en, this message translates to:
  /// **'Save failed: {e}'**
  String e9(Object e);

  /// ui\screens\all_recent_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No files to share'**
  String get msg7a4ee0c7;

  /// ui\screens\all_recent_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Items deleted successfully'**
  String get msg45326802;

  /// No description provided for @e10.
  ///
  /// In en, this message translates to:
  /// **'Share error: {e}'**
  String e10(Object e);

  /// ui\screens\all_recent_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get msg4fb42e6e;

  /// ui\screens\all_recent_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Cut to clipboard'**
  String get msge5212c58;

  /// ui\screens\all_recent_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get msgc8ce4b36;

  /// ui\screens\all_recent_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enter new name'**
  String get msgf139c5cf;

  /// Title of warning dialog when file extension is changed during rename
  ///
  /// In en, this message translates to:
  /// **'Extension Change'**
  String get msg_rename_extension_warning_title;

  /// Content of warning dialog when file extension is changed during rename
  ///
  /// In en, this message translates to:
  /// **'You are changing the file extension, which may prevent the file from opening correctly. Are you sure you want to continue?'**
  String get msg_rename_extension_warning_content;

  /// Confirm button text in extension change warning dialog
  ///
  /// In en, this message translates to:
  /// **'Confirm Change'**
  String get msg_rename_extension_confirm;

  /// ui\screens\all_recent_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete File'**
  String get msg53518c22;

  /// ui\screens\all_recent_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No recent files'**
  String get msg47809e5d;

  /// ui\screens\all_recent_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Newly created or downloaded files will appear here.'**
  String get msg7a7e6c25;

  /// ui\screens\archive_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete Selected Items'**
  String get msg765d1698;

  /// ui\screens\archive_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Items deleted successfully ✓'**
  String get msg365f2f0a;

  /// No description provided for @successcount.
  ///
  /// In en, this message translates to:
  /// **'Successfully added {successCount} items to archive ✓'**
  String successcount(Object successCount);

  /// No description provided for @count.
  ///
  /// In en, this message translates to:
  /// **'Pasted {count} items to archive ✓'**
  String count(Object count);

  /// ui\screens\archive_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Cannot read archive'**
  String get msg39cb3352;

  /// ui\screens\archive_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Extract to Current Folder'**
  String get msg99abedc6;

  /// ui\screens\archive_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add Files'**
  String get msg8d0cfb58;

  /// ui\screens\audio_player\audio_artwork_widget.dart
  ///
  /// In en, this message translates to:
  /// **'Lossless Audio'**
  String get msg5bf1fb72;

  /// ui\screens\audio_player\audio_controls_widget.dart
  ///
  /// In en, this message translates to:
  /// **'Sleep Timer'**
  String get msg47cab5ae;

  /// ui\screens\audio_player\audio_player_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Background playback stopped'**
  String get msg50c1b248;

  /// ui\screens\audio_player\audio_player_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Background playback enabled'**
  String get msg6d16d396;

  /// ui\screens\audio_player\audio_player_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Shuffle: Off'**
  String get msg3038d9b8;

  /// ui\screens\audio_player\audio_player_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Background Playback'**
  String get msg29eed1da;

  /// ui\screens\audio_player\audio_player_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Tap to stop background playback'**
  String get msg4aa059f7;

  /// ui\screens\audio_player\audio_player_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show notification with controls'**
  String get msg8f7f4490;

  /// ui\screens\audio_player\audio_player_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Sound Effects & Equalizer'**
  String get msgb7c87215;

  /// ui\screens\audio_player\audio_player_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Audio File Info'**
  String get msgfc449780;

  /// ui\screens\backup_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get msgb4fbc92c;

  /// ui\screens\backup_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Back up current settings to the selected path'**
  String get z3nf113backupssettings1;

  /// ui\screens\backup_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Select a backup file from the list below to restore'**
  String get json1;

  /// ui\screens\backup_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Backup Directory'**
  String get msg534c621a;

  /// ui\screens\backup_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'File Size'**
  String get msg396b7d3f;

  /// ui\screens\backup_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Last Backup Time'**
  String get msgc047ee32;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No data to export.'**
  String get msg917fd6ef;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'SQLite Database Reader'**
  String get sqlite;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Table Structure'**
  String get msg03a0d224;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'SQL Console'**
  String get sql;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Failed to open database'**
  String get msge2f0fe67;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No tables found in this database.'**
  String get msg8bb11da4;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Search rows...'**
  String get msg7796aa3e;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No rows found'**
  String get msg15f26697;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Structure details not loaded.'**
  String get msg0eaa935b;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'SQL Editor'**
  String get sql1;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'SELECT Template'**
  String get select;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Export results as CSV'**
  String get csv;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Execute SELECT query to view results.'**
  String get select1;

  /// ui\screens\database_reader_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Error executing query.'**
  String get msgd1ad9002;

  /// No description provided for @targetpath.
  ///
  /// In en, this message translates to:
  /// **'Path copied: {targetPath}'**
  String targetpath(Object targetPath);

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Next Level'**
  String get msg6ed14da7;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete Selected'**
  String get msgcd0b9aca;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this item?'**
  String get msgee14ee27;

  /// No description provided for @filenamecreatedname.
  ///
  /// In en, this message translates to:
  /// **'\"{fileName}\" already exists, created \"{createdName}\".'**
  String filenamecreatedname(Object createdName, Object fileName);

  /// No description provided for @foldernamecreatedname.
  ///
  /// In en, this message translates to:
  /// **'\"{folderName}\" already exists, created \"{createdName}\".'**
  String foldernamecreatedname(Object createdName, Object folderName);

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Create new blank text document'**
  String get msgbd165c40;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'New Archive'**
  String get msg68ac91eb;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Compress current folder contents'**
  String get msg881f6a80;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'View & Sort Options'**
  String get msg97301f64;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'List View'**
  String get msg829cb1dd;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Size & Spacing Options'**
  String get msg0a4ebb8d;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Icon & Folder Size'**
  String get msg88062f93;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Size & Spacing'**
  String get msga7c781f5;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get msga2946a1a;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Name (Z-A)'**
  String get za;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Size (Large)'**
  String get msg2e2a26bb;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This Folder Only'**
  String get msgf437ace4;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This directory contains no files or subfolders.'**
  String get msg551f98ba;

  /// z3nf113_end_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get ui_favorites;

  /// ui\widgets\favorites_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Swipe up from the bottom of the screen to open Favorites'**
  String get ui_favorites_swipe_hint;

  /// ui/widgets/nav_bar_settings_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Pin action bar'**
  String get ui_pin_browse_bar;

  /// ui/widgets/nav_bar_settings_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Keep the bottom action bar visible while scrolling instead of auto-collapsing'**
  String get ui_pin_browse_bar_hint;

  /// ui\widgets\favorites_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Long-press an item to drag and reorder'**
  String get ui_favorites_reorder_hint;

  /// ui\screens\network_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Long-press a card to drag and reorder'**
  String get ui_connection_reorder_hint;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add to Favorites'**
  String get ui_new_favorite;

  /// file_action_dialogs.dart
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get ui_favorite;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Favorited {name}'**
  String msg_favorited(Object name);

  /// z3nf113_end_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Add to Favorites'**
  String get ui_add_to_favorites;

  /// z3nf113_end_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get ui_group;

  /// z3nf113_end_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'New Group'**
  String get ui_new_group;

  /// z3nf113_end_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Group Name'**
  String get ui_group_name;

  /// z3nf113_end_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get ui_default_group;

  /// z3nf113_end_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get ui_add;

  /// favorites edit
  ///
  /// In en, this message translates to:
  /// **'Edit Favorite'**
  String get ui_edit_favorite;

  /// favorites select group
  ///
  /// In en, this message translates to:
  /// **'Select Group'**
  String get ui_select_group;

  /// favorites save
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get ui_save;

  /// favorites rename group
  ///
  /// In en, this message translates to:
  /// **'Rename Group'**
  String get ui_rename_group;

  /// favorites delete group
  ///
  /// In en, this message translates to:
  /// **'Delete Group'**
  String get ui_delete_group;

  /// favorites delete group confirm
  ///
  /// In en, this message translates to:
  /// **'Deleting group \"{name}\" will also remove all favorites inside it. This cannot be undone.'**
  String msg_delete_group_confirm(Object name);

  /// z3nf113_end_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Please enter a path'**
  String get msg_please_enter_path;

  /// z3nf113_end_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get msg_please_enter_name;

  /// z3nf113_end_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Please enter a group name'**
  String get msg_please_enter_group_name;

  /// z3nf113_end_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'This path is already favorited'**
  String get msg_favorite_exists;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enable custom sort for this folder'**
  String get msg4dfc167a;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add Shortcut'**
  String get msge4c84f81;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'System Root'**
  String get msgd730e478;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Network Connections'**
  String get msg35546526;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add Network Connection'**
  String get msg67a6ea5e;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove Connection'**
  String get msgcc51d6c2;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Home Categories'**
  String get msg6e0f9cef;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Empty Folder'**
  String get msge9691076;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Cancel Operation'**
  String get msg17093362;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Global Search'**
  String get msg681c0f39;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Documents Only'**
  String get msg0c36f64f;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Audio Only'**
  String get msg26b041dd;

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Archives Only'**
  String get msge632ba85;

  /// No description provided for @label.
  ///
  /// In en, this message translates to:
  /// **'{label} filter activated'**
  String label(Object label);

  /// ui\screens\directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hidden Folders'**
  String get msg0e77af8a;

  /// No description provided for @e11.
  ///
  /// In en, this message translates to:
  /// **'Load error: {e}'**
  String e11(Object e);

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'(Blank Slide)'**
  String get msg5937f822;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Saved successfully ✓'**
  String get msg360d0b37;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'PDF Display Settings'**
  String get pdf;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Optimize rendering performance for large, complex, or scanned documents.'**
  String get msg09c933bf;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Standard Mode'**
  String get msg701a85d4;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Best for text documents'**
  String get msg2722d1a7;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Suitable for brochures and photos'**
  String get msgb2b08d54;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Page Layout'**
  String get msg8b519c02;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Continuous (vertical scroll list)'**
  String get msg7f2cd152;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Scroll Direction'**
  String get msg151ea324;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Vertical (scroll top to bottom)'**
  String get msg7d45ded6;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enable Text Selection'**
  String get msg176ef589;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Disabling can significantly improve page rendering speed and eliminate scroll lag.'**
  String get msg864f8706;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'New Document'**
  String get msgd28847a2;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'More Options'**
  String get msg3007c452;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Word Wrap'**
  String get msg452dba7c;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show Line Numbers'**
  String get msgc31f9440;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open with Other App'**
  String get msg1d93c30b;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'(Empty File)'**
  String get msgace80573;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open with App'**
  String get msg030f48bd;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Share feature coming soon'**
  String get msgfd96af00;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get ui_share;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'FTP server stopped successfully'**
  String get ftp1;

  /// No description provided for @ftpe.
  ///
  /// In en, this message translates to:
  /// **'Error starting FTP server: {e}'**
  String ftpe(Object e);

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Please stop the server before changing configuration'**
  String get msg5c202e56;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Change Port'**
  String get msgfca29cb3;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Invalid port number'**
  String get msg8a0b5bf5;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Set Username'**
  String get msg3bce2199;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Username cannot be empty'**
  String get msg0b62b5ce;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'FTP Server'**
  String get ftp2;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Please stop the server before editing settings'**
  String get msg5ab96a6d;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Change Directory'**
  String get msgc400f106;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Set User'**
  String get msgb5eb59fc;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Anonymous Access'**
  String get msg70c53afb;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Create Shortcut'**
  String get msg8e2021aa;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get msgd70e9bdf;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Network Status'**
  String get msg7ae644e4;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Server Address'**
  String get msg5d57821d;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Home Directory'**
  String get msgfefea1b3;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show Hidden Files'**
  String get msg124d9054;

  /// ui\screens\ftp_server_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Secure FTP connection based on explicit TLS'**
  String get tlsftp;

  /// ui\screens\global_search_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get msg1f4c1042;

  /// ui\screens\global_search_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Search in this folder...'**
  String get msgf2ef53c0;

  /// ui\screens\global_search_screen.dart
  ///
  /// In en, this message translates to:
  /// **'More Actions'**
  String get msgfff96ede;

  /// ui\screens\global_search_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Search your storage'**
  String get msg88e45bb8;

  /// No description provided for @query.
  ///
  /// In en, this message translates to:
  /// **'No matches found for \"{_query}\"'**
  String query(Object _query);

  /// ui\screens\home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Dashboard refreshed successfully'**
  String get msge109d1ea;

  /// ui\screens\home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Press again to exit app'**
  String get msg05cea075;

  /// ui\screens\home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Exit App'**
  String get msg7498c202;

  /// ui\screens\home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit? Press back again or tap exit to close the app.'**
  String get msg03247b17;

  /// ui\screens\home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Refresh Dashboard'**
  String get msg354c1c9a;

  /// ui\screens\home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Custom Quick Categories'**
  String get msg19021d08;

  /// ui\screens\html_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'HTML Preview'**
  String get html;

  /// ui\screens\internal_file_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enter folder name'**
  String get msgfba1f416;

  /// ui\screens\internal_file_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Select folder'**
  String get msg33b0b21c;

  /// ui\screens\internal_file_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clear Selection'**
  String get msgff3200cc;

  /// ui\screens\internal_file_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Folder is empty'**
  String get msg4614630a;

  /// ui\screens\internal_file_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Use this folder'**
  String get msg5dc1fa7b;

  /// ui\screens\internal_file_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Select Storage Drive'**
  String get selectStorageDrive;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'items'**
  String get items;

  /// ui\screens\markdown_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Markdown Preview'**
  String get markdown;

  /// No description provided for @count1.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {count} selected items?'**
  String count1(Object count);

  /// No description provided for @count2.
  ///
  /// In en, this message translates to:
  /// **'Successfully deleted {count} items'**
  String count2(Object count);

  /// No description provided for @pastedcountdestdir.
  ///
  /// In en, this message translates to:
  /// **'Pasted {pastedCount} items to {destDir}'**
  String pastedcountdestdir(Object destDir, Object pastedCount);

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No files to share.'**
  String get msgfadbb0bc;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No physical files found to rename'**
  String get msg3ad97542;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Modified Time'**
  String get msg1303e638;

  /// Creation time of the file or folder
  ///
  /// In en, this message translates to:
  /// **'Creation Time'**
  String get prop_created;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Media Info'**
  String get msg5bab3781;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Items Selected'**
  String get msg880a18f3;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Total Size'**
  String get msgea9ecb93;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Long press to open with...'**
  String get msg5556baa3;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get msg631cd220;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Deleted {name}'**
  String name(Object name);

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show in Location'**
  String get msgcd8264f1;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open with...'**
  String get msg2a4cfb07;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'File not found or cannot be shared.'**
  String get msg8bf52387;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Paste Here'**
  String get msg419be096;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Newest First'**
  String get msg5093bc80;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'By Date'**
  String get msgbc74b5a8;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Newest First (grouped by month)'**
  String get msgef7ae768;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{month}/{year}'**
  String ui_month_group_header(int year, int month);

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Oldest First (grouped by month)'**
  String get msgb8140039;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unknown Date'**
  String get msg424a0110;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'All Items'**
  String get msgb19671d6;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Date & Time'**
  String get msg11fea612;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'File Size / Item Count'**
  String get msg12e86877;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'None / Hidden'**
  String get msg7908038f;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Do not show extra info on the right'**
  String get msg9136d4dc;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show last modified date and time'**
  String get msg84986f91;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Files show size, folders show item count'**
  String get msgfc000737;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose trailing info style'**
  String get msg83de16cc;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose what is displayed on the right side of files and folders when the three-dot action button is hidden.'**
  String get msgaa2a18a1;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show Address Bar'**
  String get msg26e4c5d6;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show editable Windows Explorer-style address bar at top of file list'**
  String get windows1;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open image/video shortcuts directly in folder (gallery) preferred view'**
  String get msg74e86197;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hide Android Navigation Bar'**
  String get msga1fbf3c6;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hide bottom nav bar to maximize screen space (swipe up to show)'**
  String get msg02dddc02;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clear all remembered \'Open With\' associations'**
  String get msg50923c95;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Skip \'Open With\' dialog'**
  String get msg6fdc09ac;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bypass app selection dialog, open files directly with default viewer'**
  String get msg0a4b0442;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose to start in category or browse page'**
  String get msge1157984;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose single or two-finger swipe to switch pages'**
  String get msgae1854a2;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show action bar in browse page with back, forward, new, duplicate tab, up'**
  String get msg11b1ec65;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show system files and folders starting with dot(.)'**
  String get msg7e7765b6;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show folder and file count headers'**
  String get msg86f3d70f;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show total folder and file count under storage header'**
  String get msg40e9c325;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Toggle between 12-hour (AM/PM) and 24-hour time format in list'**
  String get ampm24;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hide time and date in list'**
  String get msg25ee6612;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Completely hide modification date and time for files and folders'**
  String get msg337359a6;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Calculate and display total file and folder count in directory'**
  String get msga517863e;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Calculate and display total size of all files in directory (may affect list performance)'**
  String get msg59a24fcb;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show navigation bar at top or bottom'**
  String get msg309e2a28;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get msge34c23ff;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Navigation bar displayed at the top of the page'**
  String get msg3341e3ed;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bottom'**
  String get msg8c414b06;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Navigation bar displayed at the bottom of the page'**
  String get msg5d2c8e7f;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show only icons in selection action bar on browse and media pages'**
  String get msg9b7639ac;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Brief flash and scroll to exited folder when going back'**
  String get msgdd69671b;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show actual image and video thumbnails instead of generic file icons'**
  String get msg57736228;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Allow file names to wrap to 3 lines instead of truncating'**
  String get msg1eda8a50;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hide three-dot menu button next to folders and files'**
  String get msgc7196afd;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Long press and drag folders or files to move them to other folders'**
  String get msgad54815d;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show options popup when dragging and dropping files (copy, move, compress)'**
  String get msg5dff8f2d;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Allow opening multiple folders in separate tabs for quick navigation'**
  String get msg4b0a7063;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Browse two directories side by side and easily transfer files'**
  String get msgf04ac00d;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open last browsed folder when starting app'**
  String get msgd1591ba4;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Move deleted files and folders to hidden recycle bin instead of permanent deletion'**
  String get msg25792550;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Theme Color / Dynamic Theme'**
  String get msg1b9633fe;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Folder Icon Style'**
  String get msg64db4c2d;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'App Drawer Button Style'**
  String get msgece44aa5;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'AMOLED Pure Black Mode'**
  String get amoled1;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Use pure black background for AMOLED screens in dark mode'**
  String get amoled2;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'App Typography / Font'**
  String get msg5228b59f;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Custom Shortcuts'**
  String get msge7d18d73;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Rearrange and toggle visibility of quick category items'**
  String get msg036fe6a4;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Search settings...'**
  String get msgead3e5c5;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Settings Categories'**
  String get msg2590095f;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'General & Behavior'**
  String get msgfdae44c3;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Default screen, navigation controls and shortcuts'**
  String get msgeae34685;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Theme, app icon, folder style and typography'**
  String get msg91b228b8;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'File Browser Options'**
  String get msgad6e8bb8;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Address bar, hidden files, tabs and drag-and-drop'**
  String get msg8ddc4963;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Folder size, count and time/date format'**
  String get msg45db4e2a;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Default gallery view and thumbnail preview'**
  String get msg09ca4d86;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open actions and default viewer configuration'**
  String get msgeb3693fb;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Recycle bin toggle and auto-delete duration'**
  String get msg3a6a39ae;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Backup or restore all app settings'**
  String get msg9edfaff3;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Try searching other keywords'**
  String get msg99c9cc56;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Default Home Page'**
  String get msga432d127;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Category Page'**
  String get msg226fc6ae;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Swipe to Switch Pages'**
  String get msgd48a082d;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Single Finger Swipe'**
  String get msgaac01f32;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remember Last Opened Folder'**
  String get msg59c7debc;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hide text labels in bottom bar (Home/Browse) for cleaner, more compact look'**
  String get msgce732d8a;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'File Browser & Navigation'**
  String get msg1cfeaace;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Highlight Exited Folder'**
  String get msgd33e3082;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Media & Default Actions'**
  String get msga4333788;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Default Gallery Preferred View'**
  String get msg20c87c8e;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'All default viewer selections have been reset'**
  String get msg72b1f919;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enable Recycle Bin'**
  String get msge99f4762;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Browse Page'**
  String get msg2c8a394a;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Icon Shape'**
  String get msg2c3c5a35;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Every 3 days'**
  String get msg267fcd86;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Every 2 weeks'**
  String get msg9104c0c5;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Every {days} days'**
  String days(Object days);

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remote server cache cleared'**
  String get msg673ad9d4;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Auto Clean Cache'**
  String get msgd9f142c4;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clear cached files downloaded from network servers immediately'**
  String get msg5472ef41;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Browse remote server cache file directory'**
  String get msgac7687d9;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show thumbnail previews for images and videos on network servers'**
  String get msg225f6249;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Material You (Dynamic Wallpaper Color)'**
  String get materialyou;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Vibrant Orange'**
  String get msg05cff3ad;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Royal Purple'**
  String get msg5ed35657;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Amber Gold'**
  String get msge74a7283;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Cyber Pink'**
  String get msg3904ba87;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Sapphire Blue'**
  String get msgd58d230a;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Lime Green'**
  String get msg508b005e;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Sunset Peach'**
  String get msgefdde083;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Default Blue (Signature Blue)'**
  String get msg628e73a9;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Classic Solid'**
  String get msg8244d240;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Modern Rounded'**
  String get msgf08d9b15;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Star Special'**
  String get msge5fba3dd;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Document Fragment'**
  String get msgfe4254dc;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Minimal Outline'**
  String get msg84719fd5;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Broken Line Outline'**
  String get z3nf1134;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Category Grid / Vuesax Grid'**
  String get vuesax;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hamburger Menu / Classic Menu'**
  String get msg5dc988f4;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'M3 Expressive 1'**
  String get msgd06ba04f;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'M3 Expressive 2'**
  String get msg5090469e;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'M3 Expressive 3'**
  String get d;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Minimalist'**
  String get msg67836b24;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Glassmorphism'**
  String get msgf08c8dc4;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Cyberpunk'**
  String get msgdesign6;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Neumorphism'**
  String get msgdesign7;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Classic 2'**
  String get msgdesign8;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Classic 3'**
  String get msgdesign9;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'User Design 1'**
  String get msgdesign10;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'User Design 2'**
  String get msgdesign11;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Custom Icon'**
  String get msg7372dc9f;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Default Logo (Natural Zen)'**
  String get msg3004e40a;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Dot Matrix & Sans Serif'**
  String get msgc540e940;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Ofit Modern Sans Serif'**
  String get msg00ea5776;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Jienao Tech Monospace'**
  String get msg7bdbfaa5;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Mont Urban Sans Serif'**
  String get msgdcb4082d;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Custom Imported Font'**
  String get msg9d7001d9;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Signature Default'**
  String get msgc2f5e9e4;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Never (Disable Auto-Delete)'**
  String get msg6a7c758f;

  /// No description provided for @days1.
  ///
  /// In en, this message translates to:
  /// **'After {days} days'**
  String days1(Object days);

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose default page displayed when launching app'**
  String get msgfe76ae54;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show quick category page on startup'**
  String get msg8af2412a;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show file browse page on startup'**
  String get msg245c3258;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose single or two-finger swipe to switch pages'**
  String get msg4439669d;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Single finger swipe to switch category/browse page or open drawer'**
  String get msg46978666;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Two-Finger Swipe'**
  String get msgbc9bf336;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Two-finger swipe to switch category/browse page or open drawer'**
  String get msg563871d3;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose Theme Color'**
  String get msgca71ac0c;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose Folder Icon Style'**
  String get msg732630c1;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose Drawer Button Style'**
  String get msgf9224d98;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose Category Icon Shape'**
  String get msgc337ecfa;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'App Launcher Icon'**
  String get msgf18bc3d9;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose a custom logo for the app launcher icon. Note some launchers may take a few seconds to update.'**
  String get logo;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Default Logo'**
  String get msg64a6476a;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Classic 2'**
  String get app_icon_classic2;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Classic Gold'**
  String get app_icon_classic3;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Cyberpunk'**
  String get app_icon_cyberpunk;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Glassmorphism'**
  String get app_icon_glassmorphism;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'M3 Expressive'**
  String get app_icon_m3_expressive;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Minimal Flat'**
  String get app_icon_minimal_flat;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Neumorphism'**
  String get app_icon_neumorphism;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Classic 4'**
  String get app_icon_classic4;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'3D Gradient'**
  String get app_icon_3d_gradient;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Glossy Blue'**
  String get app_icon_glossy_blue;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Paper Gray'**
  String get app_icon_paper_gray;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Frosted Metal'**
  String get app_icon_metal_frost;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Blue Folder'**
  String get app_icon_blue_folder;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Deep Blue Gold'**
  String get app_icon_blue_gold;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Blue & White Folder'**
  String get app_icon_blue_folder_white;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Gradient Blue Folder'**
  String get app_icon_blue_folder_gradient;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Deep Blue & Gold Folder'**
  String get app_icon_deep_blue_gold;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Sunset Purple'**
  String get app_icon_sunset_zf;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'App icon switched to {title}'**
  String title(Object title);

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose Custom Icon'**
  String get msgad76161f;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Please select image file (PNG/JPG/WEBP)'**
  String get pngjpgwebp;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Custom icon applied'**
  String get msgb06c5c34;

  /// No description provided for @e12.
  ///
  /// In en, this message translates to:
  /// **'Failed to apply custom icon: {e}'**
  String e12(Object e);

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Raw Minimalist Geometric Style'**
  String get msg375c9eb8;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'High-tech Retro Dot Matrix Title + Clean Body'**
  String get msg817e321b;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Ultra-smooth, minimalist and premium geometric aesthetic'**
  String get msg3c2a24cc;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clean and futuristic developer monospace style'**
  String get msg978f8d11;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bold, modern and eye-catching typography'**
  String get msg93b657aa;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your loaded custom font file'**
  String get msg9db40ad6;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose a beautiful font to customize Z3nF113\'s overall visual theme'**
  String get z3nf1135;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Replace Custom Font File'**
  String get msg7372efa5;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Failed to load selected font file.'**
  String get msg3186839b;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Please select a valid OpenType (.otf) or TrueType (.ttf) font file.'**
  String get opentypeotftruetypettf;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove Custom Font'**
  String get msgcf42dedc;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Custom font removed.'**
  String get msg2b9abfaa;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'7 Days'**
  String get msgfdef8c23;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'15 Days'**
  String get msg25436ba3;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'30 Days (Recommended)'**
  String get msg85e7f60c;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Never (Manual Clean)'**
  String get msgd61e706f;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Auto-Delete Recycle Bin Duration'**
  String get msgf0ef894a;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Items in recycle bin will be permanently deleted after this duration.'**
  String get msg1200d6b7;

  /// ui\screens\network_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete Connection'**
  String get msg432fbb31;

  /// No description provided for @msgdeleteconn.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String msgdeleteconn(Object name);

  /// ui\screens\network_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add Connection'**
  String get msg3358aa10;

  /// ui\screens\network_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No remote connections yet'**
  String get msgc9c900d0;

  /// ui\screens\network_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add FTP, SFTP, WebDav or SMB connection'**
  String get ftpsftpwebdavsmb1;

  /// No description provided for @e13.
  ///
  /// In en, this message translates to:
  /// **'Connection failed: {e}'**
  String e13(Object e);

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Resolving host address...'**
  String get msgb5bc0bf1;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Checking port status...'**
  String get msgc3d4e5f6;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Verifying credentials...'**
  String get msg3005ba4d;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Mounting storage volume...'**
  String get msgab36a8c6;

  /// No description provided for @name1.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" added successfully!'**
  String name1(Object name);

  /// No description provided for @connectedtype.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" connected successfully!'**
  String connectedtype(Object name);

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'System app disabled'**
  String get msgdf434415;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your device does not have the default system file/document app (DocumentsUI) enabled,'**
  String get documentsui;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'or enable it to use the SAF directory feature.'**
  String get saf_enable_docs;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This is required for Android to select and mount directories.\n\n'**
  String get androidnn;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Please check if the \'Files\' or \'Documents\' system app is disabled in device settings,'**
  String get msgb2af4e30;

  /// No description provided for @safe.
  ///
  /// In en, this message translates to:
  /// **'Failed to request SAF folder: {e}'**
  String safe(Object e);

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Please enter connection name'**
  String get msg65c7ecb6;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Please enter server address/hostname'**
  String get msg69e3963c;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remote Connection'**
  String get msgce1ec2ce;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Standard File Transfer Protocol'**
  String get msg25557d1f;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'SSH Secure File Transfer Server'**
  String get ssh;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'HTTP Web Distributed Authoring'**
  String get http;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Android Storage Access Framework (SD Card / External Storage)'**
  String get androidsd;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose Network Service'**
  String get msg8486035b;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Mount remote server or NAS share as dynamic drive in Z3nF113 storage list.'**
  String get nasz3nf113;

  /// No description provided for @selectedtype.
  ///
  /// In en, this message translates to:
  /// **'{_selectedType} Settings'**
  String selectedtype(Object _selectedType);

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enter connection details to link this network storage volume.'**
  String get msg5c808d9a;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Example: Office NAS, Home Share'**
  String get nas;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Example: 192.168.1.100 or 192.168.1.100/dav'**
  String get dav;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Example: 192.168.1.100 or nas.local'**
  String get naslocal;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Example: /dav or /'**
  String get dav1;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Example: anonymous or admin'**
  String get anonymousadmin;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Password (Optional)'**
  String get msgeec70cd2;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Creating mount point...'**
  String get msgf1fa9d44;

  /// No description provided for @selectedtype1.
  ///
  /// In en, this message translates to:
  /// **'Please wait, we are establishing a reliable connection to the {_selectedType} server.'**
  String selectedtype1(Object _selectedType);

  /// No description provided for @e14.
  ///
  /// In en, this message translates to:
  /// **'Error restoring item: {e}'**
  String e14(Object e);

  /// No description provided for @e15.
  ///
  /// In en, this message translates to:
  /// **'Error deleting item: {e}'**
  String e15(Object e);

  /// ui\screens\recycle_bin_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete all items in recycle bin? This action is irreversible.'**
  String get msg62187f1b;

  /// ui\screens\recycle_bin_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Empty Recycle Bin'**
  String get msg8cd6bc18;

  /// ui\screens\recycle_bin_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Recycle bin emptied successfully'**
  String get msga4dfc0c6;

  /// ui\screens\recycle_bin_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Searching deleted files...'**
  String get msg07d80ac5;

  /// ui\screens\recycle_bin_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Permanently Delete'**
  String get msg96d2b75f;

  /// ui\screens\recycle_bin_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Recycle bin is empty'**
  String get msg0d824a24;

  /// ui\screens\recycle_bin_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Original Location'**
  String get msg4c478216;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Downloading text...'**
  String get msgc44a57b6;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Buffering media...'**
  String get msgd6d8292d;

  /// No description provided for @e16.
  ///
  /// In en, this message translates to:
  /// **'Download failed: {e}'**
  String e16(Object e);

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Buffer timeout, please check network connection'**
  String get msg66d723c5;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Cannot paste to same location'**
  String get msg53082c55;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Copying...'**
  String get msg108feeed;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Items pasted successfully'**
  String get msg2d4b44ec;

  /// No description provided for @filenamee.
  ///
  /// In en, this message translates to:
  /// **'Upload \"{fileName}\" failed: {e}'**
  String filenamee(Object e, Object fileName);

  /// No description provided for @newname.
  ///
  /// In en, this message translates to:
  /// **'Renamed to \"{newName}\"'**
  String newname(Object newName);

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete Item'**
  String get msg4b342999;

  /// No description provided for @e17.
  ///
  /// In en, this message translates to:
  /// **'Delete failed: {e}'**
  String e17(Object e);

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'New Remote Folder'**
  String get msg79d7fef7;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Folder Name'**
  String get msga98473f2;

  /// No description provided for @e18.
  ///
  /// In en, this message translates to:
  /// **'Failed to create folder: {e}'**
  String e18(Object e);

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remote Directory'**
  String get msg5ca05a9b;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Copy to Local Device'**
  String get msga636c09d;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Download file to local clipboard'**
  String get msga4c461a4;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Download and delete from server'**
  String get msg425502fa;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Root Directory'**
  String get msgc2b9f4b9;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Upload local clipboard to server'**
  String get msg2f7cd487;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Paste Remote Clipboard'**
  String get msg905c34fa;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Connection disconnected'**
  String get msg8439c155;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Retry Connection'**
  String get msgda43df27;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Empty Directory'**
  String get msga21f6ab1;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Upload clipboard content here'**
  String get msge1c538b8;

  /// No description provided for @e19.
  ///
  /// In en, this message translates to:
  /// **'Download failed: {e}'**
  String e19(Object e);

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete Confirmation'**
  String get msg50eaf94d;

  /// ui\screens\remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Deleting...'**
  String get msgcb0da17b;

  /// ui\screens\storage_analyzer\app_manager_screen.dart
  ///
  /// In en, this message translates to:
  /// **'App Management'**
  String get msg4805c385;

  /// ui\screens\storage_analyzer\app_manager_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Refresh List'**
  String get msg93bc1f09;

  /// ui\screens\storage_analyzer\app_manager_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Installed User Apps'**
  String get msg32e490fe;

  /// ui\screens\storage_analyzer\app_manager_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Backed-up APKs'**
  String get apk2;

  /// ui\screens\storage_analyzer\app_manager_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Search package name or app name...'**
  String get msg8936ded6;

  /// ui\screens\storage_analyzer\app_manager_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Sort by Size'**
  String get msgd8b3fc58;

  /// ui\screens\storage_analyzer\app_manager_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Sort Alphabetically'**
  String get msgbe1399f0;

  /// ui\screens\storage_analyzer\app_manager_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Sort by Backup Date'**
  String get msg9ad67f11;

  /// ui\screens\storage_analyzer\app_manager_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Precise Storage Calculation'**
  String get msgb0681bd4;

  /// ui\screens\storage_analyzer\app_manager_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Grant Usage Access Permission'**
  String get msg34cd846c;

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Storage Analysis'**
  String get msga22ddaae;

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Rescan Storage'**
  String get msgaae779d4;

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Scanning device storage'**
  String get msg7ae97495;

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Total Storage'**
  String get msga5e5bf71;

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Category Breakdown'**
  String get msg652be256;

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Initializing...'**
  String get msgb1a2c3d4;

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reading system memory...'**
  String get msgc2d3e4f5;

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Calculating app storage...'**
  String get msgd3e4f5a6;

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Analyzing files, categorizing assets, and reading installed apps space...'**
  String get msge4f5a6b7;

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{size} free'**
  String msgf5a6b7c8(Object size);

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{size} used ({percent}%)'**
  String msga6b7c8d9(Object size, Object percent);

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{percent}% of total storage'**
  String msgb7c8d9e0(Object percent);

  /// ui\screens\storage_analyzer\storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'System / Other'**
  String get msgc8d9e0f1;

  /// Drag drop action dialog snackbar
  ///
  /// In en, this message translates to:
  /// **'Archive \"{name}\" created successfully'**
  String ui_drag_archive_created(Object name);

  /// Drag drop action dialog snackbar
  ///
  /// In en, this message translates to:
  /// **'Failed to create archive: {error}'**
  String ui_drag_archive_failed(Object error);

  /// Settings backup service snackbar
  ///
  /// In en, this message translates to:
  /// **'Settings backed up to Z3nF113/Backups/Settings/'**
  String get ui_backup_success;

  /// Settings backup service snackbar
  ///
  /// In en, this message translates to:
  /// **'Backup failed: {error}'**
  String ui_backup_failed(Object error);

  /// Settings restore snackbar
  ///
  /// In en, this message translates to:
  /// **'Please select a valid .json settings backup file'**
  String get ui_restore_invalid_file;

  /// Settings restore snackbar
  ///
  /// In en, this message translates to:
  /// **'Settings restored successfully!'**
  String get ui_restore_success;

  /// Settings restore snackbar
  ///
  /// In en, this message translates to:
  /// **'Restore failed: {error}'**
  String ui_restore_failed(Object error);

  /// ui\screens\storage_analyzer\widgets\app_batch_action_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Uninstall App'**
  String get msgeb3d7d70;

  /// ui\screens\storage_analyzer\widgets\app_batch_action_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Backing up selected app...'**
  String get msg6eb319a1;

  /// ui\screens\storage_analyzer\widgets\app_list_tab.dart
  ///
  /// In en, this message translates to:
  /// **'No apps found'**
  String get msg7fbfdce6;

  /// ui\screens\storage_analyzer\widgets\app_options_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Launch App'**
  String get msg753cdb55;

  /// ui\screens\storage_analyzer\widgets\app_options_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Extract APK'**
  String get apk3;

  /// ui\screens\storage_analyzer\widgets\app_options_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Extracting APK…'**
  String get apk4;

  /// ui\screens\storage_analyzer\widgets\app_options_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'APK extraction failed'**
  String get apk5;

  /// No description provided for @copy_package_name.
  ///
  /// In en, this message translates to:
  /// **'Copy package name'**
  String get copy_package_name;

  /// ui\screens\storage_analyzer\widgets\app_options_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Share APK File'**
  String get apk6;

  /// ui\screens\storage_analyzer\widgets\backup_list_tab.dart
  ///
  /// In en, this message translates to:
  /// **'Share Backup File'**
  String get msga0b18169;

  /// ui\screens\storage_analyzer\widgets\backup_list_tab.dart
  ///
  /// In en, this message translates to:
  /// **'Delete Backup File'**
  String get msgb443cd06;

  /// ui/screens/text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The file is too large or contains binary data and cannot be opened in the text editor. Please open it another way.'**
  String get ui_text_editor_unopenable;

  /// No description provided for @e20.
  ///
  /// In en, this message translates to:
  /// **'Error loading file: {e}'**
  String e20(Object e);

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'File saved successfully'**
  String get msg24c6ab0f;

  /// No description provided for @count3.
  ///
  /// In en, this message translates to:
  /// **'Replaced {count} occurrences'**
  String count3(Object count);

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Plain Text'**
  String get msgffb01e5b;

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose Syntax'**
  String get msg7902d9c0;

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Find / Replace'**
  String get msgc856a077;

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Save File'**
  String get msg7f2c95cd;

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unlock Zoom'**
  String get msg084e9388;

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Word Wrap: On'**
  String get msgf387265a;

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Word Wrap: Off'**
  String get msg1045ba75;

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Edit Lock: On'**
  String get msg96f0ad7d;

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Edit Lock: Off'**
  String get msg349ab61d;

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hide Line Numbers'**
  String get msg0cee3cd1;

  /// No description provided for @selectedlanguage.
  ///
  /// In en, this message translates to:
  /// **'Syntax ({_selectedLanguage})'**
  String selectedlanguage(Object _selectedLanguage);

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Replace with...'**
  String get msg0dac421f;

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Replace All'**
  String get msg52709ae1;

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Tab'**
  String get msg4ecba8f6;

  /// No description provided for @e21.
  ///
  /// In en, this message translates to:
  /// **'Error loading vault: {e}'**
  String e21(Object e);

  /// ui\screens\vault_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hidden Files'**
  String get msg4828116a;

  /// ui\screens\vault_lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enter password to unlock'**
  String get msg3bf31dfe;

  /// ui\screens\vault_lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enter PIN to unlock wallet'**
  String get pin;

  /// ui\screens\vault_lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Set your 4-digit wallet PIN'**
  String get pin1;

  /// ui\screens\vault_lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Confirm your 4-digit PIN'**
  String get pin2;

  /// ui\screens\vault_lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Private Vault'**
  String get msgbb590f19;

  /// ui\screens\vault_lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get msgaa43fa46;

  /// ui\screens\video_player\video_controls_overlay.dart
  ///
  /// In en, this message translates to:
  /// **'Playback Speed'**
  String get msgc16eed0e;

  /// ui\screens\video_player\video_controls_overlay.dart
  ///
  /// In en, this message translates to:
  /// **'Lock Controls'**
  String get msg8f106217;

  /// ui\screens\video_player\video_controls_overlay.dart
  ///
  /// In en, this message translates to:
  /// **'Repeat Mode'**
  String get msg1f41f25d;

  /// ui\screens\video_player\video_controls_overlay.dart
  ///
  /// In en, this message translates to:
  /// **'Media path copied to clipboard.'**
  String get msg4d2abc8c;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Local HTTP share server stopped.'**
  String get http1;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Establishing secure proxy relay...'**
  String get msg2904d894;

  /// ui\widgets\restricted_folder_banner.dart
  ///
  /// In en, this message translates to:
  /// **'Go Back to Parent'**
  String get msga1b2c3d4;

  /// ui\widgets\restricted_folder_banner.dart
  ///
  /// In en, this message translates to:
  /// **'How to Setup Shizuku?'**
  String get msga1b2c3d5;

  /// ui\main.dart
  ///
  /// In en, this message translates to:
  /// **'Storage Permission Required'**
  String get msga1b2c3d6;

  /// ui\main.dart
  ///
  /// In en, this message translates to:
  /// **'Grant Permission'**
  String get msga1b2c3d7;

  /// Title for media-only permission warning
  ///
  /// In en, this message translates to:
  /// **'Media-Only Permission'**
  String get msg_media_only_permission_title;

  /// Description for media-only permission warning
  ///
  /// In en, this message translates to:
  /// **'Only media file access has been granted. The file manager cannot properly use rename, cut, delete, and other features. Please grant \"All files access\" for full functionality.'**
  String get msg_media_only_permission_desc;

  /// Button text to grant full storage permission
  ///
  /// In en, this message translates to:
  /// **'Grant Full Storage Access'**
  String get msg_grant_full_storage_permission;

  /// ui\main.dart
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get ui_open_settings;

  /// ui\main.dart
  ///
  /// In en, this message translates to:
  /// **'Storage permission has been permanently denied. Please go to system settings to manually grant file management permission.'**
  String get ui_open_settings_desc;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Internet cloud tunnel online! Temporary link activated.'**
  String get msg2c146598;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard!'**
  String get msg4a5d26f4;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Scan with another device to open {type} immediately.'**
  String type(Object type);

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Web Share Center'**
  String get msgc8390d74;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Internet Share Link'**
  String get msg5345cdce;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'HTTP Local Share Server'**
  String get http2;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Allow other devices on the same Wi-Fi to access, view and stream your files via web browser.'**
  String get wifi;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Server online and streaming'**
  String get msg73c512df;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Copy URL'**
  String get url1;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'QR Code'**
  String get msg22b03c02;

  /// No description provided for @sharedir.
  ///
  /// In en, this message translates to:
  /// **'Share Directory: {shareDir}'**
  String sharedir(Object shareDir);

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Server idle'**
  String get msge6a29aa4;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Please ensure other devices are on the same Wi-Fi network, then start the server.'**
  String get wifi1;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Start Web Server'**
  String get msg974465c1;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Generate a secure temporary public tunnel link. Share this link with anyone anywhere on the internet to let them download files at high speed, regardless of file size.'**
  String get msg27d5bd3c;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Temporary share link (valid for 24 hours):'**
  String get msg66a09a42;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Copy Link'**
  String get msg879058ce;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Connected Browser Clients'**
  String get msg7ed199f8;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Waiting for incoming internet downloads...'**
  String get msgb77e4adf;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Internet sharing not activated'**
  String get msga61778bc;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Deactivate Cloud Sharing'**
  String get msga3c80551;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Activate Internet Share Link'**
  String get msg6466e61e;

  /// web_sharing_screen.dart internet tunnel activation failure toast
  ///
  /// In en, this message translates to:
  /// **'Failed to activate Internet share link: {error}'**
  String web_share_internet_failed(String error);

  /// file_manager_provider.dart remote (SMB/WebDAV) directory load failure toast
  ///
  /// In en, this message translates to:
  /// **'Failed to load remote directory: {error}'**
  String ui_remote_load_failed(String error);

  /// ui\widgets\background_operation_progress_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get msg67bd9375;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Renaming files...'**
  String get msg3fa72416;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Please wait, updating folder contents'**
  String get msg7dbbef0e;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Original Name (%)'**
  String get msg1a2d9a44;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Sequential Number (#)'**
  String get msgcb029197;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Three-digit Sequential Number (###)'**
  String get msgb6d8a14f;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Filename without extension ({n})'**
  String n(Object n);

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Extension with dot ({de})'**
  String de(Object de);

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Extension without dot ({e})'**
  String e22(Object e);

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Full filename with extension ({N})'**
  String n1(Object N);

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Name Pattern'**
  String get msg0e9dc63a;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Extension'**
  String get msg4a63edba;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Start Number'**
  String get msga420ad79;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Find Text'**
  String get msg9857973d;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Replace With'**
  String get msg1605701e;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Replace Content'**
  String get msgd35f80c8;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Rename Preview'**
  String get msg32c61dab;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Back to Edit'**
  String get msg92642e0e;

  /// ui\widgets\conflict_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'File Already Exists'**
  String get msgde88d67a;

  /// ui\widgets\conflict_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Apply to All Remaining Conflicts'**
  String get msge59e35b5;

  /// ui\widgets\conflict_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Keep Both'**
  String get msg27dfaae5;

  /// ui\widgets\conflict_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Rename File'**
  String get msg6cfbf05d;

  /// ui\widgets\create_archive_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Create Archive'**
  String get msg25f747ce;

  /// ui\widgets\create_archive_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Compression Format'**
  String get msged5f808e;

  /// ui\widgets\create_archive_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Split Size (MB, optional)'**
  String get mb;

  /// ui\widgets\create_archive_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Leave empty to create single archive'**
  String get msgac52af6a;

  /// ui\widgets\create_archive_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Create separate archive for each file'**
  String get msgdf2ef7f5;

  /// ui\widgets\directory_tab_bar.dart
  ///
  /// In en, this message translates to:
  /// **'New Tab'**
  String get msgb52d4a73;

  /// ui\widgets\directory_tab_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Duplicate Tab'**
  String get msg4e9c344a;

  /// ui\widgets\directory_tab_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Close Other Tabs'**
  String get msg7716532d;

  /// ui\widgets\directory_tab_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Double-tap to Close Tab'**
  String get msgd78603eb;

  /// No description provided for @selectedcount.
  ///
  /// In en, this message translates to:
  /// **'{selectedCount} items'**
  String selectedcount(Object selectedCount);

  /// No description provided for @e23.
  ///
  /// In en, this message translates to:
  /// **'Failed to create archive: {e}'**
  String e23(Object e);

  /// ui\widgets\extract_archive_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Extract Archive'**
  String get msgc4d7eece;

  /// ui\widgets\extract_archive_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Extract to Folder'**
  String get msgf15821d0;

  /// Extract archive dialog title
  ///
  /// In en, this message translates to:
  /// **'Extract to…'**
  String get msg_extract_to;

  /// Extract to current directory checkbox
  ///
  /// In en, this message translates to:
  /// **'Current Directory'**
  String get ui_current_directory;

  /// Extract to custom directory checkbox
  ///
  /// In en, this message translates to:
  /// **'Custom Directory'**
  String get ui_custom_directory;

  /// ui\widgets\extract_archive_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Password (if encrypted)'**
  String get msgff69affd;

  /// ui\widgets\file_filter_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'All Files'**
  String get msg67eda5e6;

  /// ui\widgets\file_filter_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Show all files and folders in this directory'**
  String get msg8b2fcb31;

  /// ui\widgets\file_filter_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'PDF, Word docs, spreadsheets, text and e-books'**
  String get pdfword;

  /// ui\widgets\file_filter_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'JPEG, PNG, WebP and raw photo formats'**
  String get jpegpngwebp;

  /// ui\widgets\file_filter_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'MP3, WAV, AAC and high-fidelity audio'**
  String get mp3wavaac;

  /// ui\widgets\file_filter_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'MP4, MKV, WebM and high-resolution video clips'**
  String get mp4mkvwebm;

  /// ui\widgets\file_filter_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'ZIP, 7Z, RAR and other compressed files'**
  String get zip7zrar;

  /// ui\widgets\file_filter_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Choose a category to show only matching files'**
  String get msg6d3e48cc;

  /// No description provided for @e24.
  ///
  /// In en, this message translates to:
  /// **'Remote thumbnail load failed: {e}'**
  String e24(Object e);

  /// ui\widgets\file_item.dart
  ///
  /// In en, this message translates to:
  /// **'1 item'**
  String get msg32a1bd25;

  /// No description provided for @count4.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String count4(Object count);

  /// ui\widgets\file_operation_progress_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Moving files...'**
  String get msg9d69d7a0;

  /// ui\widgets\file_operation_progress_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Transferring files'**
  String get ui_transferring_files;

  /// ui\widgets\file_operation_progress_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'remaining'**
  String get ui_time_remaining;

  /// ui\widgets\open_with_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Z3nF113 Custom Native Experience'**
  String get z3nf1136;

  /// ui\widgets\open_with_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Built-in Z3nF113 Viewer'**
  String get built_in_z3nf113_viewer;

  /// ui\widgets\open_with_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'System External App'**
  String get msg42be43e6;

  /// ui\widgets\open_with_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Open with third-party app on device'**
  String get msgd1fca831;

  /// ui\widgets\open_with_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Just Once'**
  String get msgdb75b769;

  /// ui\widgets\premium_storage_overview.dart
  ///
  /// In en, this message translates to:
  /// **'Browse Device Files'**
  String get msg959429a5;

  /// ui\widgets\quick_categories_grid.dart
  ///
  /// In en, this message translates to:
  /// **'Add New Connection'**
  String get msgc31116e3;

  /// ui\widgets\quick_categories_grid.dart
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get msgf1d4ff50;

  /// ui\widgets\quick_categories_grid.dart
  ///
  /// In en, this message translates to:
  /// **'No pinned shortcuts. Tap customize to add.'**
  String get msg490ac572;

  /// ui\widgets\quick_categories_grid.dart
  ///
  /// In en, this message translates to:
  /// **'Drag handle (=) to rearrange home page icons.'**
  String get msg445a43cb;

  /// ui\widgets\quick_categories_grid.dart
  ///
  /// In en, this message translates to:
  /// **'Add Folder/File Shortcut'**
  String get msg944d5ecd;

  /// ui\widgets\quick_categories_grid.dart
  ///
  /// In en, this message translates to:
  /// **'Custom Path'**
  String get msg4f356348;

  /// ui\widgets\quick_categories_grid.dart
  ///
  /// In en, this message translates to:
  /// **'Delete Shortcut'**
  String get msg94733bec;

  /// ui\widgets\quick_categories_grid.dart
  ///
  /// In en, this message translates to:
  /// **'Restore Location'**
  String get msg5c29ad2f;

  /// ui\widgets\quick_categories_grid.dart
  ///
  /// In en, this message translates to:
  /// **'Custom scan location:'**
  String get msg21de5dd7;

  /// ui\widgets\quick_categories_grid.dart
  ///
  /// In en, this message translates to:
  /// **'No custom paths added.'**
  String get msg4bb81f99;

  /// ui\widgets\recent_files_section.dart
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get msgf544c399;

  /// ui\widgets\recent_files_section.dart
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get msgc0615eb3;

  /// ui\widgets\recent_files_section.dart
  ///
  /// In en, this message translates to:
  /// **'Recent Files'**
  String get msg54355dd8;

  /// ui\widgets\restricted_folder_banner.dart
  ///
  /// In en, this message translates to:
  /// **'Restricted System Folders'**
  String get msgd5eac3a3;

  /// ui\widgets\restricted_folder_banner.dart
  ///
  /// In en, this message translates to:
  /// **'Android 11+ restricts standard access to Android/data and Android/obb folders to protect app data. To view and modify these files, Z3nF113 needs advanced permissions.'**
  String get android11androiddataandroidobbz3nf113;

  /// ui\widgets\restricted_folder_banner.dart
  ///
  /// In en, this message translates to:
  /// **'Use Root Access (Superuser)'**
  String get root;

  /// ui\widgets\restricted_folder_banner.dart
  ///
  /// In en, this message translates to:
  /// **'Grant Shizuku Access (No Root Required)'**
  String get shizukuroot;

  /// No description provided for @selectedcount1.
  ///
  /// In en, this message translates to:
  /// **'{selectedCount} items selected'**
  String selectedcount1(Object selectedCount);

  /// No description provided for @selectedcount2.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {selectedCount} items? This action cannot be undone.'**
  String selectedcount2(Object selectedCount);

  /// ui\widgets\selection_action_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Unpinned selected items'**
  String get msga9b87614;

  /// ui\widgets\selection_action_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get msg84e4fac9;

  /// ui\widgets\selection_action_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Calculating size...'**
  String get msg3be9abab;

  /// ui\widgets\selection_action_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Selected path:'**
  String get msg7704aa2c;

  /// No description provided for @label1.
  ///
  /// In en, this message translates to:
  /// **'Copied {label} to clipboard'**
  String label1(Object label);

  /// No description provided for @selectedcount3.
  ///
  /// In en, this message translates to:
  /// **'{selectedCount} items selected'**
  String selectedcount3(Object selectedCount);

  /// ui\widgets\selection_context_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Files (long press to choose open with)'**
  String get msg8b73264b;

  /// ui\widgets\selection_context_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Copy Selected'**
  String get msgc5c0646c;

  /// ui\widgets\selection_context_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Cut Selected'**
  String get msg8e6d4604;

  /// ui\widgets\selection_context_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Properties & Info'**
  String get msg1058354c;

  /// No description provided for @usedstoragestr.
  ///
  /// In en, this message translates to:
  /// **'Used {usedStorageStr}'**
  String usedstoragestr(Object usedStorageStr);

  /// No description provided for @freestoragestr.
  ///
  /// In en, this message translates to:
  /// **'{freeStorageStr} available'**
  String freestoragestr(Object freeStorageStr);

  /// ui\widgets\tab_options_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Unpin Tab'**
  String get msgc823e21b;

  /// ui\widgets\z3nf113_address_bar.dart
  ///
  /// In en, this message translates to:
  /// **'No matching directories or files found'**
  String get msg7d6c1284;

  /// No description provided for @path.
  ///
  /// In en, this message translates to:
  /// **'Path does not exist: {path}'**
  String path(Object path);

  /// ui\widgets\z3nf113_address_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Enter absolute path...'**
  String get msg6cbbf7d9;

  /// ui\widgets\z3nf113_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get msgf13fc21c;

  /// ui\widgets\z3nf113_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Add Remote Connection'**
  String get msg41e625d1;

  /// ui\widgets\z3nf113_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get msg8755e992;

  /// ui\widgets\z3nf113_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'More Settings'**
  String get msg1cf6fcd3;

  /// ui\widgets\z3nf113_drawer.dart
  ///
  /// In en, this message translates to:
  /// **'Premium Media Suite'**
  String get msgeef7e30c;

  /// No description provided for @msg2ad64aa7.
  ///
  /// In en, this message translates to:
  /// **'Cannot open link: {urlString}'**
  String msg2ad64aa7(Object urlString);

  /// No description provided for @msg30d17f96.
  ///
  /// In en, this message translates to:
  /// **'Key Highlights'**
  String get msg30d17f96;

  /// No description provided for @msgaba638c4.
  ///
  /// In en, this message translates to:
  /// **'Vault Security'**
  String get msgaba638c4;

  /// No description provided for @msgd309e9ea.
  ///
  /// In en, this message translates to:
  /// **'Server Center'**
  String get msgd309e9ea;

  /// No description provided for @msg4a5f936c.
  ///
  /// In en, this message translates to:
  /// **'Contact & Share'**
  String get msg4a5f936c;

  /// No description provided for @msg4d48a010.
  ///
  /// In en, this message translates to:
  /// **'Z3nF113 - Beautiful File Manager'**
  String get msg4d48a010;

  /// No description provided for @msg1f4c0192.
  ///
  /// In en, this message translates to:
  /// **'Buy the author a coffee'**
  String get msg1f4c0192;

  /// No description provided for @msg2eceaa85.
  ///
  /// In en, this message translates to:
  /// **'Tip the Author'**
  String get msg2eceaa85;

  /// No description provided for @msg305734ce.
  ///
  /// In en, this message translates to:
  /// **'Changelog'**
  String get msg305734ce;

  /// No description provided for @msg1c80891a.
  ///
  /// In en, this message translates to:
  /// **'Added remote file thumbnail preview in browse page'**
  String get msg1c80891a;

  /// No description provided for @msg212f8f9e.
  ///
  /// In en, this message translates to:
  /// **'Fixed remote file cannot open/play issue'**
  String get msg212f8f9e;

  /// No description provided for @msgd0cf310e.
  ///
  /// In en, this message translates to:
  /// **'Optimized unified remote file cache directory management'**
  String get msgd0cf310e;

  /// No description provided for @msg072f2022.
  ///
  /// In en, this message translates to:
  /// **'Single-finger swipe changed to two-finger swipe (to avoid accidental back gesture)'**
  String get msg072f2022;

  /// No description provided for @msg66517dc4.
  ///
  /// In en, this message translates to:
  /// **'Font option titles fully localized'**
  String get msg66517dc4;

  /// No description provided for @msgacad92c8.
  ///
  /// In en, this message translates to:
  /// **'Removed \'Prevent left back gesture from opening drawer\' feature'**
  String get msgacad92c8;

  /// No description provided for @msg09d0e1b6.
  ///
  /// In en, this message translates to:
  /// **'Fixed: alternate icon switch not working'**
  String get msg09d0e1b6;

  /// No description provided for @msg2d1872c8.
  ///
  /// In en, this message translates to:
  /// **'Text editor menu fully localized'**
  String get msg2d1872c8;

  /// No description provided for @msg2e35eef7.
  ///
  /// In en, this message translates to:
  /// **'Dual-panel File Browser'**
  String get msg2e35eef7;

  /// No description provided for @msge96aa2cd.
  ///
  /// In en, this message translates to:
  /// **'Built-in Media Player'**
  String get msge96aa2cd;

  /// No description provided for @msg49a6c41e.
  ///
  /// In en, this message translates to:
  /// **'App Icon Switch (multiple styles available)'**
  String get msg49a6c41e;

  /// No description provided for @msg4d82be7c.
  ///
  /// In en, this message translates to:
  /// **'Next Version Update Plan'**
  String get msg4d82be7c;

  /// No description provided for @msg2c8957dd.
  ///
  /// In en, this message translates to:
  /// **'Known Issues'**
  String get msg2c8957dd;

  /// No description provided for @msg11cb01fc.
  ///
  /// In en, this message translates to:
  /// **'Remote server video playback while caching'**
  String get msg11cb01fc;

  /// No description provided for @msg60a4d643.
  ///
  /// In en, this message translates to:
  /// **'Custom icon won\'t change desktop icon after upload (will be improved next version)'**
  String get msg60a4d643;

  /// No description provided for @msg9e68ea42.
  ///
  /// In en, this message translates to:
  /// **'Save failed, please try again'**
  String get msg9e68ea42;

  /// No description provided for @cat_images.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get cat_images;

  /// No description provided for @cat_videos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get cat_videos;

  /// No description provided for @cat_audios.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get cat_audios;

  /// No description provided for @cat_documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get cat_documents;

  /// No description provided for @cat_downloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get cat_downloads;

  /// No description provided for @cat_screenshots.
  ///
  /// In en, this message translates to:
  /// **'Screenshots'**
  String get cat_screenshots;

  /// No description provided for @cat_recent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get cat_recent;

  /// No description provided for @cat_network.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get cat_network;

  /// No description provided for @cat_apps.
  ///
  /// In en, this message translates to:
  /// **'Apps'**
  String get cat_apps;

  /// No description provided for @cat_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get cat_settings;

  /// No description provided for @cat_storage.
  ///
  /// In en, this message translates to:
  /// **'Space'**
  String get cat_storage;

  /// No description provided for @cat_service.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get cat_service;

  /// No description provided for @cat_manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get cat_manage;

  /// No description provided for @cat_config.
  ///
  /// In en, this message translates to:
  /// **'Config'**
  String get cat_config;

  /// No description provided for @cat_analyze.
  ///
  /// In en, this message translates to:
  /// **'Analyze'**
  String get cat_analyze;

  /// ui/screens/storage_analyzer/storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clean'**
  String get cat_clean;

  /// ui/screens/storage_analyzer/storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Junk Cleaner'**
  String get junk_clean_title;

  /// ui/screens/storage_analyzer/storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Scanning junk files…'**
  String get junk_clean_scanning;

  /// ui/screens/storage_analyzer/storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{size} can be freed'**
  String junk_clean_scannable(Object size);

  /// ui/screens/storage_analyzer/storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clean'**
  String get junk_clean_button;

  /// ui/screens/storage_analyzer/storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clean junk files'**
  String get junk_clean_confirm_title;

  /// ui/screens/storage_analyzer/storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'App cache and temporary files will be cleaned, freeing about {size}. Backups, crash reports and received files are kept.'**
  String junk_clean_confirm_body(Object size);

  /// ui/screens/storage_analyzer/storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'App cache (thumbnails, remote cache)'**
  String get junk_clean_cache_item;

  /// ui/screens/storage_analyzer/storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Temporary files (download leftovers)'**
  String get junk_clean_temp_item;

  /// ui/screens/storage_analyzer/storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Freed {size}'**
  String junk_clean_done(Object size);

  /// ui/screens/storage_analyzer/storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No junk files to clean'**
  String get junk_clean_none;

  /// ui/screens/storage_analyzer/storage_analyzer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clean failed, please try again later'**
  String get junk_clean_failed;

  /// Vault shortcut category label
  ///
  /// In en, this message translates to:
  /// **'Vault'**
  String get cat_vault;

  /// Vault shortcut category description
  ///
  /// In en, this message translates to:
  /// **'Secure Storage'**
  String get cat_vault_desc;

  /// No description provided for @cat_quick_categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get cat_quick_categories;

  /// No description provided for @ui_nav.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get ui_nav;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Rename failed: {e}'**
  String e25(Object e);

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Failed to open: {e}'**
  String e26(Object e);

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Rename failed'**
  String get rename_failed;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete failed'**
  String get delete_failed;

  /// ui\screens\html_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get reload_page;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Display settings'**
  String get display_settings;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Empty table'**
  String get empty_table;

  /// ui\screens\text_editor_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Find...'**
  String get find_hint;

  /// ui\screens\video_player\video_player_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get volume;

  /// ui\screens\video_player\video_controls_overlay.dart
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get mute;

  /// ui\screens\video_player\video_controls_overlay.dart
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get unmute;

  /// ui\screens\video_player\video_controls_overlay.dart
  ///
  /// In en, this message translates to:
  /// **'Fullscreen'**
  String get fullscreen;

  /// ui\screens\video_player\video_controls_overlay.dart
  ///
  /// In en, this message translates to:
  /// **'Exit fullscreen'**
  String get exit_fullscreen;

  /// ui\widgets\tab_options_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Pin tab'**
  String get pin_tab;

  /// ui\screens\archive_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Paste here ({count})'**
  String paste_here_count(Object count);

  /// ui\screens\archive_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Copied {count} items to clipboard ✓'**
  String items_copied_to_clipboard(Object count);

  /// ui\screens\archive_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Failed to preview image: {e}'**
  String preview_image_failed(Object e);

  /// ui\screens\archive_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Failed to delete items'**
  String get delete_items_failed;

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'Cannot access the selected restricted-directory files. Please make sure Android/data access is authorized.'**
  String get restricted_dir_unauthorized;

  /// providers\file_manager_provider.dart
  ///
  /// In en, this message translates to:
  /// **'TAR.ZSTD and TAR.LZ4 are highly memory-intensive and optimized for files under 600MB. Please use ZIP or TAR for larger files.'**
  String get tar_zstd_size_warning;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get port_label;

  /// ui\screens\web_sharing_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Range: 1024 - 65535'**
  String get port_range_hint;

  /// ui\screens\image_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get image_fallback_title;

  /// ui\screens\video_player\video_player_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video_fallback_title;

  /// ui\screens\video_player\video_player_screen.dart
  ///
  /// In en, this message translates to:
  /// **'External'**
  String get external_subtitle_track;

  /// android\DesktopLyricService.kt
  ///
  /// In en, this message translates to:
  /// **'Failed to show overlay: {e}'**
  String desktop_lyric_overlay_failed(Object e);

  /// Install package status badge shown under the file icon
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get install_status_installed;

  /// Install package status badge shown under the file icon
  ///
  /// In en, this message translates to:
  /// **'Not installed'**
  String get install_status_not_installed;

  /// No description provided for @ui_backup_passphrase_title.
  ///
  /// In en, this message translates to:
  /// **'Backup passphrase'**
  String get ui_backup_passphrase_title;

  /// No description provided for @ui_backup_passphrase_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter a passphrase to encrypt sensitive data in the backup (remote connection passwords, vault passwords, etc.). Leave empty to exclude sensitive data; you will need to reconfigure it after restore.'**
  String get ui_backup_passphrase_hint;

  /// No description provided for @ui_backup_encrypt_option.
  ///
  /// In en, this message translates to:
  /// **'Encrypt this backup (set a passphrase)'**
  String get ui_backup_encrypt_option;

  /// No description provided for @ui_backup_passphrase_empty.
  ///
  /// In en, this message translates to:
  /// **'Passphrase cannot be empty. Please enter one or uncheck encryption.'**
  String get ui_backup_passphrase_empty;

  /// No description provided for @ui_restore_passphrase_title.
  ///
  /// In en, this message translates to:
  /// **'Enter backup passphrase'**
  String get ui_restore_passphrase_title;

  /// No description provided for @ui_restore_passphrase_hint.
  ///
  /// In en, this message translates to:
  /// **'This backup contains encrypted sensitive data. Enter the passphrase to restore it; skipping means you must reconfigure passwords manually after restore.'**
  String get ui_restore_passphrase_hint;

  /// No description provided for @ui_backup_passphrase_wrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong passphrase, try again'**
  String get ui_backup_passphrase_wrong;

  /// No description provided for @ui_restore_secrets_skipped.
  ///
  /// In en, this message translates to:
  /// **'Sensitive data was not restored; passwords must be reconfigured manually'**
  String get ui_restore_secrets_skipped;

  /// No description provided for @ui_restore_passphrase_required.
  ///
  /// In en, this message translates to:
  /// **'Restore cancelled: this backup is encrypted and requires the correct passphrase to restore.'**
  String get ui_restore_passphrase_required;

  /// No description provided for @update_err_network.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the server. Check your network and try again.'**
  String get update_err_network;

  /// No description provided for @update_err_timeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out. Check your network or proxy and try again.'**
  String get update_err_timeout;

  /// No description provided for @update_err_rate_limit.
  ///
  /// In en, this message translates to:
  /// **'GitHub rate limit reached. Please try again later.'**
  String get update_err_rate_limit;

  /// No description provided for @update_err_http.
  ///
  /// In en, this message translates to:
  /// **'Server returned an error (HTTP {code})'**
  String update_err_http(String code);

  /// No description provided for @update_err_malformed.
  ///
  /// In en, this message translates to:
  /// **'Unexpected response from the server. Please try again later.'**
  String get update_err_malformed;

  /// No description provided for @update_err_version_unknown.
  ///
  /// In en, this message translates to:
  /// **'Can\'t read the current version. Restart the app and try again.'**
  String get update_err_version_unknown;

  /// No description provided for @update_remote_version.
  ///
  /// In en, this message translates to:
  /// **'Latest: {version}'**
  String update_remote_version(String version);

  /// No description provided for @update_checked_at.
  ///
  /// In en, this message translates to:
  /// **'Checked at {time}'**
  String update_checked_at(String time);

  /// No description provided for @update_degraded_hint.
  ///
  /// In en, this message translates to:
  /// **'Fell back to web check — in-app download unavailable'**
  String get update_degraded_hint;

  /// No description provided for @update_source_label.
  ///
  /// In en, this message translates to:
  /// **'Update source'**
  String get update_source_label;

  /// No description provided for @update_source_default.
  ///
  /// In en, this message translates to:
  /// **'GitHub official'**
  String get update_source_default;

  /// No description provided for @update_source_custom.
  ///
  /// In en, this message translates to:
  /// **'Custom source'**
  String get update_source_custom;

  /// No description provided for @update_source_dialog_title.
  ///
  /// In en, this message translates to:
  /// **'Custom update source'**
  String get update_source_dialog_title;

  /// No description provided for @update_source_dialog_desc.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to use the official GitHub API. You can enter a mirror or your own endpoint that returns JSON in the same structure; REPO in the URL stands for the repository path.'**
  String get update_source_dialog_desc;

  /// No description provided for @update_source_hint.
  ///
  /// In en, this message translates to:
  /// **'https://example.com/…/releases/latest'**
  String get update_source_hint;

  /// No description provided for @update_source_invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid address — it must start with http:// or https://'**
  String get update_source_invalid;

  /// No description provided for @ui_paste_and_clear.
  ///
  /// In en, this message translates to:
  /// **'Paste and clear'**
  String get ui_paste_and_clear;

  /// No description provided for @ui_cut_paste_hint.
  ///
  /// In en, this message translates to:
  /// **'Cut = move; clipboard clears after paste'**
  String get ui_cut_paste_hint;

  /// No description provided for @ui_search_in_settings.
  ///
  /// In en, this message translates to:
  /// **'Search in settings'**
  String get ui_search_in_settings;

  /// No description provided for @ui_search_group_nav.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get ui_search_group_nav;

  /// No description provided for @ui_home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get ui_home;

  /// No description provided for @ui_recycle_bin.
  ///
  /// In en, this message translates to:
  /// **'Recycle Bin'**
  String get ui_recycle_bin;

  /// No description provided for @ui_dark_mode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get ui_dark_mode;

  /// No description provided for @ui_personalize_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get ui_personalize_settings;

  /// No description provided for @ui_compress.
  ///
  /// In en, this message translates to:
  /// **'Compress'**
  String get ui_compress;

  /// No description provided for @ui_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get ui_copy;

  /// No description provided for @ui_cut.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get ui_cut;

  /// Drag drop action dialog
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get ui_move;

  /// Drag drop action dialog confirm button
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get ui_apply;

  /// No description provided for @ui_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get ui_delete;

  /// Select all items
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get ui_select_all;

  /// No description provided for @ui_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get ui_cancel;

  /// No description provided for @ui_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get ui_confirm;

  /// No description provided for @ui_move_here.
  ///
  /// In en, this message translates to:
  /// **'Move Here'**
  String get ui_move_here;

  /// No description provided for @ui_properties.
  ///
  /// In en, this message translates to:
  /// **'Properties'**
  String get ui_properties;

  /// No description provided for @ui_info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get ui_info;

  /// No description provided for @ui_open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get ui_open;

  /// No description provided for @ui_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get ui_close;

  /// No description provided for @ui_more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get ui_more;

  /// No description provided for @ui_appearance_theme.
  ///
  /// In en, this message translates to:
  /// **'Appearance & Theme'**
  String get ui_appearance_theme;

  /// No description provided for @ui_list_layout_style.
  ///
  /// In en, this message translates to:
  /// **'List & Layout Style'**
  String get ui_list_layout_style;

  /// No description provided for @ui_media_preferences.
  ///
  /// In en, this message translates to:
  /// **'Media Preferences'**
  String get ui_media_preferences;

  /// No description provided for @ui_file_actions_viewers.
  ///
  /// In en, this message translates to:
  /// **'File Actions & Viewers'**
  String get ui_file_actions_viewers;

  /// No description provided for @ui_no_settings_found.
  ///
  /// In en, this message translates to:
  /// **'No settings found'**
  String get ui_no_settings_found;

  /// No description provided for @ui_show_action_bar.
  ///
  /// In en, this message translates to:
  /// **'Show Action Bar'**
  String get ui_show_action_bar;

  /// No description provided for @ui_show_remote_cloud_badge.
  ///
  /// In en, this message translates to:
  /// **'Show Remote Cloud Badge'**
  String get ui_show_remote_cloud_badge;

  /// No description provided for @msg_remote_cloud_badge.
  ///
  /// In en, this message translates to:
  /// **'Show a cloud icon on remote files and folders in the browser to tell them apart from local ones'**
  String get msg_remote_cloud_badge;

  /// No description provided for @ui_use_24h_format.
  ///
  /// In en, this message translates to:
  /// **'Use 24-Hour Format'**
  String get ui_use_24h_format;

  /// No description provided for @ui_show_folder_contents_count.
  ///
  /// In en, this message translates to:
  /// **'Show Folder Contents Count'**
  String get ui_show_folder_contents_count;

  /// Set current folder as home directory
  ///
  /// In en, this message translates to:
  /// **'Set as Home'**
  String get ui_set_as_home;

  /// No description provided for @ui_show_folder_size.
  ///
  /// In en, this message translates to:
  /// **'Show Folder Size'**
  String get ui_show_folder_size;

  /// No description provided for @ui_show_bottom_action_bar.
  ///
  /// In en, this message translates to:
  /// **'Navigation Bar Position'**
  String get ui_show_bottom_action_bar;

  /// No description provided for @ui_hide_action_text.
  ///
  /// In en, this message translates to:
  /// **'Hide Action Bar Text Labels'**
  String get ui_hide_action_text;

  /// No description provided for @ui_show_media_previews.
  ///
  /// In en, this message translates to:
  /// **'Local Media Thumbnails'**
  String get ui_show_media_previews;

  /// No description provided for @ui_adaptive_multiline_names.
  ///
  /// In en, this message translates to:
  /// **'Adaptive Multi-line File Names'**
  String get ui_adaptive_multiline_names;

  /// No description provided for @ui_hide_action_menu_buttons.
  ///
  /// In en, this message translates to:
  /// **'Hide Action Menu Buttons'**
  String get ui_hide_action_menu_buttons;

  /// No description provided for @ui_show_action_menu_buttons.
  ///
  /// In en, this message translates to:
  /// **'Show Action Menu Buttons'**
  String get ui_show_action_menu_buttons;

  /// No description provided for @ui_action_menu_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose display mode for the three-dot menu button. When off, no three-dot button appears beside files and folders.'**
  String get ui_action_menu_subtitle;

  /// No description provided for @ui_action_menu_mode_all.
  ///
  /// In en, this message translates to:
  /// **'Show in All Modes'**
  String get ui_action_menu_mode_all;

  /// No description provided for @ui_action_menu_mode_single.
  ///
  /// In en, this message translates to:
  /// **'Single Window Mode Only'**
  String get ui_action_menu_mode_single;

  /// No description provided for @ui_action_menu_mode_dual.
  ///
  /// In en, this message translates to:
  /// **'Dual Window Mode Only'**
  String get ui_action_menu_mode_dual;

  /// Settings: date & time format
  ///
  /// In en, this message translates to:
  /// **'Date & Time Display'**
  String get ui_time_date_format;

  /// Dialog title: select date & time format
  ///
  /// In en, this message translates to:
  /// **'Select Date & Time Format'**
  String get ui_select_time_date_format;

  /// Picker section: date format
  ///
  /// In en, this message translates to:
  /// **'Date Format'**
  String get ui_date_format;

  /// Picker section: time format
  ///
  /// In en, this message translates to:
  /// **'Time Format'**
  String get ui_time_format;

  /// Date format: day/month/year
  ///
  /// In en, this message translates to:
  /// **'Day/Month/Year'**
  String get ui_date_fmt_dmy;

  /// Date format: month/day/year
  ///
  /// In en, this message translates to:
  /// **'Month/Day/Year'**
  String get ui_date_fmt_mdy;

  /// Date format: year/month/day
  ///
  /// In en, this message translates to:
  /// **'Year/Month/Day'**
  String get ui_date_fmt_ymd;

  /// Time format: 12-hour AM/PM
  ///
  /// In en, this message translates to:
  /// **'12-hour (AM/PM)'**
  String get ui_time_fmt_12h;

  /// Time format: 24-hour
  ///
  /// In en, this message translates to:
  /// **'24-hour'**
  String get ui_time_fmt_24h;

  /// Dialog title: select three-dot button display mode
  ///
  /// In en, this message translates to:
  /// **'Select Display Mode'**
  String get ui_select_action_menu_mode;

  /// No description provided for @ui_enable_drag_drop.
  ///
  /// In en, this message translates to:
  /// **'Enable Drag & Drop'**
  String get ui_enable_drag_drop;

  /// No description provided for @ui_confirm_drag_drop.
  ///
  /// In en, this message translates to:
  /// **'Confirm Drag & Drop'**
  String get ui_confirm_drag_drop;

  /// No description provided for @ui_enable_multi_tabs.
  ///
  /// In en, this message translates to:
  /// **'Enable Multiple Tabs'**
  String get ui_enable_multi_tabs;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Multiple Tabs Scope'**
  String get ui_multi_tab_scope_title;

  /// more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Single Window Only'**
  String get ui_multi_tab_scope_single_only;

  /// more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Dual Window Only'**
  String get ui_multi_tab_scope_split_only;

  /// more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'All Windows'**
  String get ui_multi_tab_scope_all;

  /// more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enable multiple tabs only in dual-window split mode'**
  String get ui_multi_tab_scope_split_only_desc;

  /// more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enable multiple tabs in both single and dual-window modes'**
  String get ui_multi_tab_scope_all_desc;

  /// more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose where multiple tabs take effect'**
  String get ui_multi_tab_scope_subtitle;

  /// No description provided for @ui_enable_split_screen.
  ///
  /// In en, this message translates to:
  /// **'Enable Split Screen'**
  String get ui_enable_split_screen;

  /// network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Password Authentication'**
  String get ui_password_auth;

  /// network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'SSH Key Authentication'**
  String get ui_ssh_key_auth;

  /// network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Private Key File'**
  String get ui_private_key_file;

  /// network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get ui_passphrase;

  /// network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get ui_optional;

  /// network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Only required if the private key is passphrase-protected'**
  String get ui_ssh_key_password_hint;

  /// No description provided for @ui_single_window.
  ///
  /// In en, this message translates to:
  /// **'Single Window'**
  String get ui_single_window;

  /// No description provided for @ui_dual_window.
  ///
  /// In en, this message translates to:
  /// **'Dual Window'**
  String get ui_dual_window;

  /// No description provided for @ui_swap_panes.
  ///
  /// In en, this message translates to:
  /// **'Swap panes'**
  String get ui_swap_panes;

  /// No description provided for @ui_filter_by_category.
  ///
  /// In en, this message translates to:
  /// **'Filter by Category'**
  String get ui_filter_by_category;

  /// No description provided for @ui_all_files.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get ui_all_files;

  /// No description provided for @ui_filter_others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get ui_filter_others;

  /// No description provided for @ui_filter_dot_prefixed_title.
  ///
  /// In en, this message translates to:
  /// **'Exclude dot-prefixed files (trash)'**
  String get ui_filter_dot_prefixed_title;

  /// No description provided for @ui_filter_dot_prefixed_desc.
  ///
  /// In en, this message translates to:
  /// **'Filter files and folders whose names start with a dot (e.g. recycle bins). Turn off to view hidden items as usual.'**
  String get ui_filter_dot_prefixed_desc;

  /// No description provided for @ui_remember_filter.
  ///
  /// In en, this message translates to:
  /// **'Remember filter'**
  String get ui_remember_filter;

  /// No description provided for @msg_remember_filter_desc.
  ///
  /// In en, this message translates to:
  /// **'Effective only for this session when off'**
  String get msg_remember_filter_desc;

  /// No description provided for @ui_app_icon.
  ///
  /// In en, this message translates to:
  /// **'App Icon'**
  String get ui_app_icon;

  /// No description provided for @ui_emerald_green.
  ///
  /// In en, this message translates to:
  /// **'Neon Cyan'**
  String get ui_emerald_green;

  /// No description provided for @ui_deep_red.
  ///
  /// In en, this message translates to:
  /// **'Deep Red'**
  String get ui_deep_red;

  /// No description provided for @ui_square.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get ui_square;

  /// No description provided for @ui_circle.
  ///
  /// In en, this message translates to:
  /// **'Circle'**
  String get ui_circle;

  /// No description provided for @ui_1_day_after.
  ///
  /// In en, this message translates to:
  /// **'1 day later'**
  String get ui_1_day_after;

  /// No description provided for @ui_no_auto_clean.
  ///
  /// In en, this message translates to:
  /// **'No auto clean'**
  String get ui_no_auto_clean;

  /// No description provided for @ui_daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get ui_daily;

  /// No description provided for @ui_weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get ui_weekly;

  /// No description provided for @ui_monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get ui_monthly;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Every {days} days'**
  String ui_every_n_days(Object days);

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Failed to clear cache: {e}'**
  String ui_clear_cache_failed(Object e);

  /// No description provided for @ui_clear_remote_cache.
  ///
  /// In en, this message translates to:
  /// **'Clear Remote Cache'**
  String get ui_clear_remote_cache;

  /// No description provided for @ui_view_cache_dir.
  ///
  /// In en, this message translates to:
  /// **'View Cache Directory'**
  String get ui_view_cache_dir;

  /// No description provided for @ui_remote_media_thumbnail.
  ///
  /// In en, this message translates to:
  /// **'Remote Media Thumbnails'**
  String get ui_remote_media_thumbnail;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Auto clean remote server cache periodically: {label}'**
  String ui_auto_clean_remote_cache(Object label);

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Custom Font ({name})'**
  String ui_custom_font_with_name(Object name);

  /// No description provided for @ui_import_custom_font.
  ///
  /// In en, this message translates to:
  /// **'Import Custom Font File (.ttf/.otf)'**
  String get ui_import_custom_font;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Custom font \"{name}\" applied successfully!'**
  String ui_custom_font_applied(Object name);

  /// No description provided for @ui_invalid_file_type.
  ///
  /// In en, this message translates to:
  /// **'Invalid File Type'**
  String get ui_invalid_file_type;

  /// No description provided for @ui_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get ui_language;

  /// No description provided for @ui_follow_system.
  ///
  /// In en, this message translates to:
  /// **'Auto (Follow System)'**
  String get ui_follow_system;

  /// No description provided for @ui_follow_system_font.
  ///
  /// In en, this message translates to:
  /// **'Follow System Font'**
  String get ui_follow_system_font;

  /// No description provided for @ui_follow_system_font_desc.
  ///
  /// In en, this message translates to:
  /// **'Use the font currently shown by the system, including one selected in system settings or the theme.'**
  String get ui_follow_system_font_desc;

  /// No description provided for @ui_hide_nav_labels.
  ///
  /// In en, this message translates to:
  /// **'Hide Nav Bar Labels'**
  String get ui_hide_nav_labels;

  /// No description provided for @ui_reset_default_viewers.
  ///
  /// In en, this message translates to:
  /// **'Reset Default File Viewers'**
  String get ui_reset_default_viewers;

  /// No description provided for @ui_trailing_info_when_hidden.
  ///
  /// In en, this message translates to:
  /// **'Trailing Info When Menu Hidden'**
  String get ui_trailing_info_when_hidden;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Go Up'**
  String get ui_go_up;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{prefix} · {count} items'**
  String ui_cut_copy_items(String prefix, int count);

  /// Clipboard panel title
  ///
  /// In en, this message translates to:
  /// **'Clipboard'**
  String get ui_clipboard;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get ui_clear;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get ui_paste;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'File name'**
  String get ui_file_name;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get ui_create;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Create new directory'**
  String get ui_create_new_directory;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Layout Mode'**
  String get ui_layout_mode;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Grid View'**
  String get ui_grid_view;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Name (A-Z)'**
  String get ui_name_asc;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get ui_newest;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get ui_oldest;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Size (Small)'**
  String get ui_size_small;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get ui_type;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Storage Volume'**
  String get ui_storage_volume;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get ui_browse;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get ui_new;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Folders: {count}'**
  String ui_folders_count(int count);

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Files: {count}'**
  String ui_files_count(int count);

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Selection Mode'**
  String get ui_selection_mode;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Storage & SD Card'**
  String get ui_storage_and_sd;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Images Only'**
  String get ui_images_only;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Videos Only'**
  String get ui_videos_only;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show Folders'**
  String get ui_show_folders;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get ui_files;

  /// directory_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this file? This action cannot be undone.'**
  String get ui_delete_file_confirm;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get ui_done;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get ui_name;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get ui_path;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get ui_size;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get ui_permissions;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Contains'**
  String get ui_contains;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Extract'**
  String get ui_extract;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Pin to Top'**
  String get ui_pin_to_top;

  /// selection_context_bottom_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get msg_select_all;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Pinned selected items'**
  String get ui_pinned_selected;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Filter Files by Type'**
  String get ui_filter_by_type;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Default scan locations:'**
  String get ui_default_scan_locations;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Exclude Location'**
  String get ui_exclude_location;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Add Custom Path'**
  String get ui_add_custom_path;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Added {count} custom paths'**
  String ui_added_custom_paths(int count);

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Close Tab'**
  String get ui_close_tab;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Double-tap to close this tab'**
  String get ui_close_tab_hint;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Close All Tabs'**
  String get ui_close_all_tabs;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Close current tab'**
  String get ui_close_current_tab;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Close all open tabs? This action cannot be undone.'**
  String get ui_close_all_tabs_message;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'No {title} found'**
  String ui_not_found_title(String title);

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Oldest First'**
  String get ui_oldest_first;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Sort Options'**
  String get ui_sort_options;

  /// media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show Player Controller'**
  String get ui_show_player_controller;

  /// media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hide Player Controller'**
  String get ui_hide_player_controller;

  /// No description provided for @ui_scanning_category.
  ///
  /// In en, this message translates to:
  /// **'Scanning default folders… Loaded items remain accessible'**
  String get ui_scanning_category;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get ui_refresh;

  /// media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Refresh complete'**
  String get ui_refresh_done;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'{count} Selected'**
  String ui_selected_count(int count);

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Permanently delete \"{name}\"?'**
  String ui_permanently_delete_name(String name);

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Copied {count} items to clipboard'**
  String ui_copied_count(int count);

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Cut {count} items to clipboard'**
  String ui_cut_count(int count);

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get ui_read;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get ui_write;

  /// ui widgets
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get ui_file;

  /// No description provided for @ui_backup_settings.
  ///
  /// In en, this message translates to:
  /// **'Start backup'**
  String get ui_backup_settings;

  /// No description provided for @ui_restore_settings.
  ///
  /// In en, this message translates to:
  /// **'Start restore'**
  String get ui_restore_settings;

  /// No description provided for @ui_backup_info.
  ///
  /// In en, this message translates to:
  /// **'Backup Info'**
  String get ui_backup_info;

  /// No description provided for @ui_backup_file.
  ///
  /// In en, this message translates to:
  /// **'Backup File'**
  String get ui_backup_file;

  /// No description provided for @ui_no_backup_file.
  ///
  /// In en, this message translates to:
  /// **'No backup file'**
  String get ui_no_backup_file;

  /// No description provided for @ui_remote_connection.
  ///
  /// In en, this message translates to:
  /// **'Remote Connection'**
  String get ui_remote_connection;

  /// No description provided for @ui_step_n_of_3.
  ///
  /// In en, this message translates to:
  /// **'Step {step} / 3'**
  String ui_step_n_of_3(Object step);

  /// No description provided for @ui_choose_network_service.
  ///
  /// In en, this message translates to:
  /// **'Choose Network Service'**
  String get ui_choose_network_service;

  /// No description provided for @ui_connection_name.
  ///
  /// In en, this message translates to:
  /// **'Connection Name'**
  String get ui_connection_name;

  /// No description provided for @ui_protocol.
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get ui_protocol;

  /// No description provided for @ui_port.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get ui_port;

  /// No description provided for @ui_path_label.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get ui_path_label;

  /// No description provided for @ui_username_optional.
  ///
  /// In en, this message translates to:
  /// **'Username (Optional)'**
  String get ui_username_optional;

  /// No description provided for @ui_share_name_optional.
  ///
  /// In en, this message translates to:
  /// **'Share Name (Optional)'**
  String get ui_share_name_optional;

  /// No description provided for @ui_share_name_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g., /Public or leave empty to auto-detect'**
  String get ui_share_name_hint;

  /// No description provided for @ui_smb_desc.
  ///
  /// In en, this message translates to:
  /// **'Local Area Network & SMB NAS Share'**
  String get ui_smb_desc;

  /// No description provided for @ui_connection_suffix.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get ui_connection_suffix;

  /// No description provided for @ui_back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get ui_back;

  /// No description provided for @ui_connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get ui_connect;

  /// No description provided for @ui_web_share.
  ///
  /// In en, this message translates to:
  /// **'Web Share'**
  String get ui_web_share;

  /// No description provided for @ui_network.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get ui_network;

  /// No description provided for @log_i18n_full.
  ///
  /// In en, this message translates to:
  /// **'Full internationalization for Chinese/English UI'**
  String get log_i18n_full;

  /// No description provided for @log_fix_selection_count.
  ///
  /// In en, this message translates to:
  /// **'Fixed file selection count not displaying'**
  String get log_fix_selection_count;

  /// No description provided for @log_fix_remote_title.
  ///
  /// In en, this message translates to:
  /// **'Fixed remote connection page title display issue'**
  String get log_fix_remote_title;

  /// No description provided for @log_svg_thumbnail_category.
  ///
  /// In en, this message translates to:
  /// **'SVG thumbnails now display in category pages'**
  String get log_svg_thumbnail_category;

  /// No description provided for @log_language_btn_top.
  ///
  /// In en, this message translates to:
  /// **'Language switch button moved to top of settings'**
  String get log_language_btn_top;

  /// No description provided for @log_fix_category_missing.
  ///
  /// In en, this message translates to:
  /// **'Fixed some categories not showing in English mode'**
  String get log_fix_category_missing;

  /// No description provided for @log_text_editor.
  ///
  /// In en, this message translates to:
  /// **'New text editor features: create new files, save as, undo/redo'**
  String get log_text_editor;

  /// No description provided for @log_text_editor_settings.
  ///
  /// In en, this message translates to:
  /// **'Text editor settings persistence (word wrap, line numbers, read-only mode)'**
  String get log_text_editor_settings;

  /// No description provided for @log_10_languages.
  ///
  /// In en, this message translates to:
  /// **'Support for 10 languages (Chinese, English, Japanese, Korean, German, French, Spanish, Russian, Arabic)'**
  String get log_10_languages;

  /// No description provided for @log_fix_l10n_hardcode.
  ///
  /// In en, this message translates to:
  /// **'Fixed multiple l10n hardcoded text issues'**
  String get log_fix_l10n_hardcode;

  /// No description provided for @log_language_scroll.
  ///
  /// In en, this message translates to:
  /// **'Optimized language selection dialog with scroll support'**
  String get log_language_scroll;

  /// No description provided for @log_remote_media_cache.
  ///
  /// In en, this message translates to:
  /// **'Remote media files now open player immediately with background caching progress'**
  String get log_remote_media_cache;

  /// No description provided for @log_remote_to_remote.
  ///
  /// In en, this message translates to:
  /// **'Added copy/cut between remote servers'**
  String get log_remote_to_remote;

  /// No description provided for @log_remote_cut_progress.
  ///
  /// In en, this message translates to:
  /// **'Fixed remote cut operation progress bar display issue'**
  String get log_remote_cut_progress;

  /// No description provided for @log_audio_scan_stable.
  ///
  /// In en, this message translates to:
  /// **'Improved audio category scanning stability'**
  String get log_audio_scan_stable;

  /// No description provided for @log_extract_dialog_redesign.
  ///
  /// In en, this message translates to:
  /// **'Redesigned extract dialog with current/custom directory selection'**
  String get log_extract_dialog_redesign;

  /// No description provided for @log_vault_quick_category.
  ///
  /// In en, this message translates to:
  /// **'Added vault shortcut to quick categories (default off)'**
  String get log_vault_quick_category;

  /// No description provided for @log_vault_l10n_fix.
  ///
  /// In en, this message translates to:
  /// **'Fixed vault screen hardcoded English text and multi-file freeze'**
  String get log_vault_l10n_fix;

  /// No description provided for @log_compression_path_fix.
  ///
  /// In en, this message translates to:
  /// **'Unified compression paths for three-dot button and long-press menu'**
  String get log_compression_path_fix;

  /// No description provided for @log_compression_progress.
  ///
  /// In en, this message translates to:
  /// **'Improved compression progress dialog with multi-stage progress and reliable auto-close'**
  String get log_compression_progress;

  /// No description provided for @log_web_share_category.
  ///
  /// In en, this message translates to:
  /// **'Web sharing portal now displays files in categorized sections (folders, videos, audio, images, documents, others)'**
  String get log_web_share_category;

  /// No description provided for @log_web_share_l10n.
  ///
  /// In en, this message translates to:
  /// **'Web sharing portal now supports multi-language display based on app locale'**
  String get log_web_share_l10n;

  /// No description provided for @log_music_lyrics_fullscreen_removed.
  ///
  /// In en, this message translates to:
  /// **'Removed lyrics fullscreen panel from music player menu'**
  String get log_music_lyrics_fullscreen_removed;

  /// No description provided for @log_music_lyrics_centered.
  ///
  /// In en, this message translates to:
  /// **'Centered current lyrics display in music player'**
  String get log_music_lyrics_centered;

  /// No description provided for @log_music_player_button.
  ///
  /// In en, this message translates to:
  /// **'Added music player button at top of music category for quick resume'**
  String get log_music_player_button;

  /// No description provided for @log_music_remember_progress.
  ///
  /// In en, this message translates to:
  /// **'Music player now remembers playback position and resumes automatically'**
  String get log_music_remember_progress;

  /// No description provided for @log_image_icon_redesign.
  ///
  /// In en, this message translates to:
  /// **'Redesigned image file icons showing format label (jpg, png, etc.)'**
  String get log_image_icon_redesign;

  /// No description provided for @log_doc_icon_redesign.
  ///
  /// In en, this message translates to:
  /// **'Redesigned document file icons showing format label'**
  String get log_doc_icon_redesign;

  /// No description provided for @log_archive_icon_redesign.
  ///
  /// In en, this message translates to:
  /// **'Redesigned archive icons showing format label (zip, 7z, rar, etc.)'**
  String get log_archive_icon_redesign;

  /// No description provided for @log_music_lrc_lyrics.
  ///
  /// In en, this message translates to:
  /// **'Added LRC lyrics auto-loading and manual lyrics file selection'**
  String get log_music_lrc_lyrics;

  /// No description provided for @log_remote_copy_paste_fix.
  ///
  /// In en, this message translates to:
  /// **'Fixed remote server copy to local showing 0% progress and files not appearing'**
  String get log_remote_copy_paste_fix;

  /// No description provided for @log_navbar_position_setting.
  ///
  /// In en, this message translates to:
  /// **'Added navigation bar position setting, support top or bottom display'**
  String get log_navbar_position_setting;

  /// No description provided for @log_browse_top_area_optimize.
  ///
  /// In en, this message translates to:
  /// **'Optimized browse page top area layout when bottom navigation bar is enabled, increasing file list display space'**
  String get log_browse_top_area_optimize;

  /// No description provided for @log_thanks_feedback.
  ///
  /// In en, this message translates to:
  /// **'Thanks to the following users for feedback and suggestions: 越界, 猕猴桃, Sir Jagadeesh Chandra Bose, Silence'**
  String get log_thanks_feedback;

  /// No description provided for @log_smb_native_rewrite.
  ///
  /// In en, this message translates to:
  /// **'Completely rewrote SMB client using native Android smbj library for real SMB protocol, with automatic share name detection'**
  String get log_smb_native_rewrite;

  /// No description provided for @log_ftp_sftp_streaming.
  ///
  /// In en, this message translates to:
  /// **'Fixed FTP/SFTP streaming playback using raw Socket with independent data connection, supporting progressive caching'**
  String get log_ftp_sftp_streaming;

  /// No description provided for @log_remote_l10n_fix.
  ///
  /// In en, this message translates to:
  /// **'Fixed hardcoded strings in remote connection page, added l10n keys for SMB protocol description and connection name suffix'**
  String get log_remote_l10n_fix;

  /// No description provided for @log_image_viewer_menu.
  ///
  /// In en, this message translates to:
  /// **'Image viewer top-right menu changed to bottom sheet with 9 action items, black semi-transparent background for visibility'**
  String get log_image_viewer_menu;

  /// No description provided for @log_breadcrumb_border.
  ///
  /// In en, this message translates to:
  /// **'Added V-shaped complete border to breadcrumb buttons using CustomPaint, ensuring seamless connection and clear boundaries'**
  String get log_breadcrumb_border;

  /// No description provided for @log_three_dot_button_position.
  ///
  /// In en, this message translates to:
  /// **'Moved file/folder three-dot action buttons to top-right corner of cards to avoid accidental touches during drag'**
  String get log_three_dot_button_position;

  /// No description provided for @log_three_dot_button_setting.
  ///
  /// In en, this message translates to:
  /// **'Renamed three-dot button setting to \'Show three-dot buttons\' with three modes: all/single-window only/dual-window only'**
  String get log_three_dot_button_setting;

  /// No description provided for @log_category_back_select.
  ///
  /// In en, this message translates to:
  /// **'In category multi-select mode, back button now cancels selection instead of exiting the category'**
  String get log_category_back_select;

  /// No description provided for @log_desktop_lyric.
  ///
  /// In en, this message translates to:
  /// **'Added desktop lyric floating window with permission check, draggable position, and tap to toggle play/pause'**
  String get log_desktop_lyric;

  /// No description provided for @log_notification_panel.
  ///
  /// In en, this message translates to:
  /// **'Fixed notification panel not showing playback controls, retained notification on pause, with permission denial prompts'**
  String get log_notification_panel;

  /// No description provided for @log_lyric_word_highlight.
  ///
  /// In en, this message translates to:
  /// **'Floating lyric supports word-by-word highlighting using SpannableStringBuilder for karaoke effect'**
  String get log_lyric_word_highlight;

  /// No description provided for @log_floating_window_resize.
  ///
  /// In en, this message translates to:
  /// **'Floating lyric window supports long-press to show resize handle, drag to adjust window and text size'**
  String get log_floating_window_resize;

  /// No description provided for @log_background_play_fix.
  ///
  /// In en, this message translates to:
  /// **'Fixed music pausing when enabling background play, attach reuses player instance without interruption'**
  String get log_background_play_fix;

  /// No description provided for @log_category_button_sync.
  ///
  /// In en, this message translates to:
  /// **'Fixed category page play button showing stale audio info when background play is off, refreshes on return'**
  String get log_category_button_sync;

  /// No description provided for @log_build_stability.
  ///
  /// In en, this message translates to:
  /// **'Fixed R8 compilation OOM, x86_64/armv7 startup white screen, adjusted Gradle JVM memory and ABI downloads'**
  String get log_build_stability;

  /// No description provided for @log_lyric_scale_animation.
  ///
  /// In en, this message translates to:
  /// **'Added scale effect to word-by-word lyric transition animation, fixed sync issues, fixed 300ms transition duration'**
  String get log_lyric_scale_animation;

  /// No description provided for @log_quick_action_panel.
  ///
  /// In en, this message translates to:
  /// **'Redesigned top navigation bar buttons, added quick action page, swipe left on browse page to open quick action panel'**
  String get log_quick_action_panel;

  /// No description provided for @log_favorites.
  ///
  /// In en, this message translates to:
  /// **'Added favorites feature, users can bookmark local or remote files/folders to the favorites in quick action panel'**
  String get log_favorites;

  /// No description provided for @log_drawer_redesign.
  ///
  /// In en, this message translates to:
  /// **'Redesigned drawer page, more concise and beautiful, persists all expand/collapse states, more convenient to operate'**
  String get log_drawer_redesign;

  /// No description provided for @log_video_player_rotation.
  ///
  /// In en, this message translates to:
  /// **'Video player added clockwise rotation and zoom ratio adjustment'**
  String get log_video_player_rotation;

  /// No description provided for @log_category_reorder.
  ///
  /// In en, this message translates to:
  /// **'Optimized category page to support long-press drag-and-drop reordering, added 3/4 column options, now supports renaming category names'**
  String get log_category_reorder;

  /// No description provided for @log_compression_fix.
  ///
  /// In en, this message translates to:
  /// **'Fixed several archive-related issues'**
  String get log_compression_fix;

  /// No description provided for @log_progress_bar_redesign.
  ///
  /// In en, this message translates to:
  /// **'Redesigned progress dialog style'**
  String get log_progress_bar_redesign;

  /// No description provided for @log_dual_pane_status_bar.
  ///
  /// In en, this message translates to:
  /// **'Added status bar on top of dual-pane mode, showing active window indicator and clipboard summary'**
  String get log_dual_pane_status_bar;

  /// No description provided for @log_transfer_fixes.
  ///
  /// In en, this message translates to:
  /// **'Fixed FTP/SFTP/SMB/WebDAV progress bar not updating, cancel not working, remote list going blank, and missing real-time speed display'**
  String get log_transfer_fixes;

  /// No description provided for @log_drawer_font_consistency.
  ///
  /// In en, this message translates to:
  /// **'Fixed \"Settings\" font size to match other drawer entries'**
  String get log_drawer_font_consistency;

  /// No description provided for @log_landscape_layout.
  ///
  /// In en, this message translates to:
  /// **'Optimized file grid layout for tablets and car infotainment systems in landscape mode'**
  String get log_landscape_layout;

  /// No description provided for @log_progress_i18n.
  ///
  /// In en, this message translates to:
  /// **'Added complete multi-language support for the progress dialog'**
  String get log_progress_i18n;

  /// No description provided for @msg_remember_choice.
  ///
  /// In en, this message translates to:
  /// **'Remember this choice for future operations'**
  String get msg_remember_choice;

  /// No description provided for @ui_caching.
  ///
  /// In en, this message translates to:
  /// **'Caching, please wait...'**
  String get ui_caching;

  /// No description provided for @ui_username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get ui_username;

  /// No description provided for @ui_anonymous.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get ui_anonymous;

  /// No description provided for @ui_start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get ui_start;

  /// No description provided for @ui_stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get ui_stop;

  /// No description provided for @ui_connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get ui_connected;

  /// No description provided for @ui_activated.
  ///
  /// In en, this message translates to:
  /// **'Activated'**
  String get ui_activated;

  /// No description provided for @ui_web_sharing_center.
  ///
  /// In en, this message translates to:
  /// **'Web Sharing Center'**
  String get ui_web_sharing_center;

  /// No description provided for @ui_local_web_share.
  ///
  /// In en, this message translates to:
  /// **'Local Web Share'**
  String get ui_local_web_share;

  /// No description provided for @ui_http_local_share_server.
  ///
  /// In en, this message translates to:
  /// **'HTTP Local Share Server'**
  String get ui_http_local_share_server;

  /// No description provided for @ui_server_idle.
  ///
  /// In en, this message translates to:
  /// **'Server Idle'**
  String get ui_server_idle;

  /// No description provided for @ui_pick_files_folders.
  ///
  /// In en, this message translates to:
  /// **'Select Files and Folders'**
  String get ui_pick_files_folders;

  /// No description provided for @ui_secure_storage.
  ///
  /// In en, this message translates to:
  /// **'Secure Storage'**
  String get ui_secure_storage;

  /// No description provided for @ui_protected_total_space.
  ///
  /// In en, this message translates to:
  /// **'Protected Total Space'**
  String get ui_protected_total_space;

  /// No description provided for @ui_hidden_files_count.
  ///
  /// In en, this message translates to:
  /// **'Hidden Files'**
  String get ui_hidden_files_count;

  /// No description provided for @ui_search_obfuscated.
  ///
  /// In en, this message translates to:
  /// **'Search obfuscated files...'**
  String get ui_search_obfuscated;

  /// No description provided for @ui_vault_empty.
  ///
  /// In en, this message translates to:
  /// **'Your secure vault is empty'**
  String get ui_vault_empty;

  /// No description provided for @ui_hide_files.
  ///
  /// In en, this message translates to:
  /// **'Hide Files'**
  String get ui_hide_files;

  /// No description provided for @ui_global_search.
  ///
  /// In en, this message translates to:
  /// **'Global Search'**
  String get ui_global_search;

  /// No description provided for @ui_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get ui_all;

  /// No description provided for @ui_folders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get ui_folders;

  /// No description provided for @ui_images.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get ui_images;

  /// No description provided for @ui_videos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get ui_videos;

  /// No description provided for @ui_audio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get ui_audio;

  /// No description provided for @ui_documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get ui_documents;

  /// No description provided for @ui_no_matching_files.
  ///
  /// In en, this message translates to:
  /// **'No matching files found'**
  String get ui_no_matching_files;

  /// No description provided for @ui_try_modify_search.
  ///
  /// In en, this message translates to:
  /// **'Try modifying your search text to find hidden items.'**
  String get ui_try_modify_search;

  /// No description provided for @ui_vault_empty_desc.
  ///
  /// In en, this message translates to:
  /// **'AES-256-GCM encryption keeps your files completely unopenable by the system or other apps, and hides them from the media scanner. Tap the button below to protect them.'**
  String get ui_vault_empty_desc;

  /// No description provided for @ui_copied_n_items.
  ///
  /// In en, this message translates to:
  /// **'Copied {count} item(s) to clipboard'**
  String ui_copied_n_items(Object count);

  /// No description provided for @ui_cut_n_items.
  ///
  /// In en, this message translates to:
  /// **'Cut {count} item(s) to clipboard'**
  String ui_cut_n_items(Object count);

  /// No description provided for @ui_copy_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get ui_copy_tooltip;

  /// No description provided for @ui_cut_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get ui_cut_tooltip;

  /// No description provided for @ui_delete_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get ui_delete_tooltip;

  /// No description provided for @ui_search_this_folder.
  ///
  /// In en, this message translates to:
  /// **'Search this folder'**
  String get ui_search_this_folder;

  /// No description provided for @ui_search_files_subfolders_in.
  ///
  /// In en, this message translates to:
  /// **'Search files and subfolders in: {path}'**
  String ui_search_files_subfolders_in(Object path);

  /// No description provided for @ui_no_results.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get ui_no_results;

  /// No description provided for @ui_no_match_for.
  ///
  /// In en, this message translates to:
  /// **'No matches found for \"{query}\"'**
  String ui_no_match_for(Object query);

  /// No description provided for @ui_n_selected.
  ///
  /// In en, this message translates to:
  /// **'{count} selected ({size})'**
  String ui_n_selected(Object count, Object size);

  /// No description provided for @ui_select_language_title.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get ui_select_language_title;

  /// No description provided for @ui_select_language_desc.
  ///
  /// In en, this message translates to:
  /// **'Please select your preferred language'**
  String get ui_select_language_desc;

  /// No description provided for @ui_language_chinese.
  ///
  /// In en, this message translates to:
  /// **'中文'**
  String get ui_language_chinese;

  /// No description provided for @ui_language_english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get ui_language_english;

  /// No description provided for @msgDefaultZoom.
  ///
  /// In en, this message translates to:
  /// **'Default Zoom ({fontSize}pt)'**
  String msgDefaultZoom(Object fontSize);

  /// No description provided for @msgLockZoom.
  ///
  /// In en, this message translates to:
  /// **'Lock Zoom'**
  String get msgLockZoom;

  /// No description provided for @ui_background.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get ui_background;

  /// No description provided for @ui_overall_progress.
  ///
  /// In en, this message translates to:
  /// **'Overall Progress'**
  String get ui_overall_progress;

  /// No description provided for @ui_archive_name.
  ///
  /// In en, this message translates to:
  /// **'Archive Name'**
  String get ui_archive_name;

  /// No description provided for @ui_compression_level.
  ///
  /// In en, this message translates to:
  /// **'Compression Level'**
  String get ui_compression_level;

  /// No description provided for @ui_delete_source_after.
  ///
  /// In en, this message translates to:
  /// **'Delete source files after completion'**
  String get ui_delete_source_after;

  /// No description provided for @ui_no_compression.
  ///
  /// In en, this message translates to:
  /// **'None (Store only)'**
  String get ui_no_compression;

  /// No description provided for @ui_fast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get ui_fast;

  /// No description provided for @ui_standard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get ui_standard;

  /// No description provided for @ui_maximum.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get ui_maximum;

  /// No description provided for @ui_new_txt.
  ///
  /// In en, this message translates to:
  /// **'New Text File'**
  String get ui_new_txt;

  /// No description provided for @ui_save_as.
  ///
  /// In en, this message translates to:
  /// **'Save As'**
  String get ui_save_as;

  /// No description provided for @ui_undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get ui_undo;

  /// No description provided for @ui_redo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get ui_redo;

  /// No description provided for @ui_add_selected.
  ///
  /// In en, this message translates to:
  /// **'Add Selected ({count})'**
  String ui_add_selected(Object count);

  /// Button label to confirm use of the selected items with count
  ///
  /// In en, this message translates to:
  /// **'Use Selected ({count})'**
  String ui_pin_selected(Object count);

  /// Title shown when a file conflict is detected
  ///
  /// In en, this message translates to:
  /// **'File Already Exists'**
  String get msg_file_exists;

  /// Description shown when a file conflict is detected
  ///
  /// In en, this message translates to:
  /// **'A file with the same name \"{fileName}\" already exists in the destination folder. How would you like to proceed?'**
  String msg_file_exists_desc(String fileName);

  /// Label for the existing file in conflict dialog
  ///
  /// In en, this message translates to:
  /// **'Existing File'**
  String get msg_existing_file;

  /// Button to cancel paste operation in conflict dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel Paste'**
  String get msg_cancel_paste;

  /// Button to skip file in conflict dialog
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get msg_skip_file;

  /// Button to overwrite file in conflict dialog
  ///
  /// In en, this message translates to:
  /// **'Overwrite'**
  String get msg_overwrite_file;

  /// Badge indicating a file is newer in conflict dialog
  ///
  /// In en, this message translates to:
  /// **'Newer'**
  String get msg_newer;

  /// Label for new file name input in rename dialog
  ///
  /// In en, this message translates to:
  /// **'New File Name'**
  String get msg_new_file_name;

  /// Vault protection mode dialog title
  ///
  /// In en, this message translates to:
  /// **'Choose Protection Mode'**
  String get msg_vault_choose_mode;

  /// Vault protection mode dialog description
  ///
  /// In en, this message translates to:
  /// **'Choose how to protect the selected files. Secured files are encrypted with AES-256-GCM.'**
  String get msg_vault_mode_desc;

  /// Vault sandbox import button
  ///
  /// In en, this message translates to:
  /// **'Secure Import (Sandbox)'**
  String get ui_secure_import;

  /// Vault in-place scramble button
  ///
  /// In en, this message translates to:
  /// **'In-Place Scramble (Fast)'**
  String get ui_in_place_scramble;

  /// Vault scrambling progress text
  ///
  /// In en, this message translates to:
  /// **'Scrambling & Protecting...'**
  String get msg_scrambling;

  /// Vault protected success message
  ///
  /// In en, this message translates to:
  /// **'Protected {successCount} items successfully.'**
  String msg_protected_count(Object successCount);

  /// Vault protect failed message
  ///
  /// In en, this message translates to:
  /// **'Failed to lock {failCount} items.'**
  String msg_protect_failed_count(Object failCount);

  /// Vault restore success message
  ///
  /// In en, this message translates to:
  /// **'Restored \"{name}\" to its original location.'**
  String msg_restored(Object name);

  /// Vault restore failed message
  ///
  /// In en, this message translates to:
  /// **'Failed to restore file: {error}'**
  String msg_restore_failed(Object error);

  /// Vault decrypting progress text
  ///
  /// In en, this message translates to:
  /// **'Decrypting securely...'**
  String get msg_decrypting;

  /// Vault security details dialog title
  ///
  /// In en, this message translates to:
  /// **'Security Details'**
  String get msg_security_details;

  /// Vault restore menu item
  ///
  /// In en, this message translates to:
  /// **'Restore (Unhide)'**
  String get ui_restore_unhide;

  /// Vault permanent delete confirm title
  ///
  /// In en, this message translates to:
  /// **'Permanently Delete?'**
  String get msg_permanent_delete;

  /// Vault permanent delete confirm content
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete \"{name}\"? This action cannot be undone.'**
  String msg_permanent_delete_content(Object name);

  /// Vault file deleted message
  ///
  /// In en, this message translates to:
  /// **'File has been permanently deleted.'**
  String get msg_file_deleted;

  /// Vault delete failed message
  ///
  /// In en, this message translates to:
  /// **'Failed to delete file: {error}'**
  String msg_delete_failed(Object error);

  /// Vault original name label
  ///
  /// In en, this message translates to:
  /// **'Original Name'**
  String get msg_original_name;

  /// Vault original path label
  ///
  /// In en, this message translates to:
  /// **'Original Path'**
  String get msg_original_path;

  /// Vault scrambled path label
  ///
  /// In en, this message translates to:
  /// **'Scrambled Path'**
  String get msg_scrambled_path;

  /// Vault size label
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get msg_size_label;

  /// Vault locked at label
  ///
  /// In en, this message translates to:
  /// **'Locked At'**
  String get msg_locked_at;

  /// Vault protection mode label
  ///
  /// In en, this message translates to:
  /// **'Protection Mode'**
  String get msg_protection_mode;

  /// Vault in-place scrambling mode
  ///
  /// In en, this message translates to:
  /// **'In-Place Scrambling'**
  String get msg_in_place_scrambling;

  /// Vault isolated move mode
  ///
  /// In en, this message translates to:
  /// **'Isolated Move (Sandbox)'**
  String get msg_isolated_move;

  /// No description provided for @web_share_search.
  ///
  /// In en, this message translates to:
  /// **'Search files & folders...'**
  String get web_share_search;

  /// No description provided for @web_share_upload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get web_share_upload;

  /// No description provided for @web_share_drop_title.
  ///
  /// In en, this message translates to:
  /// **'Drop files here to upload'**
  String get web_share_drop_title;

  /// No description provided for @web_share_drop_desc.
  ///
  /// In en, this message translates to:
  /// **'Your files will be uploaded instantly to this shared folder'**
  String get web_share_drop_desc;

  /// No description provided for @web_share_empty_search.
  ///
  /// In en, this message translates to:
  /// **'No items match your search'**
  String get web_share_empty_search;

  /// No description provided for @web_share_empty_desc.
  ///
  /// In en, this message translates to:
  /// **'Check the spelling or try a different search term'**
  String get web_share_empty_desc;

  /// No description provided for @web_share_copy_link.
  ///
  /// In en, this message translates to:
  /// **'Copy Link'**
  String get web_share_copy_link;

  /// No description provided for @web_share_download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get web_share_download;

  /// Upload progress title
  ///
  /// In en, this message translates to:
  /// **'Uploading {name}...'**
  String web_share_uploading(String name);

  /// No description provided for @web_share_upload_success.
  ///
  /// In en, this message translates to:
  /// **'Upload completed successfully'**
  String get web_share_upload_success;

  /// Upload failed message
  ///
  /// In en, this message translates to:
  /// **'Failed to upload {name}'**
  String web_share_upload_failed(String name);

  /// No description provided for @web_share_preview_unsupported.
  ///
  /// In en, this message translates to:
  /// **'Preview is not supported for this file type'**
  String get web_share_preview_unsupported;

  /// No description provided for @web_share_preview_download.
  ///
  /// In en, this message translates to:
  /// **'Click Download below to save it on your system'**
  String get web_share_preview_download;

  /// No description provided for @web_share_footer.
  ///
  /// In en, this message translates to:
  /// **'Securely sharing and streaming files via Z3nF113'**
  String get web_share_footer;

  /// No description provided for @web_share_parent_dir.
  ///
  /// In en, this message translates to:
  /// **'Parent Directory'**
  String get web_share_parent_dir;

  /// No description provided for @web_share_go_up.
  ///
  /// In en, this message translates to:
  /// **'Go up one level'**
  String get web_share_go_up;

  /// Item count display
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String web_share_items_count(int count);

  /// No description provided for @web_share_link_copied.
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard'**
  String get web_share_link_copied;

  /// No description provided for @web_share_copy_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to copy link'**
  String get web_share_copy_failed;

  /// No description provided for @web_share_local.
  ///
  /// In en, this message translates to:
  /// **'Local Wi-Fi Share'**
  String get web_share_local;

  /// No description provided for @web_share_internet.
  ///
  /// In en, this message translates to:
  /// **'Internet Share'**
  String get web_share_internet;

  /// No description provided for @web_share_category_folders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get web_share_category_folders;

  /// No description provided for @web_share_category_videos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get web_share_category_videos;

  /// No description provided for @web_share_category_audio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get web_share_category_audio;

  /// No description provided for @web_share_category_images.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get web_share_category_images;

  /// No description provided for @web_share_category_documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get web_share_category_documents;

  /// No description provided for @web_share_category_others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get web_share_category_others;

  /// No description provided for @web_share_loading_preview.
  ///
  /// In en, this message translates to:
  /// **'Loading preview...'**
  String get web_share_loading_preview;

  /// No description provided for @web_share_preview_error.
  ///
  /// In en, this message translates to:
  /// **'Failed to stream document. You can still download it directly.'**
  String get web_share_preview_error;

  /// No description provided for @msg_custom_shortcut.
  ///
  /// In en, this message translates to:
  /// **'Custom Icon'**
  String get msg_custom_shortcut;

  /// No description provided for @msg_add_custom_shortcut.
  ///
  /// In en, this message translates to:
  /// **'Add to Home Screen'**
  String get msg_add_custom_shortcut;

  /// No description provided for @msg_shortcut_added.
  ///
  /// In en, this message translates to:
  /// **'Added to home screen'**
  String get msg_shortcut_added;

  /// No description provided for @msg_shortcut_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add shortcut'**
  String get msg_shortcut_failed;

  /// No description provided for @ui_lyrics_loaded.
  ///
  /// In en, this message translates to:
  /// **'Lyrics loaded'**
  String get ui_lyrics_loaded;

  /// No description provided for @ui_lyrics_load_failed.
  ///
  /// In en, this message translates to:
  /// **'Cannot parse this lyrics file'**
  String get ui_lyrics_load_failed;

  /// No description provided for @ui_select_lyrics_file.
  ///
  /// In en, this message translates to:
  /// **'Import local lyrics'**
  String get ui_select_lyrics_file;

  /// No description provided for @ui_lyrics_menu.
  ///
  /// In en, this message translates to:
  /// **'Lyrics menu'**
  String get ui_lyrics_menu;

  /// No description provided for @lyric_animation_style.
  ///
  /// In en, this message translates to:
  /// **'Lyric animation style'**
  String get lyric_animation_style;

  /// No description provided for @lyric_style_classic.
  ///
  /// In en, this message translates to:
  /// **'Classic sweep'**
  String get lyric_style_classic;

  /// No description provided for @lyric_style_classic_desc.
  ///
  /// In en, this message translates to:
  /// **'Word-by-word sweep, neighbors fade by distance'**
  String get lyric_style_classic_desc;

  /// No description provided for @lyric_style_typewriter.
  ///
  /// In en, this message translates to:
  /// **'Typewriter'**
  String get lyric_style_typewriter;

  /// No description provided for @lyric_style_typewriter_desc.
  ///
  /// In en, this message translates to:
  /// **'Words type out one by one with a blinking cursor; no glow, no zoom'**
  String get lyric_style_typewriter_desc;

  /// No description provided for @lyric_style_meteor.
  ///
  /// In en, this message translates to:
  /// **'Meteor fall'**
  String get lyric_style_meteor;

  /// No description provided for @lyric_style_meteor_desc.
  ///
  /// In en, this message translates to:
  /// **'The whole line lights up first, then each sung word drifts down slowly spinning and piles up at the bottom'**
  String get lyric_style_meteor_desc;

  /// No description provided for @ui_no_lyrics_found.
  ///
  /// In en, this message translates to:
  /// **'No lyrics found'**
  String get ui_no_lyrics_found;

  /// No description provided for @ui_lyrics_auto_load_hint.
  ///
  /// In en, this message translates to:
  /// **'Place an .lrc file in the same folder as the audio\n(with the same filename) to auto-load'**
  String get ui_lyrics_auto_load_hint;

  /// No description provided for @ui_lyrics_panel.
  ///
  /// In en, this message translates to:
  /// **'Lyrics panel'**
  String get ui_lyrics_panel;

  /// No description provided for @ui_show_lyrics.
  ///
  /// In en, this message translates to:
  /// **'Show lyrics'**
  String get ui_show_lyrics;

  /// No description provided for @ui_hide_lyrics.
  ///
  /// In en, this message translates to:
  /// **'Hide lyrics'**
  String get ui_hide_lyrics;

  /// No description provided for @ui_sound_effects_speed.
  ///
  /// In en, this message translates to:
  /// **'Sound Effects & Speed'**
  String get ui_sound_effects_speed;

  /// No description provided for @ui_pitch_adjustment.
  ///
  /// In en, this message translates to:
  /// **'Pitch adjustment'**
  String get ui_pitch_adjustment;

  /// No description provided for @ui_restore_default.
  ///
  /// In en, this message translates to:
  /// **'Restore default'**
  String get ui_restore_default;

  /// No description provided for @ui_sound_effects.
  ///
  /// In en, this message translates to:
  /// **'Sound effects'**
  String get ui_sound_effects;

  /// Equalizer presets section title
  ///
  /// In en, this message translates to:
  /// **'EQ Presets'**
  String get eq_presets;

  /// Custom equalizer label
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get eq_custom;

  /// Open system equalizer button
  ///
  /// In en, this message translates to:
  /// **'System Equalizer'**
  String get eq_system;

  /// Message when equalizer cannot be initialized
  ///
  /// In en, this message translates to:
  /// **'Equalizer not available on this device'**
  String get eq_unavailable;

  /// Button to open system equalizer as fallback
  ///
  /// In en, this message translates to:
  /// **'Open System EQ'**
  String get eq_open_system;

  /// Explanation why system EQ is needed
  ///
  /// In en, this message translates to:
  /// **'The built-in player uses libmpv for audio output. To apply EQ effects, please use the System Equalizer which affects all audio output.'**
  String get eq_system_hint;

  /// Instructions for using system EQ with presets
  ///
  /// In en, this message translates to:
  /// **'Select a preset below, then tap \"Open System EQ\" to apply it in the system equalizer.'**
  String get eq_apply_hint;

  /// EQ preset: flat / original sound
  ///
  /// In en, this message translates to:
  /// **'Flat'**
  String get eq_preset_flat;

  /// EQ preset: HD vocal (boosts 1-4kHz)
  ///
  /// In en, this message translates to:
  /// **'HD Vocal'**
  String get eq_preset_vocal;

  /// EQ preset: bass boost
  ///
  /// In en, this message translates to:
  /// **'Bass'**
  String get eq_preset_bass;

  /// EQ preset: live (slight high freq boost)
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get eq_preset_live;

  /// EQ preset: jazz (V-shaped curve)
  ///
  /// In en, this message translates to:
  /// **'Jazz'**
  String get eq_preset_jazz;

  /// No description provided for @ui_playback_queue.
  ///
  /// In en, this message translates to:
  /// **'Playback queue'**
  String get ui_playback_queue;

  /// No description provided for @ui_repeat_off.
  ///
  /// In en, this message translates to:
  /// **'Repeat: Off'**
  String get ui_repeat_off;

  /// No description provided for @ui_repeat_one.
  ///
  /// In en, this message translates to:
  /// **'Repeat: One'**
  String get ui_repeat_one;

  /// No description provided for @ui_repeat_all.
  ///
  /// In en, this message translates to:
  /// **'Repeat: All'**
  String get ui_repeat_all;

  /// No description provided for @ui_shuffle_on.
  ///
  /// In en, this message translates to:
  /// **'Shuffle: On'**
  String get ui_shuffle_on;

  /// No description provided for @ui_play_mode_sequential.
  ///
  /// In en, this message translates to:
  /// **'Sequential'**
  String get ui_play_mode_sequential;

  /// No description provided for @ui_play_mode_list_loop.
  ///
  /// In en, this message translates to:
  /// **'Loop list'**
  String get ui_play_mode_list_loop;

  /// No description provided for @ui_play_mode_single_loop.
  ///
  /// In en, this message translates to:
  /// **'Loop single'**
  String get ui_play_mode_single_loop;

  /// No description provided for @ui_play_mode_shuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get ui_play_mode_shuffle;

  /// No description provided for @ui_lyrics_mode_off.
  ///
  /// In en, this message translates to:
  /// **'Lyrics off'**
  String get ui_lyrics_mode_off;

  /// No description provided for @ui_lyrics_mode_single_line.
  ///
  /// In en, this message translates to:
  /// **'Single-line lyrics'**
  String get ui_lyrics_mode_single_line;

  /// No description provided for @ui_lyrics_mode_multi_line.
  ///
  /// In en, this message translates to:
  /// **'Multi-line lyrics'**
  String get ui_lyrics_mode_multi_line;

  /// No description provided for @ui_lyrics_mode_full_panel.
  ///
  /// In en, this message translates to:
  /// **'Full lyrics panel'**
  String get ui_lyrics_mode_full_panel;

  /// Minutes format for sleep timer options
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String ui_minutes_format(int minutes);

  /// Sleep timer set confirmation
  ///
  /// In en, this message translates to:
  /// **'Sleep timer set for {minutes} minutes.'**
  String ui_sleep_timer_set(int minutes);

  /// No description provided for @ui_enter_minutes.
  ///
  /// In en, this message translates to:
  /// **'Enter minutes'**
  String get ui_enter_minutes;

  /// No description provided for @ui_sleep_timer_end.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer ended, playback paused'**
  String get ui_sleep_timer_end;

  /// No description provided for @ui_close_player.
  ///
  /// In en, this message translates to:
  /// **'Close player'**
  String get ui_close_player;

  /// No description provided for @ui_open_player.
  ///
  /// In en, this message translates to:
  /// **'Open Player'**
  String get ui_open_player;

  /// No description provided for @ui_now_playing.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get ui_now_playing;

  /// No description provided for @ui_resume_playback.
  ///
  /// In en, this message translates to:
  /// **'Resume Playback'**
  String get ui_resume_playback;

  /// No description provided for @ui_single.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get ui_single;

  /// No description provided for @ui_add_remote_path.
  ///
  /// In en, this message translates to:
  /// **'Add Remote Path'**
  String get ui_add_remote_path;

  /// No description provided for @ui_select_remote_server.
  ///
  /// In en, this message translates to:
  /// **'Select Remote Server'**
  String get ui_select_remote_server;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'No saved remote connections'**
  String get ui_no_remote_connections;

  /// No description provided for @ui_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get ui_retry;

  /// No description provided for @ui_media_load_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load media. Please check storage permission and retry'**
  String get ui_media_load_failed;

  /// No description provided for @ui_no_subfolders.
  ///
  /// In en, this message translates to:
  /// **'No subfolders'**
  String get ui_no_subfolders;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'Select This Folder'**
  String get ui_select_this_folder;

  /// No description provided for @ui_downloading_file.
  ///
  /// In en, this message translates to:
  /// **'Downloading: {file}'**
  String ui_downloading_file(String file);

  /// No description provided for @ui_sent.
  ///
  /// In en, this message translates to:
  /// **'Sent: {amount}'**
  String ui_sent(String amount);

  /// Recycle bin restore success message
  ///
  /// In en, this message translates to:
  /// **'Successfully restored {count} item(s)'**
  String ui_recycle_restore_success(int count);

  /// Recycle bin restore failed message
  ///
  /// In en, this message translates to:
  /// **'Error restoring items: {error}'**
  String ui_recycle_restore_failed(String error);

  /// Recycle bin permanent delete confirm dialog title
  ///
  /// In en, this message translates to:
  /// **'Permanently delete?'**
  String get ui_recycle_perm_delete_title;

  /// Recycle bin permanent delete confirm dialog message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete these {count} items? This action cannot be undone.'**
  String ui_recycle_perm_delete_message(int count);

  /// Recycle bin permanent delete success message
  ///
  /// In en, this message translates to:
  /// **'Permanently deleted {count} item(s)'**
  String ui_recycle_perm_delete_success(int count);

  /// Recycle bin permanent delete failed message
  ///
  /// In en, this message translates to:
  /// **'Error deleting items: {error}'**
  String ui_recycle_perm_delete_failed(String error);

  /// Recycle bin empty confirm dialog title
  ///
  /// In en, this message translates to:
  /// **'Empty Recycle Bin?'**
  String get ui_recycle_empty_title;

  /// Recycle bin empty failed message
  ///
  /// In en, this message translates to:
  /// **'Error emptying recycle bin: {error}'**
  String ui_recycle_empty_failed(String error);

  /// Recycle bin selected items count
  ///
  /// In en, this message translates to:
  /// **'{count} Selected'**
  String ui_recycle_selected_count(int count);

  /// Recycle bin item deleted date and size
  ///
  /// In en, this message translates to:
  /// **'Deleted: {date} • {size}'**
  String ui_recycle_deleted_at(String date, String size);

  /// Recycle bin restore action
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get ui_recycle_restore;

  /// Recycle bin empty state hint
  ///
  /// In en, this message translates to:
  /// **'Items you delete when Recycle Bin is enabled will appear here. You can restore them or permanently delete them.'**
  String get ui_recycle_empty_hint;

  /// Recycle bin disabled hint
  ///
  /// In en, this message translates to:
  /// **'Recycle Bin is off. When enabled, deleted files and folders are temporarily stored here so you can restore or permanently delete them anytime.'**
  String get ui_recycle_disabled_hint;

  /// Recycle bin deleted date label
  ///
  /// In en, this message translates to:
  /// **'Deleted Date'**
  String get ui_recycle_deleted_date;

  /// Recycle bin item type label
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get ui_recycle_type;

  /// Recycle bin file type
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get ui_recycle_file;

  /// Database reader browse data tab
  ///
  /// In en, this message translates to:
  /// **'Browse Data'**
  String get ui_db_browse_data;

  /// Database reader table schema tab
  ///
  /// In en, this message translates to:
  /// **'Table Schema'**
  String get ui_db_table_schema;

  /// Database reader SQL console tab
  ///
  /// In en, this message translates to:
  /// **'SQL Console'**
  String get ui_db_sql_console;

  /// Database reader CSV export success message
  ///
  /// In en, this message translates to:
  /// **'Successfully exported to {fileName}'**
  String ui_db_export_success(String fileName);

  /// Database reader CSV export failed message
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String ui_db_export_failed(String error);

  /// Database reader export CSV tooltip
  ///
  /// In en, this message translates to:
  /// **'Export Table to CSV'**
  String get ui_db_export_csv;

  /// Database reader primary key label
  ///
  /// In en, this message translates to:
  /// **'PK'**
  String get ui_db_primary_key;

  /// Database reader not null label
  ///
  /// In en, this message translates to:
  /// **'NOT NULL'**
  String get ui_db_not_null;

  /// Database reader column type label
  ///
  /// In en, this message translates to:
  /// **'Type: {type}'**
  String ui_db_type(String type);

  /// Database reader column default value label
  ///
  /// In en, this message translates to:
  /// **'Default: {value}'**
  String ui_db_default(String value);

  /// Database reader execute query button
  ///
  /// In en, this message translates to:
  /// **'Execute Query'**
  String get ui_db_execute_query;

  /// Database reader SQL query hint text
  ///
  /// In en, this message translates to:
  /// **'Enter SELECT query here...'**
  String get ui_db_enter_query;

  /// Database reader pagination range text
  ///
  /// In en, this message translates to:
  /// **'Showing {start} - {end}'**
  String ui_db_showing_range(int start, int end);

  /// Database reader query result row count
  ///
  /// In en, this message translates to:
  /// **'Query returned {count} rows'**
  String ui_db_query_returned(int count);

  /// App Manager installed user apps tab
  ///
  /// In en, this message translates to:
  /// **'Installed User Apps'**
  String get ui_app_installed_user_apps;

  /// App Manager system packages tab
  ///
  /// In en, this message translates to:
  /// **'System Packages'**
  String get ui_app_system_packages;

  /// App Manager backup APKs tab
  ///
  /// In en, this message translates to:
  /// **'Backed Up APKs'**
  String get ui_app_backup_apk;

  /// App Manager precise storage calculation title
  ///
  /// In en, this message translates to:
  /// **'Precise Storage Calculation'**
  String get ui_app_precise_storage;

  /// App Manager grant usage access button
  ///
  /// In en, this message translates to:
  /// **'Grant Usage Access'**
  String get ui_app_grant_usage_access;

  /// App Manager usage access permission description
  ///
  /// In en, this message translates to:
  /// **'To see exact app storage sizes (APK + data + cache) instead of just the raw installer size, please enable the Usage Access permission for Z3nF113 in System Settings.'**
  String get ui_app_usage_access_description;

  /// Open APK backup folder after backup success
  ///
  /// In en, this message translates to:
  /// **'Open Backup Folder'**
  String get ui_backup_apk_open_folder;

  /// Backup success message showing the file path, asking if user wants to open the folder
  ///
  /// In en, this message translates to:
  /// **'Successfully backed up to {path}. Open the folder?'**
  String ui_backup_apk_success_with_path(String path);

  /// Open button label
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get ui_backup_apk_open;

  /// Successfully cleared remote cache
  ///
  /// In en, this message translates to:
  /// **'Remote cache cleared.'**
  String get ui_clear_remote_cache_success;

  /// Failed to clear remote cache
  ///
  /// In en, this message translates to:
  /// **'Failed to clear remote cache.'**
  String get ui_clear_remote_cache_failed;

  /// Open app system settings / details page
  ///
  /// In en, this message translates to:
  /// **'System Settings / Details'**
  String get ui_app_system_settings;

  /// Restore / install APK from backup
  ///
  /// In en, this message translates to:
  /// **'Restore / Install App'**
  String get ui_app_restore_install;

  /// Size label in app info header
  ///
  /// In en, this message translates to:
  /// **'Size:'**
  String get ui_app_size_label;

  /// Install date label in app info header
  ///
  /// In en, this message translates to:
  /// **'Installed:'**
  String get ui_app_installed_label;

  /// Backup date label in backup info header
  ///
  /// In en, this message translates to:
  /// **'Backup Date:'**
  String get ui_app_backup_date_label;

  /// Progress message during batch APK backup
  ///
  /// In en, this message translates to:
  /// **'Backing up selected apps...'**
  String get ui_batch_backup_progress;

  /// Success message after batch APK backup
  ///
  /// In en, this message translates to:
  /// **'Successfully backed up {count} app(s) to Z3nF113/Backups/Apps/'**
  String ui_batch_backup_success(int count);

  /// Error message after batch APK backup
  ///
  /// In en, this message translates to:
  /// **'Some apps failed to back up: {error}'**
  String ui_batch_backup_failed(String error);

  /// App Manager search backup hint
  ///
  /// In en, this message translates to:
  /// **'Search backups...'**
  String get ui_app_search_backup;

  /// App Manager sort by install date option
  ///
  /// In en, this message translates to:
  /// **'Sort by Install Date'**
  String get ui_app_sort_by_install_date;

  /// App Manager no backup found empty state title
  ///
  /// In en, this message translates to:
  /// **'No Backups Found'**
  String get ui_app_no_backup_found;

  /// Backup list empty state subtitle
  ///
  /// In en, this message translates to:
  /// **'A list of your backed up APK and APKS files will show here.'**
  String get ui_app_backup_empty_subtitle;

  /// Backup list search empty state subtitle
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find any backups matching \"{query}\"'**
  String ui_app_backup_search_not_found(String query);

  /// Backup item size and date label
  ///
  /// In en, this message translates to:
  /// **'Size: {size} • Backup Date: {date}'**
  String ui_app_backup_size_date(String size, String date);

  /// App Manager split APK (APKS) label
  ///
  /// In en, this message translates to:
  /// **'Split APK (APKS)'**
  String get ui_app_split_apk;

  /// App Manager single APK label
  ///
  /// In en, this message translates to:
  /// **'Single APK'**
  String get ui_app_single_apk;

  /// Desktop lyric floating window toggle in audio player more menu
  ///
  /// In en, this message translates to:
  /// **'Desktop Lyric'**
  String get ui_desktop_lyric;

  /// Auto-download lyrics switch in lyric settings page
  ///
  /// In en, this message translates to:
  /// **'Auto-download Lyrics'**
  String get ui_auto_download_lyrics;

  /// Subtitle of the auto-download lyrics switch
  ///
  /// In en, this message translates to:
  /// **'Search online automatically when no local lyrics are found, preferring word-by-word lyrics'**
  String get ui_auto_download_lyrics_desc;

  /// SnackBar shown when lyrics were downloaded automatically
  ///
  /// In en, this message translates to:
  /// **'Lyrics downloaded automatically'**
  String get ui_lyrics_auto_downloaded;

  /// Shown when overlay permission is denied while enabling desktop lyric
  ///
  /// In en, this message translates to:
  /// **'Overlay permission is required to show desktop lyrics. Please grant it in Settings and retry.'**
  String get msg_overlay_permission_required;

  /// Shown when notification permission is denied while enabling background playback
  ///
  /// In en, this message translates to:
  /// **'Notification permission is required to show the playback control panel. Open Settings to grant it?'**
  String get msg_notification_permission_denied;

  /// Action button on the SnackBar to open app settings when notification permission is denied
  ///
  /// In en, this message translates to:
  /// **'Go to settings'**
  String get msg_open_settings;

  /// Shown when notification permission is detected as not granted after enabling background playback
  ///
  /// In en, this message translates to:
  /// **'Notification permission is not granted, so the playback control notification cannot be shown. Please enable notification permission in Settings.'**
  String get msg_notification_not_granted;

  /// Shown when notification fails to appear despite permission being granted, typically due to ROM restrictions
  ///
  /// In en, this message translates to:
  /// **'The notification is not showing. The notification channel may be disabled or battery optimization is restricting background execution. Please check notification permission and battery optimization settings.'**
  String get msg_notification_blocked_hint;

  /// Shown when AudioService.init fails - the background playback service cannot be registered with the OS
  ///
  /// In en, this message translates to:
  /// **'The background playback service failed to initialize, so the notification control buttons cannot be shown. Please try restarting the app; if the issue persists, clear app data in system settings and reopen.'**
  String get msg_audio_service_init_failed;

  /// Shown when the notification channel is disabled by the user or system
  ///
  /// In en, this message translates to:
  /// **'The notification channel is disabled. Go to Settings → App management → Z3nF113 → Notifications, find the \"Z3nF113 Audio Player\" channel and enable it.'**
  String get msg_notification_channel_disabled;

  /// Button label to search lyrics online for the current song
  ///
  /// In en, this message translates to:
  /// **'Search Online for Lyrics'**
  String get ui_search_lyrics_online;

  /// Dialog message shown while searching lyrics online
  ///
  /// In en, this message translates to:
  /// **'Searching for lyrics...'**
  String get ui_lyrics_searching;

  /// SnackBar message when enhanced lyrics with word timestamps are downloaded
  ///
  /// In en, this message translates to:
  /// **'Enhanced lyrics downloaded! Word-by-word display is ready.'**
  String get ui_lyrics_download_success_enhanced;

  /// SnackBar message when plain lyrics are downloaded
  ///
  /// In en, this message translates to:
  /// **'Lyrics downloaded successfully'**
  String get ui_lyrics_download_success;

  /// SnackBar message when online lyric search returns no results
  ///
  /// In en, this message translates to:
  /// **'No matching lyrics found. Try adjusting the song info and retry.'**
  String get ui_lyrics_not_found_online;

  /// Setting row title for choosing the preferred online lyric search source
  ///
  /// In en, this message translates to:
  /// **'Lyric Search Source'**
  String get ui_lyric_search_source;

  /// Auto mode: try preferred source first, then fall back to the others in order
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get ui_lyric_source_auto;

  /// QQ Music lyric source name
  ///
  /// In en, this message translates to:
  /// **'QQ Music'**
  String get ui_lyric_source_qq;

  /// Kugou lyric source name
  ///
  /// In en, this message translates to:
  /// **'Kugou'**
  String get ui_lyric_source_kugou;

  /// LRCLIB lyric source name
  ///
  /// In en, this message translates to:
  /// **'LRCLIB'**
  String get ui_lyric_source_lrclib;

  /// Badge on a search result whose source provides word-by-word (enhanced) lyrics
  ///
  /// In en, this message translates to:
  /// **'Word'**
  String get ui_lyric_enhanced_tag;

  /// Badge on a search result whose source provides line-by-line (plain) lyrics
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get ui_lyric_plain_tag;

  /// Shown in the lyric search dialog after every configured source returned no results
  ///
  /// In en, this message translates to:
  /// **'No lyrics found in any source'**
  String get ui_lyric_no_result_all_sources;

  /// Label for song title input field in lyric search dialog
  ///
  /// In en, this message translates to:
  /// **'Song Title'**
  String get ui_lyric_search_song_title;

  /// Label for artist input field in lyric search dialog
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get ui_lyric_search_artist;

  /// Rotate video clockwise in video player
  ///
  /// In en, this message translates to:
  /// **'Rotate Video'**
  String get msg_rotate_video;

  /// Video aspect ratio mode: fit to screen
  ///
  /// In en, this message translates to:
  /// **'Original Aspect Ratio'**
  String get msg_aspect_fit;

  /// Video aspect ratio mode: stretch to fill
  ///
  /// In en, this message translates to:
  /// **'Stretch Fill'**
  String get msg_aspect_fill;

  /// Video aspect ratio mode: centered original size
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get msg_aspect_center;

  /// Video aspect ratio mode: 16:9
  ///
  /// In en, this message translates to:
  /// **'16:9'**
  String get msg_aspect_16_9;

  /// Video aspect ratio mode: 4:3
  ///
  /// In en, this message translates to:
  /// **'4:3'**
  String get msg_aspect_4_3;

  /// Video aspect ratio mode: custom
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get msg_aspect_custom;

  /// Video aspect ratio mode: fill screen (crop, no black bars)
  ///
  /// In en, this message translates to:
  /// **'Fill Screen'**
  String get msg_aspect_fill_screen;

  /// Video player menu item for custom aspect ratio
  ///
  /// In en, this message translates to:
  /// **'Custom Aspect Ratio'**
  String get msg_custom_aspect_ratio;

  /// No description provided for @drawer_tools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get drawer_tools;

  /// No description provided for @open_with_native.
  ///
  /// In en, this message translates to:
  /// **'Open with this app'**
  String get open_with_native;

  /// No description provided for @open_with_external.
  ///
  /// In en, this message translates to:
  /// **'Open with external app'**
  String get open_with_external;

  /// No description provided for @open_once.
  ///
  /// In en, this message translates to:
  /// **'Just once'**
  String get open_once;

  /// No description provided for @open_always.
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get open_always;

  /// No description provided for @video_reset_zoom.
  ///
  /// In en, this message translates to:
  /// **'Reset Zoom'**
  String get video_reset_zoom;

  /// No description provided for @gesture_settings.
  ///
  /// In en, this message translates to:
  /// **'Gesture Settings'**
  String get gesture_settings;

  /// No description provided for @long_press_speed.
  ///
  /// In en, this message translates to:
  /// **'Long-press Speed'**
  String get long_press_speed;

  /// No description provided for @vertical_sides.
  ///
  /// In en, this message translates to:
  /// **'Vertical Swipe'**
  String get vertical_sides;

  /// No description provided for @brightness_on_left.
  ///
  /// In en, this message translates to:
  /// **'Left: Brightness, Right: Volume'**
  String get brightness_on_left;

  /// No description provided for @volume_on_left.
  ///
  /// In en, this message translates to:
  /// **'Left: Volume, Right: Brightness'**
  String get volume_on_left;

  /// No description provided for @pick_file_type.
  ///
  /// In en, this message translates to:
  /// **'Select file type'**
  String get pick_file_type;

  /// No description provided for @file_type_text.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get file_type_text;

  /// No description provided for @file_type_audio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get file_type_audio;

  /// No description provided for @file_type_video.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get file_type_video;

  /// No description provided for @file_type_image.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get file_type_image;

  /// No description provided for @file_type_text_desc.
  ///
  /// In en, this message translates to:
  /// **'Open as text'**
  String get file_type_text_desc;

  /// No description provided for @file_type_audio_desc.
  ///
  /// In en, this message translates to:
  /// **'Play as audio'**
  String get file_type_audio_desc;

  /// No description provided for @file_type_video_desc.
  ///
  /// In en, this message translates to:
  /// **'Play as video'**
  String get file_type_video_desc;

  /// No description provided for @file_type_image_desc.
  ///
  /// In en, this message translates to:
  /// **'View as image'**
  String get file_type_image_desc;

  /// No description provided for @drawer_edit_connection.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get drawer_edit_connection;

  /// No description provided for @cat_system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get cat_system;

  /// No description provided for @cat_backup_restore.
  ///
  /// In en, this message translates to:
  /// **'Backup / Restore'**
  String get cat_backup_restore;

  /// No description provided for @cat_backup_restore_desc.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get cat_backup_restore_desc;

  /// No description provided for @cat_storage_volume.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get cat_storage_volume;

  /// No description provided for @ui_columns_per_row.
  ///
  /// In en, this message translates to:
  /// **'Columns per row'**
  String get ui_columns_per_row;

  /// No description provided for @ui_category_card_style.
  ///
  /// In en, this message translates to:
  /// **'Category card style'**
  String get ui_category_card_style;

  /// No description provided for @ui_category_card_style_filled.
  ///
  /// In en, this message translates to:
  /// **'Border'**
  String get ui_category_card_style_filled;

  /// No description provided for @ui_category_card_style_minimal.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get ui_category_card_style_minimal;

  /// No description provided for @ui_category_card_style_list.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get ui_category_card_style_list;

  /// No description provided for @ui_2columns.
  ///
  /// In en, this message translates to:
  /// **'2 Columns'**
  String get ui_2columns;

  /// No description provided for @ui_3columns.
  ///
  /// In en, this message translates to:
  /// **'3 Columns'**
  String get ui_3columns;

  /// No description provided for @ui_4columns.
  ///
  /// In en, this message translates to:
  /// **'4 Columns'**
  String get ui_4columns;

  /// No description provided for @ui_show_custom_entry.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get ui_show_custom_entry;

  /// Right side menu header title
  ///
  /// In en, this message translates to:
  /// **'Common Features'**
  String get msge8b8e9b3;

  /// Right side menu header subtitle
  ///
  /// In en, this message translates to:
  /// **'Quick access to common functions'**
  String get msg04b7de53;

  /// No description provided for @prop_read.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get prop_read;

  /// No description provided for @prop_write.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get prop_write;

  /// No description provided for @prop_folder_directory.
  ///
  /// In en, this message translates to:
  /// **'Folder / Directory'**
  String get prop_folder_directory;

  /// No description provided for @prop_file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get prop_file;

  /// No description provided for @prop_contains_format.
  ///
  /// In en, this message translates to:
  /// **'{folderCount} subfolder(s), {fileCount} file(s)'**
  String prop_contains_format(int folderCount, int fileCount);

  /// No description provided for @prop_bytes.
  ///
  /// In en, this message translates to:
  /// **'bytes'**
  String get prop_bytes;

  /// No description provided for @prop_items_selected.
  ///
  /// In en, this message translates to:
  /// **'{count} items selected'**
  String prop_items_selected(int count);

  /// No description provided for @prop_items_summary.
  ///
  /// In en, this message translates to:
  /// **'{count} items ({folderCount} folder(s), {fileCount} file(s))'**
  String prop_items_summary(int count, int folderCount, int fileCount);

  /// Button to compute file MD5/SHA-256 on demand
  ///
  /// In en, this message translates to:
  /// **'Calculate Hash'**
  String get prop_calc_hash;

  /// MD5 hash label
  ///
  /// In en, this message translates to:
  /// **'MD5'**
  String get prop_md5;

  /// SHA-256 hash label
  ///
  /// In en, this message translates to:
  /// **'SHA-256'**
  String get prop_sha256;

  /// Hash computation in progress
  ///
  /// In en, this message translates to:
  /// **'Computing hash…'**
  String get prop_hashing;

  /// Hash computation failed
  ///
  /// In en, this message translates to:
  /// **'Hash calculation failed'**
  String get prop_hash_failed;

  /// Tab label for checksum/hash verification
  ///
  /// In en, this message translates to:
  /// **'Checksum'**
  String get prop_tab_checksum;

  /// SHA-1 hash label
  ///
  /// In en, this message translates to:
  /// **'SHA-1'**
  String get prop_sha1;

  /// Note that hashes are computed locally on device
  ///
  /// In en, this message translates to:
  /// **'Hashes are computed locally on your device. Nothing is uploaded.'**
  String get prop_checksum_note;

  /// Hint for pasting an official hash to compare
  ///
  /// In en, this message translates to:
  /// **'Paste the official hash to compare'**
  String get prop_verify_hint;

  /// Result when the pasted hash matches the computed hash
  ///
  /// In en, this message translates to:
  /// **'Match — the file is intact'**
  String get prop_verify_match;

  /// Result when the pasted hash does not match the computed hash
  ///
  /// In en, this message translates to:
  /// **'No match — the file may be damaged or altered'**
  String get prop_verify_mismatch;

  /// Result when the pasted text is not a recognized hash format
  ///
  /// In en, this message translates to:
  /// **'Unrecognized hash format (expected 32 / 40 / 64 hex characters)'**
  String get prop_verify_unknown;

  /// Add subtitle option in video player more menu
  ///
  /// In en, this message translates to:
  /// **'Add Subtitle'**
  String get msg_add_subtitle;

  /// Subtitles menu item in video player more menu
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get msg_subtitle_menu;

  /// Subtitle font size label in subtitle settings
  ///
  /// In en, this message translates to:
  /// **'Subtitle Size'**
  String get msg_subtitle_size;

  /// Subtitle vertical position label in subtitle settings
  ///
  /// In en, this message translates to:
  /// **'Subtitle Position'**
  String get msg_subtitle_position;

  /// Top label for subtitle position slider
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get msg_subtitle_pos_top;

  /// Bottom label for subtitle position slider
  ///
  /// In en, this message translates to:
  /// **'Bottom'**
  String get msg_subtitle_pos_bottom;

  /// Toggle to remove subtitle background transparent layer
  ///
  /// In en, this message translates to:
  /// **'Remove Subtitle Background'**
  String get msg_subtitle_no_background;

  /// Auto clean cache setting title
  ///
  /// In en, this message translates to:
  /// **'Auto Clean Cache'**
  String get msg_auto_clean_cache;

  /// Hint text for auto clean cache setting
  ///
  /// In en, this message translates to:
  /// **'Tap to set auto clean interval'**
  String get msg_auto_clean_cache_hint;

  /// Hint text in the duration picker bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Slide to select auto clean interval'**
  String get msg_auto_clean_cache_picker_hint;

  /// Day unit label in cache clean duration picker
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get msg_cache_clean_unit_day;

  /// Hour unit label in cache clean duration picker
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get msg_cache_clean_unit_hour;

  /// Minute unit label in cache clean duration picker
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get msg_cache_clean_unit_minute;

  /// Confirm button in cache clean duration picker
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get msg_cache_clean_confirm;

  /// Top title of quick actions page
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get msg_quick_actions;

  /// Hardware decoding badge in video player header
  ///
  /// In en, this message translates to:
  /// **'HW'**
  String get msg_hwdec;

  /// Software decoding badge in video player header
  ///
  /// In en, this message translates to:
  /// **'SW'**
  String get msg_swdec;

  /// Tooltip to toggle hardware/software decoding in video player
  ///
  /// In en, this message translates to:
  /// **'Toggle hardware/software decoding'**
  String get msg_toggle_decode;

  /// Tooltip to turn on subtitles in video player
  ///
  /// In en, this message translates to:
  /// **'Turn on subtitles'**
  String get msg_subtitle_on;

  /// Tooltip to turn off subtitles in video player
  ///
  /// In en, this message translates to:
  /// **'Turn off subtitles'**
  String get msg_subtitle_off;

  /// Tooltip when no subtitle is loaded in video player
  ///
  /// In en, this message translates to:
  /// **'No subtitle'**
  String get msg_no_subtitle;

  /// Audio track selection in video player
  ///
  /// In en, this message translates to:
  /// **'Audio Track'**
  String get msg_audio_track;

  /// Embedded subtitle track selection in video player
  ///
  /// In en, this message translates to:
  /// **'Subtitle Track'**
  String get msg_subtitle_track;

  /// Message when no audio tracks available in video player
  ///
  /// In en, this message translates to:
  /// **'No Audio Tracks'**
  String get msg_no_audio_track;

  /// Message when no subtitle tracks available in video player
  ///
  /// In en, this message translates to:
  /// **'No Subtitle Tracks'**
  String get msg_no_subtitle_track;

  /// Playlist button tooltip in video player
  ///
  /// In en, this message translates to:
  /// **'Playlist'**
  String get msg_playlist;

  /// Message when no playlist available in video player
  ///
  /// In en, this message translates to:
  /// **'No playlist'**
  String get msg_no_playlist;

  /// Text on lock button in video player
  ///
  /// In en, this message translates to:
  /// **'Slide / Tap to Unlock'**
  String get msg_slide_to_unlock;

  /// Short unit for seconds in seek indicator (e.g. 10s)
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get msg_seconds_short;

  /// Long press speed badge text in video player
  ///
  /// In en, this message translates to:
  /// **'Speed 2.0x'**
  String get msg_speed_2x;

  /// Button to disable a category in quick categories grid context menu
  ///
  /// In en, this message translates to:
  /// **'Disable Category'**
  String get ui_close_category;

  /// Button to enable a category in quick categories grid context menu
  ///
  /// In en, this message translates to:
  /// **'Enable Category'**
  String get ui_open_category;

  /// Menu item to configure custom scan paths for media categories
  ///
  /// In en, this message translates to:
  /// **'Custom Scan Paths'**
  String get msg_custom_scan_paths;

  /// No description provided for @notification_web_share_local_title.
  ///
  /// In en, this message translates to:
  /// **'Z3nF113 Local Web Share'**
  String get notification_web_share_local_title;

  /// No description provided for @notification_web_share_internet_title.
  ///
  /// In en, this message translates to:
  /// **'Z3nF113 Internet Web Share'**
  String get notification_web_share_internet_title;

  /// No description provided for @notification_web_share_running.
  ///
  /// In en, this message translates to:
  /// **'Running at {url}'**
  String notification_web_share_running(Object url);

  /// No description provided for @notification_ftp_title.
  ///
  /// In en, this message translates to:
  /// **'Z3nF113 FTP Server'**
  String get notification_ftp_title;

  /// No description provided for @notification_ftp_running.
  ///
  /// In en, this message translates to:
  /// **'Running at ftp://{ip}:{port}'**
  String notification_ftp_running(Object ip, Object port);

  /// ui\screens\about_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Download Links'**
  String get ui_download_links;

  /// No description provided for @msg_editor_lines.
  ///
  /// In en, this message translates to:
  /// **'lines'**
  String get msg_editor_lines;

  /// No description provided for @msg_editor_modified.
  ///
  /// In en, this message translates to:
  /// **'Modified'**
  String get msg_editor_modified;

  /// No description provided for @go_to_path.
  ///
  /// In en, this message translates to:
  /// **'Go to path'**
  String get go_to_path;

  /// No description provided for @copy_path.
  ///
  /// In en, this message translates to:
  /// **'Copy path'**
  String get copy_path;

  /// No description provided for @enter_path_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter absolute path...'**
  String get enter_path_hint;

  /// No description provided for @breadcrumb_context_title.
  ///
  /// In en, this message translates to:
  /// **'Breadcrumb Options'**
  String get breadcrumb_context_title;

  /// Hint shown when a track has no lyrics (instrumental).
  ///
  /// In en, this message translates to:
  /// **'This track has no lyrics, enjoy the music.'**
  String get ui_instrumental_track_hint;

  /// ui\screensbout_screen.dart
  ///
  /// In en, this message translates to:
  /// **'✨ New Features'**
  String get changelog_section_new;

  /// ui\screensbout_screen.dart
  ///
  /// In en, this message translates to:
  /// **'🔧 Optimizations'**
  String get changelog_section_optimizations;

  /// ui\screensbout_screen.dart
  ///
  /// In en, this message translates to:
  /// **'🐛 Bug Fixes'**
  String get changelog_section_fixes;

  /// ui\screensbout_screen.dart
  ///
  /// In en, this message translates to:
  /// **'⚠️ Known Issues'**
  String get changelog_section_known_issues;

  /// Changelog entry for v1.1.27
  ///
  /// In en, this message translates to:
  /// **'Favorites: added a \'+\' button to manually add custom paths/names as favorites, grouped by category.'**
  String get changelog_v1127_new_1;

  /// Changelog entry for v1.1.27
  ///
  /// In en, this message translates to:
  /// **'Favorites: favorites items can now be edited (name/path/group); groups support collapse/expand with persistence.'**
  String get changelog_v1127_new_2;

  /// Changelog entry for v1.1.27
  ///
  /// In en, this message translates to:
  /// **'Favorites: all add-to-favorites entry points (three-dot menu / long-press / top \'+\' button) can now choose a group; long-press a group to rename/delete, long-press an item to edit/delete.'**
  String get changelog_v1127_new_3;

  /// Changelog entry for v1.1.27
  ///
  /// In en, this message translates to:
  /// **'Systematically fixed UI lag on Android 15/16 (rendering-layer Impeller fallback avoidance + IO layer + decode-layer, three-dimensional optimization).'**
  String get changelog_v1127_opt_1;

  /// Changelog entry for v1.1.27
  ///
  /// In en, this message translates to:
  /// **'Fixed the selection mode \'Favorite\' action not showing the group picker.'**
  String get changelog_v1127_fix_1;

  /// Changelog entry for v1.1.27
  ///
  /// In en, this message translates to:
  /// **'SMB / FTP / SFTP remote video playback may still stutter in some scenarios; optimization is ongoing.'**
  String get changelog_v1127_known_1;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Batch Rename'**
  String get batch_rename_title;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Configuring {count} items'**
  String batch_rename_subtitle(Object count);

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'(Empty)'**
  String get batch_rename_empty_preview;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Filename without extension ({n})'**
  String batch_rename_tooltip_basename(Object n);

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Extension with dot ({de})'**
  String batch_rename_tooltip_ext_with_dot(Object de);

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Extension without dot ({e})'**
  String batch_rename_tooltip_ext_no_dot(Object e);

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Full filename with extension ({N})'**
  String batch_rename_tooltip_full_name(Object N);

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'e.g.: Image_#'**
  String get batch_rename_hint_pattern;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'txt'**
  String get batch_rename_hint_extension;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Padding'**
  String get batch_rename_label_padding;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'e.g.: 3'**
  String get batch_rename_hint_padding;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'e.g.: 1'**
  String get batch_rename_hint_start;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Search term'**
  String get batch_rename_hint_find;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Fewer options'**
  String get batch_rename_label_fewer_options;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get batch_rename_btn_preview;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get batch_rename_btn_cancel;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get batch_rename_btn_confirm;

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Viewing {count} items'**
  String batch_rename_preview_subtitle(Object count);

  /// ui\widgets\batch_rename_dialog.dart
  ///
  /// In en, this message translates to:
  /// **'Apply Changes'**
  String get batch_rename_btn_apply;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Quick Performance Presets'**
  String get msg_pdf_quick_presets;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Smooth Mode'**
  String get msg_pdf_smooth_mode;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Detail Tuning Options'**
  String get msg_pdf_detail_tuning;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This PDF is large'**
  String get msg_pdf_large_title;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The file is about {size}. The built-in viewer has to parse the whole document and may be flagged as \"not responding\". Opening it with another app is recommended.'**
  String msg_pdf_large_body(Object size);

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Try the built-in viewer anyway'**
  String get msg_pdf_large_try_inline;

  /// No description provided for @msg_pdf_large_render_failed.
  ///
  /// In en, this message translates to:
  /// **'Built-in rendering unavailable, open with another app'**
  String get msg_pdf_large_render_failed;

  /// No description provided for @msg_pdf_large_empty.
  ///
  /// In en, this message translates to:
  /// **'This PDF has no readable pages'**
  String get msg_pdf_large_empty;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Single page (swipe page by page)'**
  String get msg_pdf_single_page_scroll;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Horizontal (swipe left to right)'**
  String get msg_pdf_horizontal_scroll;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Continuous'**
  String get msg_pdf_continuous;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get msg_pdf_single_page;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Vertical'**
  String get msg_pdf_vertical;

  /// ui\screens\document_viewer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Horizontal'**
  String get msg_pdf_horizontal;

  /// v1.1.25 changelog entry
  ///
  /// In en, this message translates to:
  /// **'The audio player\'s lyrics button now cycles through four states, and shuffle is merged into the playback-mode button.'**
  String get changelog_v1125_new_1;

  /// v1.1.25 changelog entry
  ///
  /// In en, this message translates to:
  /// **'Optimized media scan scheduling at startup (concurrency and throttling) to mitigate the app freezing a few seconds after launch on some devices.'**
  String get changelog_v1125_opt_1;

  /// v1.1.25 changelog entry
  ///
  /// In en, this message translates to:
  /// **'The \"Network\" category now shows the number of saved servers in real time.'**
  String get changelog_v1125_opt_2;

  /// v1.1.25 changelog entry
  ///
  /// In en, this message translates to:
  /// **'Localized the item-count text on category pages and the \"Select Storage Drive\" title.'**
  String get changelog_v1125_opt_3;

  /// v1.1.25 changelog entry
  ///
  /// In en, this message translates to:
  /// **'Fixed the \"All files access\" permission prompt not reappearing after clearing app data, which then caused crashes when opening audio files.'**
  String get changelog_v1125_fix_1;

  /// v1.1.25 changelog entry
  ///
  /// In en, this message translates to:
  /// **'Fixed the notification media control card not showing on Android 13+ and Android 11 (create the notification channel earlier and branch playback-state logic by system version).'**
  String get changelog_v1125_fix_2;

  /// v1.1.25 changelog entry
  ///
  /// In en, this message translates to:
  /// **'Fixed selected items in the category grid view not being deselectable with another tap.'**
  String get changelog_v1125_fix_3;

  /// v1.1.25 changelog entry
  ///
  /// In en, this message translates to:
  /// **'Improved SMB / FTP / SFTP remote video streaming stability; fixed the video freezing a few seconds into playback and eventually crashing the app.'**
  String get changelog_v1125_fix_4;

  /// v1.1.25 changelog entry
  ///
  /// In en, this message translates to:
  /// **'SMB / FTP / SFTP remote video playback may still stutter in some scenarios; optimization is ongoing.'**
  String get changelog_v1125_known_1;

  /// v1.1.26 changelog entry
  ///
  /// In en, this message translates to:
  /// **'SMB download acceleration: removed double-buffer prefetch and switched to single-threaded sequential read/write, greatly improving large-file transfer speed.'**
  String get changelog_v1126_opt_1;

  /// v1.1.26 changelog entry
  ///
  /// In en, this message translates to:
  /// **'Removed the backup icon set, significantly reducing the app (APK) install size.'**
  String get changelog_v1126_opt_2;

  /// v1.1.26 changelog entry
  ///
  /// In en, this message translates to:
  /// **'Polished details: the \'Network\' drawer list\'s three-dot button is now right-aligned, and quick-action page titles wrap automatically.'**
  String get changelog_v1126_opt_3;

  /// v1.1.26 changelog entry
  ///
  /// In en, this message translates to:
  /// **'Fixed FTP download speed being wrongly capped at 30-40 MB/s (caused by an overly small write-flush interval).'**
  String get changelog_v1126_fix_1;

  /// v1.1.26 changelog entry
  ///
  /// In en, this message translates to:
  /// **'Fixed three remote-client issues (SMB/FTP/SFTP): transfer cancellation, list stuttering, and page refresh.'**
  String get changelog_v1126_fix_2;

  /// v1.1.26 changelog entry
  ///
  /// In en, this message translates to:
  /// **'Fixed anomalies caused by leftover openlist references.'**
  String get changelog_v1126_fix_3;

  /// v1.1.26 changelog entry
  ///
  /// In en, this message translates to:
  /// **'SMB / FTP / SFTP remote video playback may still stutter in some scenarios; optimization is ongoing.'**
  String get changelog_v1126_known_1;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'Custom backup path'**
  String get ui_select_backup_path;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get ui_backup_path_local;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get ui_backup_path_remote;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'Select Remote Connection'**
  String get ui_select_remote_connection;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'No backup files'**
  String get ui_no_backup_files;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'Please select a backup file to restore'**
  String get ui_please_select_backup_file;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'Restart Required'**
  String get ui_restore_restart_title;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'Some settings require a restart to take effect. Restart the app now?'**
  String get ui_restore_restart_message;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get ui_restart;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get ui_later;

  /// Backup & restore settings screen
  ///
  /// In en, this message translates to:
  /// **'Parent Directory'**
  String get ui_parent_directory;

  /// Progress dialog title for compression
  ///
  /// In en, this message translates to:
  /// **'Compressing'**
  String get ui_compress_progress;

  /// Progress dialog title for extraction
  ///
  /// In en, this message translates to:
  /// **'Extracting'**
  String get ui_extract_progress;

  /// Progress dialog speed label
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get ui_speed;

  /// Progress dialog file size label
  ///
  /// In en, this message translates to:
  /// **'File Size'**
  String get ui_file_size;

  /// No description provided for @changelog_v1128_new_1.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions page adds a single/dual-window toggle, synced with Settings → File Browser → Split Screen'**
  String get changelog_v1128_new_1;

  /// No description provided for @changelog_v1128_new_2.
  ///
  /// In en, this message translates to:
  /// **'Sort & filter options support multi-select category filtering (images/videos/audio/docs/archives/packages/others, combinable) with a remember-filter option'**
  String get changelog_v1128_new_2;

  /// No description provided for @changelog_v1128_new_3.
  ///
  /// In en, this message translates to:
  /// **'Categories page adds a Backup/Restore shortcut, enabled by default'**
  String get changelog_v1128_new_3;

  /// No description provided for @changelog_v1128_new_4.
  ///
  /// In en, this message translates to:
  /// **'Remote files and folders now show a cloud badge; added a \'Show remote cloud badge\' toggle'**
  String get changelog_v1128_new_4;

  /// No description provided for @changelog_v1128_opt_1.
  ///
  /// In en, this message translates to:
  /// **'Compressing large or many files no longer crashes or freezes: switched to streaming compress/extract with ~1MB resident memory, plus memory-threshold guard and split/merge volumes'**
  String get changelog_v1128_opt_1;

  /// No description provided for @changelog_v1128_opt_2.
  ///
  /// In en, this message translates to:
  /// **'Smoother remote video playback (SMB/FTP/SFTP), eliminating stuttering'**
  String get changelog_v1128_opt_2;

  /// No description provided for @changelog_v1128_opt_3.
  ///
  /// In en, this message translates to:
  /// **'In dual-window mode, sorting, size/spacing and category filter now apply to both panes'**
  String get changelog_v1128_opt_3;

  /// No description provided for @changelog_v1128_opt_4.
  ///
  /// In en, this message translates to:
  /// **'Category icons unified to the app theme color; each category shows its storage usage size'**
  String get changelog_v1128_opt_4;

  /// No description provided for @changelog_v1128_opt_5.
  ///
  /// In en, this message translates to:
  /// **'Global search now starts from the current folder (falls back to global search at storage root)'**
  String get changelog_v1128_opt_5;

  /// No description provided for @changelog_v1128_fix_1.
  ///
  /// In en, this message translates to:
  /// **'Fixed the filter persisting after \'Remember filter\' is turned off'**
  String get changelog_v1128_fix_1;

  /// No description provided for @changelog_v1128_known_1.
  ///
  /// In en, this message translates to:
  /// **'Size/spacing adjustment is not yet effective in dual-window mode; to be improved in a later release'**
  String get changelog_v1128_known_1;

  /// No description provided for @changelog_v1129_opt_1.
  ///
  /// In en, this message translates to:
  /// **'Merged the separate \"Categories\" and \"Browse\" buttons in the category/browse page navigation into a single centered toggle (shows \"Browse\" on the categories page, \"Categories\" on the browse page).'**
  String get changelog_v1129_opt_1;

  /// No description provided for @changelog_v1129_opt_2.
  ///
  /// In en, this message translates to:
  /// **'When renaming a file, the filename body (without extension) is now auto-selected with the cursor placed before the extension, preventing accidental extension changes. Covers all entry points: 3-dot menu, long-press menu, image viewer, global search, selection mode, remote, and conflict dialog.'**
  String get changelog_v1129_opt_2;

  /// No description provided for @changelog_v1129_opt_3.
  ///
  /// In en, this message translates to:
  /// **'Fixed preview of large archive images (>4MB) and added swipe-to-switch between images; a single failed preview no longer breaks the whole group.'**
  String get changelog_v1129_opt_3;

  /// No description provided for @changelog_v1129_opt_4.
  ///
  /// In en, this message translates to:
  /// **'Remote media thumbnails now use concurrency throttling and unique temp filenames for more stable loading without cross-mixing.'**
  String get changelog_v1129_opt_4;

  /// No description provided for @changelog_v1129_opt_5.
  ///
  /// In en, this message translates to:
  /// **'Hide the remote cloud badge in split-screen (dual-pane) mode for a cleaner UI.'**
  String get changelog_v1129_opt_5;

  /// No description provided for @changelog_v1129_opt_6.
  ///
  /// In en, this message translates to:
  /// **'Swapped the icons of the \"Images\" and \"Screenshots\" categories (Images now shows a camera icon, Screenshots shows an image icon).'**
  String get changelog_v1129_opt_6;

  /// No description provided for @changelog_v1129_fix_1.
  ///
  /// In en, this message translates to:
  /// **'Fixed thumbnails not refreshing for same-named files, and cross-mixing of thumbnails between remote and local same-named files.'**
  String get changelog_v1129_fix_1;

  /// No description provided for @changelog_v1129_fix_2.
  ///
  /// In en, this message translates to:
  /// **'Fixed the issue where tapping \"OK\" after extracting an archive did not navigate to the extracted folder.'**
  String get changelog_v1129_fix_2;

  /// No description provided for @changelog_v1129_fix_3.
  ///
  /// In en, this message translates to:
  /// **'Fixed the remote folder \"item count\" always showing 0.'**
  String get changelog_v1129_fix_3;

  /// No description provided for @changelog_v1129_fix_4.
  ///
  /// In en, this message translates to:
  /// **'Fixed single-pane mode overwriting an already-open remote connection when opening a new one, and the remote tab title not being fixed to the connection name.'**
  String get changelog_v1129_fix_4;

  /// No description provided for @changelog_v1129_fix_5.
  ///
  /// In en, this message translates to:
  /// **'Fixed breadcrumb horizontal swipe accidentally triggering page switching in the browse page.'**
  String get changelog_v1129_fix_5;

  /// No description provided for @changelog_v1129_fix_6.
  ///
  /// In en, this message translates to:
  /// **'Fixed long-press dragging of category tiles accidentally triggering left/right page switching.'**
  String get changelog_v1129_fix_6;

  /// No description provided for @changelog_v1129_fix_7.
  ///
  /// In en, this message translates to:
  /// **'Fixed screenshots disappearing after drilling into a folder under the Images category\'s folder view.'**
  String get changelog_v1129_fix_7;

  /// No description provided for @changelog_v1129_fix_8.
  ///
  /// In en, this message translates to:
  /// **'Fixed archive image preview failing entirely due to name normalization mismatch, and missing feedback on extraction failure.'**
  String get changelog_v1129_fix_8;

  /// No description provided for @changelog_v1129_fix_9.
  ///
  /// In en, this message translates to:
  /// **'Global search empty state and delete confirmation texts now support multiple languages (removed hardcoded English).'**
  String get changelog_v1129_fix_9;

  /// No description provided for @changelog_v1129_known_1.
  ///
  /// In en, this message translates to:
  /// **'SMB / FTP / SFTP remote video playback may still stutter in some scenarios; optimization is ongoing.'**
  String get changelog_v1129_known_1;

  /// Global search empty state subtitle
  ///
  /// In en, this message translates to:
  /// **'Search files, apps and settings'**
  String get ui_global_search_hint;

  /// Global search single item delete confirmation content
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this item? This cannot be undone.'**
  String get ui_delete_item_confirm;

  /// Global search multiple items delete confirmation content
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {count} selected item(s)? This cannot be undone.'**
  String ui_delete_items_confirm(int count);

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Remote Protection PIN: Set a 4-digit PIN to protect access to saved remote servers, edit pages, and remote scope in category pages'**
  String get changelog_v1130_new_1;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Category page \"Local/Remote\" toggle: All categories with remote directory support can independently switch local/remote content'**
  String get changelog_v1130_new_2;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Backup (Local→Remote): Auto-backup and manual backup with new file detection, only backs up files of the category\'s format'**
  String get changelog_v1130_new_3;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Remote connection wizard adds \"Test\" button to verify connection before saving'**
  String get changelog_v1130_new_4;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Video/Audio category menu adds \"Player Controller Visibility\" toggle'**
  String get changelog_v1130_new_5;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Unified \"Open With\" dialog: Browse/Recent/Category pages all show in-app selection popup'**
  String get changelog_v1130_new_6;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Unknown format files show type picker (Text/Audio/Video/Image) when \"Open with App\" is selected'**
  String get changelog_v1130_new_7;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Category/Browse page buttons merged into single centered toggle'**
  String get changelog_v1130_opt_1;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Rename auto-selects filename body (without extension), cursor placed before extension'**
  String get changelog_v1130_opt_2;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Grid/List view toggle integrated into sort menu'**
  String get changelog_v1130_opt_3;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Each category independently remembers \"Folder/All Items\" view mode; Video/Audio default to Folder view'**
  String get changelog_v1130_opt_4;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Download category supports remote backup'**
  String get changelog_v1130_opt_5;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Remote image/video thumbnails downloaded on demand'**
  String get changelog_v1130_opt_6;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Local scan excludes app cache directory, fixing duplicate images after enabling remote thumbnails'**
  String get changelog_v1130_opt_7;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Remote file 3-dot menu and long-press batch delete/rename/copy/cut/location operations now work'**
  String get changelog_v1130_opt_8;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Remote folder drill-down preserves directory structure (DCIM/Pictures etc.)'**
  String get changelog_v1130_opt_9;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed MIUI storage permission false positive causing startup popup loop'**
  String get changelog_v1130_fix_1;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed category page long-press drag accidentally triggering page switch'**
  String get changelog_v1130_fix_2;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed screenshots disappearing after drilling into folder in Images category'**
  String get changelog_v1130_fix_3;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remote Guard'**
  String get ui_remote_guard;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Set a password to protect remote server access. Enter it after app launch or manual lock.'**
  String get ui_remote_guard_desc;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get ui_remote_guard_enabled;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get ui_remote_guard_disabled;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Set PIN'**
  String get ui_remote_guard_set_pin;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enter PIN'**
  String get ui_remote_guard_enter_pin;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get ui_remote_guard_confirm_pin;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'PINs do not match. Please try again.'**
  String get ui_remote_guard_pin_mismatch;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN. Please try again.'**
  String get ui_remote_guard_wrong_pin;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get ui_remote_guard_change_pin;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Password (letters, digits or symbols)'**
  String get ui_remote_guard_pin_hint;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Lock Now'**
  String get ui_remote_guard_lock_now;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'After locking, you must enter your PIN to access remote servers.'**
  String get ui_remote_guard_lock_now_desc;

  /// ui\screens\vault_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get ui_security_settings;

  /// ui\screens\vault_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Saved remote servers are protected; PIN is required before access'**
  String get ui_remote_guard_switch_desc;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'App Launch Protection'**
  String get ui_app_lock;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Require your password to unlock the app each time it launches'**
  String get ui_app_lock_desc;

  /// ui\screens\remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Set a password before enabling'**
  String get ui_app_lock_set_pin_first;

  /// ui/screens/remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enter current PIN'**
  String get ui_remote_guard_enter_current_pin;

  /// ui/screens/remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Re-encrypting hidden files…'**
  String get ui_remote_guard_reencrypting;

  /// ui/screens/remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'PIN changed'**
  String get ui_remote_guard_pin_changed;

  /// ui/screens/remote_guard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Some files failed to re-encrypt, PIN unchanged'**
  String get ui_remote_guard_change_pin_failed;

  /// ui/screens/vault_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Change the security and vault unlock password. Encrypted files are unaffected'**
  String get ui_change_vault_pin_desc;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Auto Backup'**
  String get ui_auto_backup;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get ui_backup;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Backup Now'**
  String get ui_backup_now;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get ui_local;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No custom remote path added'**
  String get ui_no_remote_path;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get ui_remote;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Backup Complete'**
  String get ui_sync_done;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Backing up...'**
  String get ui_syncing;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get ui_test;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Test Failed'**
  String get ui_test_failed;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Failure Reason'**
  String get ui_test_failed_reason;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Test Successful'**
  String get ui_test_success;

  /// ui\screens\network_connection_wizard_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Connection successful, server configuration is correct'**
  String get ui_test_success_desc;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show Remote Files'**
  String get ui_show_remote_files;

  /// ui\screens\media_category_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hide Remote Files'**
  String get ui_hide_remote_files;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Video player adds a Soft/Hard decode toggle, letting you balance quality and performance based on device decode capability.'**
  String get changelog_v1130_new_8;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Category page now shows a \"Refresh complete\" toast after refresh, with multilingual support.'**
  String get changelog_v1130_new_9;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Images/Videos/Screenshots now use a disk cache: categories appear instantly on launch without re-scanning the media library every time (fixes ~1-minute wait on large-storage devices with many files).'**
  String get changelog_v1130_opt_10;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Category counts are now accurate immediately: counts and lists refresh right after cache restore, no longer showing stale numbers from the previous launch.'**
  String get changelog_v1130_opt_11;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Audio loading is now exclusive-first: audio loads before video/images, preventing the media library contention on large devices from wiping audio to zero.'**
  String get changelog_v1130_opt_12;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Audio index cache now uses atomic writes + isolated-thread decoding: a killed-mid-write won\'t corrupt the cache, and the main thread no longer stutters or OOMs on huge caches.'**
  String get changelog_v1130_opt_13;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Audio load retries now keep the largest result set, preventing a partial result (during media-library busy) from overwriting already-shown content.'**
  String get changelog_v1130_opt_14;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed large-storage devices (e.g. 512 GB, tens of thousands of media files) where the audio category was emptied after launch and disappeared once video/image loading finished.'**
  String get changelog_v1130_fix_4;

  /// v1.1.30 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed release build compile errors (SongModel.getMap usage, VideoController has no dispose()).'**
  String get changelog_v1130_fix_5;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed residual blank icons on category page after deleting files from browse page or other apps (new pruneDeletedMediaPaths + pruneDeletedMedia instant pruning mechanism)'**
  String get changelog_v1131_fix_1;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed residual blank icons for non-media categories (Documents/Archives/Downloads/APKs) after delete or move in browse page'**
  String get changelog_v1131_fix_2;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed category total size \"shows ~1 second → zeros out → reload restores\" flicker on startup'**
  String get changelog_v1131_fix_3;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed category \"Select All\" mixing remote/local files (local page selects local only, remote page selects remote only)'**
  String get changelog_v1131_fix_4;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed remote file deletion not refreshing the list'**
  String get changelog_v1131_fix_5;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed image viewer residual siblingItems preview after delete, list not refreshing after 3-dot menu delete, and local delete thumbnail cache invalidation'**
  String get changelog_v1131_fix_6;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed remote image residual thumbnail after delete, \"Show in Location\" navigating to local cache path instead of remote, and delete only removing local cache not remote original'**
  String get changelog_v1131_fix_7;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed image viewer 3-dot menu \"Show in Location\" not navigating'**
  String get changelog_v1131_fix_8;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed long-press batch backup APK SnackBar not showing, progress dialog stuck (multiple iterations, final solution uses rootNavigator + backupDialogOpen flag), and unable to cancel via back key'**
  String get changelog_v1131_fix_9;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Added \"Open Location\" button to backed-up APK popup; fixed issue requiring manual back press to see navigation (now popUntil(isFirst) then switch Tab)'**
  String get changelog_v1131_fix_10;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Changed batch action bar \"Clear\" button to \"Cancel\"; backup/share/uninstall buttons now use multilingual translations instead of hardcoded Chinese'**
  String get changelog_v1131_fix_11;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed refresh button not scanning non-media files (APK not loading), corrected category branch logic and added onlyApk parameter for supplementary scan'**
  String get changelog_v1131_fix_12;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Simplified \"Change PIN\" entry: tap on vault home goes directly to number pad, removed redundant \"Remote Guard\" toggle and \"Lock Now\" from remote guard page'**
  String get changelog_v1131_fix_13;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed auto-backup toggle not taking effect (new _autoSyncTriggered guard); fixed remote delete-then-backup falsely reporting success'**
  String get changelog_v1131_fix_14;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Fixed browse page Tab bar horizontal swipe accidentally triggering page switch (new tabBarInteracting flag + Listener protection)'**
  String get changelog_v1131_fix_15;

  /// v1.1.31 changelog item
  ///
  /// In en, this message translates to:
  /// **'Added ui_app_open_location, ui_batch_backup, ui_batch_share, ui_batch_uninstall, ui_batch_uninstall_confirm translation keys, all 10 languages covered'**
  String get changelog_v1131_fix_16;

  /// v1.1.32 changelog: changelog_v1132_new_1
  ///
  /// In en, this message translates to:
  /// **'Wake on LAN (WOL): New entry in Drawer → Tools. Add/Edit/Delete devices (name, MAC address, broadcast address, port), send magic packets to wake devices on LAN. Device list persisted locally. Full 10-language localization.'**
  String get changelog_v1132_new_1;

  /// v1.1.32 changelog: changelog_v1132_new_2
  ///
  /// In en, this message translates to:
  /// **'Image Editor: New \'Edit\' button on image viewer page (top toolbar + 3-dot menu). 5 editing tabs: Adjust (brightness/contrast/saturation), Filters (original/B&W/sepia/vintage/cool/warm), Resize (exact dimensions + lock aspect ratio + 6 ID-photo presets: Passport 413×531, 1-inch 295×413, 2-inch 413×579, Small 1-inch 260×378, Large 1-inch 390×567, US Visa 600×600), Rotate & Flip (90°/180°/270° + horizontal/vertical), Crop (handle gestures + aspect ratio constraints).'**
  String get changelog_v1132_new_2;

  /// v1.1.32 changelog: changelog_v1132_new_3
  ///
  /// In en, this message translates to:
  /// **'One-tap Metadata Removal: New \'Remove Metadata\' option in image viewer 3-dot menu. Re-encodes image stripping EXIF/GPS/ICC metadata, saves as new file.'**
  String get changelog_v1132_new_3;

  /// v1.1.32 changelog: changelog_v1132_new_4
  ///
  /// In en, this message translates to:
  /// **'Immersive Info Bar: Image viewer shows filename·dimensions·size·format on touch; Properties dialog adds Dimensions row.'**
  String get changelog_v1132_new_4;

  /// v1.1.32 changelog: changelog_v1132_fix_1
  ///
  /// In en, this message translates to:
  /// **'Fixed Select All button in category page cross-selecting files from other folders when browsing by folder: Images/Videos/Audios/Screenshots/Documents/Archives/Downloads/APKs — 8 categories now only select files within the current folder when in folder view; Select All selects all files only in \'All Items\' view.'**
  String get changelog_v1132_fix_1;

  /// v1.1.32 changelog: changelog_v1132_fix_2
  ///
  /// In en, this message translates to:
  /// **'Fixed Select All button failing to select files in the Screenshots folder (DCIM/Screenshots) when browsing by folder in the Images category.'**
  String get changelog_v1132_fix_2;

  /// v1.1.32 changelog: changelog_v1132_fix_3
  ///
  /// In en, this message translates to:
  /// **'Fixed \'Show in Location\' not navigating to the browse page for images/screenshots (works for both local and remote paths).'**
  String get changelog_v1132_fix_3;

  /// v1.1.32 changelog: changelog_v1132_fix_4
  ///
  /// In en, this message translates to:
  /// **'Fixed batch operation backup button title showing \'Backing up...\' (changed to \'Backup\', updated across all 10 languages).'**
  String get changelog_v1132_fix_4;

  /// v1.1.32 changelog: changelog_v1132_fix_5
  ///
  /// In en, this message translates to:
  /// **'Fixed image viewer Dismissible widget missing closing bracket causing compile errors.'**
  String get changelog_v1132_fix_5;

  /// v1.1.32 changelog: changelog_v1132_fix_6
  ///
  /// In en, this message translates to:
  /// **'Fixed Select All in category page mixing remote/local files (now filters by current scope).'**
  String get changelog_v1132_fix_6;

  /// v1.1.32 changelog: changelog_v1132_fix_7
  ///
  /// In en, this message translates to:
  /// **'Fixed residual blank icons on category page after deleting or moving files in non-media categories (Documents/Archives/Downloads/APKs).'**
  String get changelog_v1132_fix_7;

  /// v1.1.32 changelog: changelog_v1132_fix_8
  ///
  /// In en, this message translates to:
  /// **'Fixed residual thumbnails and unsynchronized siblingItems after deleting remote images.'**
  String get changelog_v1132_fix_8;

  /// v1.1.32 changelog: changelog_v1132_fix_9
  ///
  /// In en, this message translates to:
  /// **'Fixed category total size flickering \'shows ~1s → zeros out → reload restores\' on startup.'**
  String get changelog_v1132_fix_9;

  /// v1.1.32 changelog: changelog_v1132_fix_10
  ///
  /// In en, this message translates to:
  /// **'Fixed tab bar horizontal swipe accidentally triggering page switch (new tabBarInteracting flag).'**
  String get changelog_v1132_fix_10;

  /// v1.1.32 changelog: changelog_v1132_fix_11
  ///
  /// In en, this message translates to:
  /// **'Fixed auto-backup toggle not taking effect (new _autoSyncTriggered guard + isLoaded check).'**
  String get changelog_v1132_fix_11;

  /// v1.1.32 changelog: changelog_v1132_fix_12
  ///
  /// In en, this message translates to:
  /// **'Fixed backup logic errors (re-uploads missing remote files instead of discarding records).'**
  String get changelog_v1132_fix_12;

  /// v1.1.32 changelog: changelog_v1132_fix_13
  ///
  /// In en, this message translates to:
  /// **'Fixed \'Open Location\' requiring manual back press to see navigation (now uses popUntil(isFirst) to navigate home directly).'**
  String get changelog_v1132_fix_13;

  /// v1.1.32 changelog: changelog_v1132_fix_14
  ///
  /// In en, this message translates to:
  /// **'Fixed refresh button not scanning non-media files (APKs not loading), corrected category branch logic and added onlyApk parameter.'**
  String get changelog_v1132_fix_14;

  /// v1.1.32 changelog: changelog_v1132_fix_15
  ///
  /// In en, this message translates to:
  /// **'Fixed batch backup progress dialog stuck and not dismissing (switched to rootNavigator mode + backupDialogOpen flag).'**
  String get changelog_v1132_fix_15;

  /// ui_batch_backup label
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get ui_batch_backup;

  /// ui_batch_share label
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get ui_batch_share;

  /// ui_batch_uninstall label
  ///
  /// In en, this message translates to:
  /// **'Uninstall'**
  String get ui_batch_uninstall;

  /// ui_batch_uninstall_confirm label
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to uninstall the selected {count} apps?'**
  String ui_batch_uninstall_confirm(Object count);

  /// ui_app_open_location label
  ///
  /// In en, this message translates to:
  /// **'Open in Location'**
  String get ui_app_open_location;

  /// Immersive viewer bottom info: image dimensions
  ///
  /// In en, this message translates to:
  /// **'Dimensions'**
  String get img_dimensions;

  /// Image editor screen title
  ///
  /// In en, this message translates to:
  /// **'Edit Image'**
  String get edit_image;

  /// Editor tab: adjust brightness/contrast/saturation
  ///
  /// In en, this message translates to:
  /// **'Adjust'**
  String get editor_adjust;

  /// Editor tab: filters
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get editor_filters;

  /// Editor tab: resize
  ///
  /// In en, this message translates to:
  /// **'Resize'**
  String get editor_resize;

  /// Editor tab: crop
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get editor_crop;

  /// Editor tab: draw
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get ui_draw;

  /// Edit object
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get ui_edit;

  /// Draw color
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get ui_color;

  /// Stroke thickness / font size
  ///
  /// In en, this message translates to:
  /// **'Thickness'**
  String get ui_width;

  /// Draw tool: text
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get ui_text;

  /// Draw tool: rectangle
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get ui_rect;

  /// Draw tool: ellipse
  ///
  /// In en, this message translates to:
  /// **'Ellipse'**
  String get ui_ellipse;

  /// Draw tool: line
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get ui_line;

  /// Draw tool: mosaic
  ///
  /// In en, this message translates to:
  /// **'Mosaic'**
  String get ui_mosaic;

  /// Draw tool: pen
  ///
  /// In en, this message translates to:
  /// **'Pen'**
  String get ui_pen;

  /// Draw tool: arrow
  ///
  /// In en, this message translates to:
  /// **'Arrow'**
  String get ui_arrow;

  /// Draw brush size
  ///
  /// In en, this message translates to:
  /// **'Brush size'**
  String get ui_brush_size;

  /// Editor tab: rotate & flip
  ///
  /// In en, this message translates to:
  /// **'Rotate & Flip'**
  String get editor_rotate_flip;

  /// Flip button tooltip (horizontal/vertical)
  ///
  /// In en, this message translates to:
  /// **'Flip'**
  String get editor_flip;

  /// Adjust slider label
  ///
  /// In en, this message translates to:
  /// **'Brightness'**
  String get editor_brightness;

  /// Adjust slider label
  ///
  /// In en, this message translates to:
  /// **'Contrast'**
  String get editor_contrast;

  /// Adjust slider label
  ///
  /// In en, this message translates to:
  /// **'Saturation'**
  String get editor_saturation;

  /// Resize section title
  ///
  /// In en, this message translates to:
  /// **'Exact Dimensions'**
  String get editor_exact_dimensions;

  /// Resize width field
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get editor_width;

  /// Resize height field
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get editor_height;

  /// Resize lock aspect ratio toggle
  ///
  /// In en, this message translates to:
  /// **'Lock aspect ratio'**
  String get editor_lock_ratio;

  /// Passport photo preset 413x531
  ///
  /// In en, this message translates to:
  /// **'Passport'**
  String get editor_passport_413_531;

  /// ID photo preset 1-inch 295x413
  ///
  /// In en, this message translates to:
  /// **'1-inch'**
  String get editor_preset_1inch;

  /// ID photo preset 2-inch 413x579
  ///
  /// In en, this message translates to:
  /// **'2-inch'**
  String get editor_preset_2inch;

  /// ID photo preset small 1-inch 260x378
  ///
  /// In en, this message translates to:
  /// **'Small 1-inch'**
  String get editor_preset_small_1inch;

  /// ID photo preset large 1-inch 390x567
  ///
  /// In en, this message translates to:
  /// **'Large 1-inch'**
  String get editor_preset_large_1inch;

  /// ID photo preset US visa 600x600
  ///
  /// In en, this message translates to:
  /// **'US Visa'**
  String get editor_preset_us_visa;

  /// ID photo presets section title
  ///
  /// In en, this message translates to:
  /// **'ID photo presets'**
  String get editor_id_presets;

  /// Output quality / file size slider
  ///
  /// In en, this message translates to:
  /// **'Quality (file size)'**
  String get editor_quality;

  /// Resize mode: pixel-based input
  ///
  /// In en, this message translates to:
  /// **'Pixel'**
  String get editor_mode_pixel;

  /// Resize mode: physical dimension input with DPI
  ///
  /// In en, this message translates to:
  /// **'Physical size'**
  String get editor_mode_physical;

  /// Section title for physical size to pixel conversion
  ///
  /// In en, this message translates to:
  /// **'Physical Size → Pixels (DPI conversion)'**
  String get editor_physical_title;

  /// Width input label in millimeters
  ///
  /// In en, this message translates to:
  /// **'W (mm)'**
  String get editor_width_mm;

  /// Height input label in millimeters
  ///
  /// In en, this message translates to:
  /// **'H (mm)'**
  String get editor_height_mm;

  /// DPI input label
  ///
  /// In en, this message translates to:
  /// **'DPI'**
  String get editor_dpi;

  /// ID photo preset chip 35x25mm at 200DPI
  ///
  /// In en, this message translates to:
  /// **'ID photo 35×25mm'**
  String get editor_preset_id_photo;

  /// Passport preset chip 35x45mm at 200DPI
  ///
  /// In en, this message translates to:
  /// **'Passport 35×45mm'**
  String get editor_preset_passport;

  /// US visa preset chip 51x51mm at 300DPI
  ///
  /// In en, this message translates to:
  /// **'US Visa 51×51mm'**
  String get editor_preset_us_visa_mm;

  /// Auto-calculated pixel dimensions preview
  ///
  /// In en, this message translates to:
  /// **'→ {w} × {h} px'**
  String editor_pixel_auto(int w, int h);

  /// Label for auto-calculated pixel result
  ///
  /// In en, this message translates to:
  /// **'pixels (auto-calculated)'**
  String get editor_pixel_result;

  /// Width input label in pixels
  ///
  /// In en, this message translates to:
  /// **'Width (px)'**
  String get editor_width_px;

  /// Height input label in pixels
  ///
  /// In en, this message translates to:
  /// **'Height (px)'**
  String get editor_height_px;

  /// Section title for file size limit
  ///
  /// In en, this message translates to:
  /// **'File Size Limit (JPEG)'**
  String get editor_file_size_limit_title;

  /// Label for target file size input
  ///
  /// In en, this message translates to:
  /// **'Target size (KB), empty = unlimited'**
  String get editor_file_size_limit_label;

  /// Toggle to remove EXIF/GPS/ICC metadata
  ///
  /// In en, this message translates to:
  /// **'Remove all metadata (EXIF / GPS / ICC)'**
  String get editor_strip_metadata;

  /// Save menu: save as a new copy
  ///
  /// In en, this message translates to:
  /// **'Save as copy'**
  String get editor_save_as_copy;

  /// Save menu: overwrite original file
  ///
  /// In en, this message translates to:
  /// **'Overwrite original'**
  String get editor_overwrite_original;

  /// Reset all edits
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get editor_reset;

  /// Editor: exit confirmation dialog title
  ///
  /// In en, this message translates to:
  /// **'Exit editing?'**
  String get editor_exit_confirm_title;

  /// Editor: exit confirmation dialog message
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes will be lost'**
  String get editor_exit_confirm_message;

  /// Editor: exit confirmation dialog confirm button (discard changes)
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get editor_exit_discard;

  /// Filter: original / none
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get editor_filter_original;

  /// Filter: black & white
  ///
  /// In en, this message translates to:
  /// **'B&W'**
  String get editor_filter_bw;

  /// Filter: sepia
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get editor_filter_sepia;

  /// Filter: vintage
  ///
  /// In en, this message translates to:
  /// **'Vintage'**
  String get editor_filter_vintage;

  /// Filter: cool tone
  ///
  /// In en, this message translates to:
  /// **'Cool'**
  String get editor_filter_cool;

  /// Filter: warm tone
  ///
  /// In en, this message translates to:
  /// **'Warm'**
  String get editor_filter_warm;

  /// Action: strip metadata only
  ///
  /// In en, this message translates to:
  /// **'Strip metadata only'**
  String get editor_strip_only;

  /// Toast: image saved
  ///
  /// In en, this message translates to:
  /// **'Image saved'**
  String get editor_saved;

  /// Toast: save failed. {e} is the error
  ///
  /// In en, this message translates to:
  /// **'Save failed: {e}'**
  String editor_save_failed(Object e);

  /// Editor processing indicator
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get editor_processing;

  /// Crop aspect ratio: free
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get editor_aspect_free;

  /// Crop aspect ratio: square
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get editor_aspect_square;

  /// Crop aspect ratio 4:3
  ///
  /// In en, this message translates to:
  /// **'4:3'**
  String get editor_aspect_4_3;

  /// Crop aspect ratio 3:4
  ///
  /// In en, this message translates to:
  /// **'3:4'**
  String get editor_aspect_3_4;

  /// Resize scale section
  ///
  /// In en, this message translates to:
  /// **'Scale'**
  String get editor_scale;

  /// Viewer three-dot menu: edit image
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get menu_edit_image;

  /// Image viewer: rotate image 90 degrees clockwise
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get img_rotate;

  /// Image viewer info: file format
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get img_info_format;

  /// Image viewer info: file time
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get img_info_file_time;

  /// Image viewer info: file info
  ///
  /// In en, this message translates to:
  /// **'File Info'**
  String get img_info_file_info;

  /// Image viewer info: save path
  ///
  /// In en, this message translates to:
  /// **'Save Path'**
  String get img_info_save_path;

  /// Image viewer info: shoot location
  ///
  /// In en, this message translates to:
  /// **'Shoot Location'**
  String get img_info_shoot_location;

  /// Image viewer info: camera parameters
  ///
  /// In en, this message translates to:
  /// **'Camera Parameters'**
  String get img_info_camera_params;

  /// Image viewer info: device
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get img_info_device;

  /// Image viewer info: shutter speed
  ///
  /// In en, this message translates to:
  /// **'Shutter'**
  String get img_info_shutter;

  /// Image viewer info: ISO
  ///
  /// In en, this message translates to:
  /// **'ISO'**
  String get img_info_iso;

  /// Image viewer info: exposure value
  ///
  /// In en, this message translates to:
  /// **'EV'**
  String get img_info_ev;

  /// Image viewer info: aperture
  ///
  /// In en, this message translates to:
  /// **'Aperture'**
  String get img_info_aperture;

  /// Image viewer info: focal length
  ///
  /// In en, this message translates to:
  /// **'Focal Length'**
  String get img_info_focal_length;

  /// Image viewer info: flash
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get img_info_flash;

  /// Image viewer info: histogram
  ///
  /// In en, this message translates to:
  /// **'Histogram'**
  String get img_info_histogram;

  /// Image viewer info: no EXIF data
  ///
  /// In en, this message translates to:
  /// **'No EXIF Info'**
  String get img_info_no_exif;

  /// Image viewer info: no location data
  ///
  /// In en, this message translates to:
  /// **'No Location Info'**
  String get img_info_no_location;

  /// Viewer three-dot menu: remove metadata
  ///
  /// In en, this message translates to:
  /// **'Remove Metadata'**
  String get menu_remove_metadata;

  /// Editor: downloading remote image
  ///
  /// In en, this message translates to:
  /// **'Downloading image...'**
  String get editor_downloading;

  /// Editor: unsupported image format
  ///
  /// In en, this message translates to:
  /// **'This image format cannot be edited'**
  String get editor_unsupported;

  /// Editor: output size label. {size} is human size
  ///
  /// In en, this message translates to:
  /// **'Output: {size}'**
  String editor_output_size(Object size);

  /// Quick Transfer: quick_transfer
  ///
  /// In en, this message translates to:
  /// **'Quick Transfer'**
  String get quick_transfer;

  /// Quick Transfer: quick_transfer_send
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get quick_transfer_send;

  /// Quick Transfer: quick_transfer_receive
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get quick_transfer_receive;

  /// Quick Transfer: quick_transfer_send_hint
  ///
  /// In en, this message translates to:
  /// **'Pick a folder to share; nearby devices on the same Wi-Fi can open the address in a browser to download.'**
  String get quick_transfer_send_hint;

  /// Quick Transfer: quick_transfer_receive_hint
  ///
  /// In en, this message translates to:
  /// **'Pick a save folder; nearby devices on the same Wi-Fi can open the address in a browser to upload files to this device.'**
  String get quick_transfer_receive_hint;

  /// Quick Transfer: quick_transfer_share_dir
  ///
  /// In en, this message translates to:
  /// **'Share folder'**
  String get quick_transfer_share_dir;

  /// Quick Transfer: quick_transfer_save_dir
  ///
  /// In en, this message translates to:
  /// **'Save to'**
  String get quick_transfer_save_dir;

  /// Quick Transfer: quick_transfer_default_share
  ///
  /// In en, this message translates to:
  /// **'Default: internal storage root'**
  String get quick_transfer_default_share;

  /// Quick Transfer: quick_transfer_default_save
  ///
  /// In en, this message translates to:
  /// **'Default: internal storage root'**
  String get quick_transfer_default_save;

  /// Quick Transfer: quick_transfer_online
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get quick_transfer_online;

  /// Quick Transfer: quick_transfer_address
  ///
  /// In en, this message translates to:
  /// **'This device address'**
  String get quick_transfer_address;

  /// Quick Transfer: quick_transfer_copy
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get quick_transfer_copy;

  /// Quick Transfer: quick_transfer_copied
  ///
  /// In en, this message translates to:
  /// **'Address copied'**
  String get quick_transfer_copied;

  /// Quick Transfer: quick_transfer_send_tip
  ///
  /// In en, this message translates to:
  /// **'Send the address above to the other party; they open it in a browser to download files from the selected folder.'**
  String get quick_transfer_send_tip;

  /// Quick Transfer: quick_transfer_receive_tip
  ///
  /// In en, this message translates to:
  /// **'Send the address above to the other party; they open it in a browser and upload files to the selected folder on this device.'**
  String get quick_transfer_receive_tip;

  /// Quick Transfer: quick_transfer_connected
  ///
  /// In en, this message translates to:
  /// **'Connected devices'**
  String get quick_transfer_connected;

  /// Quick Transfer: quick_transfer_started
  ///
  /// In en, this message translates to:
  /// **'Quick Transfer started: {url}'**
  String quick_transfer_started(Object url);

  /// Quick Transfer: quick_transfer_stopped
  ///
  /// In en, this message translates to:
  /// **'Quick Transfer stopped'**
  String get quick_transfer_stopped;

  /// Quick Transfer: quick_transfer_running
  ///
  /// In en, this message translates to:
  /// **'Quick Transfer is running, please stop it first'**
  String get quick_transfer_running;

  /// Quick Transfer: quick_transfer_running_at
  ///
  /// In en, this message translates to:
  /// **'Running: {url}'**
  String quick_transfer_running_at(Object url);

  /// Quick Transfer: quick_transfer_failed
  ///
  /// In en, this message translates to:
  /// **'Failed to start Quick Transfer: {error}'**
  String quick_transfer_failed(Object error);

  /// Wake on LAN: drawer tools entry title
  ///
  /// In en, this message translates to:
  /// **'Wake on LAN'**
  String get wol_title;

  /// WOL: add device sheet title
  ///
  /// In en, this message translates to:
  /// **'Add device'**
  String get wol_add_device;

  /// WOL: edit device sheet title
  ///
  /// In en, this message translates to:
  /// **'Edit device'**
  String get wol_edit_device;

  /// WOL: device name field label
  ///
  /// In en, this message translates to:
  /// **'Device name'**
  String get wol_name;

  /// WOL: device name field hint
  ///
  /// In en, this message translates to:
  /// **'e.g. My PC'**
  String get wol_name_hint;

  /// WOL: MAC address field label
  ///
  /// In en, this message translates to:
  /// **'MAC address'**
  String get wol_mac;

  /// WOL: broadcast address field label
  ///
  /// In en, this message translates to:
  /// **'Broadcast address'**
  String get wol_broadcast;

  /// WOL: port field label
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get wol_port;

  /// WOL: wake button tooltip
  ///
  /// In en, this message translates to:
  /// **'Wake'**
  String get wol_wake;

  /// WOL: packet sent success message
  ///
  /// In en, this message translates to:
  /// **'Wake packet sent'**
  String get wol_sent;

  /// WOL: send failed message
  ///
  /// In en, this message translates to:
  /// **'Send failed, check network connection'**
  String get wol_send_failed;

  /// WOL: invalid MAC format message
  ///
  /// In en, this message translates to:
  /// **'Invalid MAC address format'**
  String get wol_invalid_mac;

  /// WOL: empty list placeholder
  ///
  /// In en, this message translates to:
  /// **'No devices yet. Tap the button to add one'**
  String get wol_empty;

  /// WOL: delete device confirm dialog. {name} is device name
  ///
  /// In en, this message translates to:
  /// **'Delete device \"{name}\"?'**
  String wol_delete_confirm(Object name);

  /// editor_undo label
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get editor_undo;

  /// Placeholder shown inside an empty text region box in image editor draw mode
  ///
  /// In en, this message translates to:
  /// **'Enter text'**
  String get editor_text_hint;

  /// Bold toggle for text tool in image editor
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get editor_font_bold;

  /// Italic toggle for text tool in image editor
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get editor_font_italic;

  /// Underline toggle for text tool in image editor
  ///
  /// In en, this message translates to:
  /// **'Underline'**
  String get editor_font_underline;

  /// wol_port_hint label
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get wol_port_hint;

  /// Quick Transfer P2P: quick_transfer_nearby_devices
  ///
  /// In en, this message translates to:
  /// **'Nearby devices'**
  String get quick_transfer_nearby_devices;

  /// Quick Transfer P2P: quick_transfer_scanning
  ///
  /// In en, this message translates to:
  /// **'Scanning for nearby devices…'**
  String get quick_transfer_scanning;

  /// Quick Transfer P2P: quick_transfer_scan_hint
  ///
  /// In en, this message translates to:
  /// **'Both devices must open Quick Transfer and keep this page in foreground'**
  String get quick_transfer_scan_hint;

  /// Quick Transfer P2P: quick_transfer_tap_to_connect
  ///
  /// In en, this message translates to:
  /// **'Tap a device name to connect'**
  String get quick_transfer_tap_to_connect;

  /// Quick Transfer P2P: quick_transfer_connecting
  ///
  /// In en, this message translates to:
  /// **'Connecting to {name}…'**
  String quick_transfer_connecting(Object name);

  /// Quick Transfer P2P: quick_transfer_connected_as
  ///
  /// In en, this message translates to:
  /// **'Connected (this device is {role})'**
  String quick_transfer_connected_as(Object role);

  /// Quick Transfer P2P: quick_transfer_role_owner
  ///
  /// In en, this message translates to:
  /// **'sender'**
  String get quick_transfer_role_owner;

  /// Quick Transfer P2P: quick_transfer_role_client
  ///
  /// In en, this message translates to:
  /// **'receiver'**
  String get quick_transfer_role_client;

  /// Quick Transfer P2P: quick_transfer_select_files
  ///
  /// In en, this message translates to:
  /// **'Select files / folders to send'**
  String get quick_transfer_select_files;

  /// Quick Transfer P2P: quick_transfer_selected_summary
  ///
  /// In en, this message translates to:
  /// **'{count} items, {size} total'**
  String quick_transfer_selected_summary(Object count, Object size);

  /// Quick Transfer P2P: quick_transfer_begin_send
  ///
  /// In en, this message translates to:
  /// **'Start sending'**
  String get quick_transfer_begin_send;

  /// Quick Transfer P2P: quick_transfer_incoming
  ///
  /// In en, this message translates to:
  /// **'Incoming send request from {name}'**
  String quick_transfer_incoming(Object name);

  /// Quick Transfer P2P: quick_transfer_incoming_files
  ///
  /// In en, this message translates to:
  /// **'{count} files, {size}'**
  String quick_transfer_incoming_files(Object count, Object size);

  /// Quick Transfer P2P: quick_transfer_accept
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get quick_transfer_accept;

  /// Quick Transfer P2P: quick_transfer_reject
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get quick_transfer_reject;

  /// Quick Transfer P2P: quick_transfer_sending
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get quick_transfer_sending;

  /// Quick Transfer P2P: quick_transfer_receiving
  ///
  /// In en, this message translates to:
  /// **'Receiving…'**
  String get quick_transfer_receiving;

  /// Quick Transfer P2P: quick_transfer_complete
  ///
  /// In en, this message translates to:
  /// **'Transfer complete'**
  String get quick_transfer_complete;

  /// Quick Transfer P2P: quick_transfer_waiting_peer
  ///
  /// In en, this message translates to:
  /// **'Waiting for peer to connect…'**
  String get quick_transfer_waiting_peer;

  /// Quick Transfer P2P: quick_transfer_connected_waiting_files
  ///
  /// In en, this message translates to:
  /// **'Connected. Waiting for the sender to send files…'**
  String get quick_transfer_connected_waiting_files;

  /// Quick Transfer P2P: quick_transfer_permission_why
  ///
  /// In en, this message translates to:
  /// **'WiFi Direct scan requires location / nearby devices permission. Your location is not collected.'**
  String get quick_transfer_permission_why;

  /// Quick Transfer P2P: quick_transfer_permission_required
  ///
  /// In en, this message translates to:
  /// **'Quick Transfer needs location / nearby devices permission to discover peers'**
  String get quick_transfer_permission_required;

  /// Quick Transfer P2P: quick_transfer_not_supported
  ///
  /// In en, this message translates to:
  /// **'This device does not support WiFi Direct quick transfer'**
  String get quick_transfer_not_supported;

  /// Quick Transfer P2P: quick_transfer_disconnect
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get quick_transfer_disconnect;

  /// Quick Transfer P2P: quick_transfer_cancel
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get quick_transfer_cancel;

  /// Quick Transfer P2P: quick_transfer_save_to
  ///
  /// In en, this message translates to:
  /// **'Save to'**
  String get quick_transfer_save_to;

  /// Quick Transfer P2P: quick_transfer_send_mode
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get quick_transfer_send_mode;

  /// Quick Transfer P2P: quick_transfer_receive_mode
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get quick_transfer_receive_mode;

  /// Quick Transfer P2P: quick_transfer_device_name
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get quick_transfer_device_name;

  /// Quick Transfer P2P: quick_transfer_retry
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get quick_transfer_retry;

  /// Quick Transfer P2P: quick_transfer_permission_grant
  ///
  /// In en, this message translates to:
  /// **'Grant & Continue'**
  String get quick_transfer_permission_grant;

  /// Quick Transfer P2P: quick_transfer_open_settings
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get quick_transfer_open_settings;

  /// Quick Transfer P2P: quick_transfer_wifi_required
  ///
  /// In en, this message translates to:
  /// **'Please turn on WLAN (WiFi) first. Quick Transfer needs WiFi Direct to create a group.'**
  String get quick_transfer_wifi_required;

  /// Quick Transfer P2P: quick_transfer_create_group_failed
  ///
  /// In en, this message translates to:
  /// **'Failed to establish Quick Transfer connection. Please make sure WLAN is on and location/nearby device permission is granted.'**
  String get quick_transfer_create_group_failed;

  /// Quick Transfer P2P: quick_transfer_receive_path
  ///
  /// In en, this message translates to:
  /// **'Receive path'**
  String get quick_transfer_receive_path;

  /// Quick Transfer P2P: quick_transfer_change_path
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get quick_transfer_change_path;

  /// Quick Transfer P2P: quick_transfer_back
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get quick_transfer_back;

  /// Quick Transfer P2P: quick_transfer_send_button
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get quick_transfer_send_button;

  /// Quick Transfer P2P: quick_transfer_receive_button
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get quick_transfer_receive_button;

  /// Quick Transfer P2P: quick_transfer_open_location
  ///
  /// In en, this message translates to:
  /// **'Open file location'**
  String get quick_transfer_open_location;

  /// Quick Transfer P2P: quick_transfer_receive_complete
  ///
  /// In en, this message translates to:
  /// **'Receive complete'**
  String get quick_transfer_receive_complete;

  /// Quick Transfer P2P: quick_transfer_files_saved_to
  ///
  /// In en, this message translates to:
  /// **'Files saved to {path}'**
  String quick_transfer_files_saved_to(Object path);

  /// Quick Transfer P2P: quick_transfer_connect_btn
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get quick_transfer_connect_btn;

  /// Quick Transfer P2P: quick_transfer_connected_btn
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get quick_transfer_connected_btn;

  /// Quick Transfer P2P: quick_transfer_forget_device
  ///
  /// In en, this message translates to:
  /// **'Forget device'**
  String get quick_transfer_forget_device;

  /// Quick Transfer P2P: quick_transfer_peer_unreachable
  ///
  /// In en, this message translates to:
  /// **'Unable to connect to this device. Please make sure the other party has opened Quick Transfer and is nearby.'**
  String get quick_transfer_peer_unreachable;

  /// Quick Transfer P2P: quick_transfer_available_peers
  ///
  /// In en, this message translates to:
  /// **'Available devices'**
  String get quick_transfer_available_peers;

  /// Quick Transfer P2P: quick_transfer_selected_count
  ///
  /// In en, this message translates to:
  /// **'Selected {count} item(s)'**
  String quick_transfer_selected_count(Object count);

  /// v1.1.33 changelog: changelog_v1133_new_1
  ///
  /// In en, this message translates to:
  /// **'Quick Transfer (LAN): independent send/receive modes, nearby-device radar discovery, connection states, pre-transfer confirmation, one-tap open in app browser after receiving, with permission hints. Fully localized in 10 languages.'**
  String get changelog_v1133_new_1;

  /// v1.1.33 changelog: changelog_v1133_new_2
  ///
  /// In en, this message translates to:
  /// **'Category icon label visibility toggle.'**
  String get changelog_v1133_new_2;

  /// v1.1.33 changelog: changelog_v1133_new_3
  ///
  /// In en, this message translates to:
  /// **'AMOLED full-page pure-black theme.'**
  String get changelog_v1133_new_3;

  /// v1.1.33 changelog: changelog_v1133_new_4
  ///
  /// In en, this message translates to:
  /// **'Background playback anti-sleep (battery-optimization whitelist + wake lock).'**
  String get changelog_v1133_new_4;

  /// v1.1.33 changelog: changelog_v1133_new_5
  ///
  /// In en, this message translates to:
  /// **'Image editor: physical dimensions (mm + DPI), preset templates (ID photo / passport / US visa), file size limit.'**
  String get changelog_v1133_new_5;

  /// v1.1.33 changelog: changelog_v1133_new_6
  ///
  /// In en, this message translates to:
  /// **'Audio equalizer with 5 presets (Original / HD Vocals / Bass / Live / Jazz).'**
  String get changelog_v1133_new_6;

  /// v1.1.33 changelog: changelog_v1133_new_7
  ///
  /// In en, this message translates to:
  /// **'Video player: built-in multi audio/subtitle track selection; gesture optimization (double-tap to pause/play, long-press for speed, swipe left/right to seek).'**
  String get changelog_v1133_new_7;

  /// v1.1.33 changelog: changelog_v1133_new_8
  ///
  /// In en, this message translates to:
  /// **'Drawer / Custom shortcuts: added Quick Transfer entry.'**
  String get changelog_v1133_new_8;

  /// v1.1.33 changelog: changelog_v1133_opt_1
  ///
  /// In en, this message translates to:
  /// **'Image viewer: top info bar rebuilt (dimensions/time/format/size/EXIF), rotate changed to preview-only (no save), live EXIF display, filename title restored.'**
  String get changelog_v1133_opt_1;

  /// v1.1.33 changelog: changelog_v1133_opt_2
  ///
  /// In en, this message translates to:
  /// **'Video player: bottom button layout/ordering, portrait overflow fix, auto landscape on system rotation, scale (fill screen / cover), landscape camera black-bar fix.'**
  String get changelog_v1133_opt_2;

  /// v1.1.33 changelog: changelog_v1133_opt_3
  ///
  /// In en, this message translates to:
  /// **'Audio player: equalizer preset switching takes effect, bass/vocal distortion fixed.'**
  String get changelog_v1133_opt_3;

  /// v1.1.33 changelog: changelog_v1133_opt_4
  ///
  /// In en, this message translates to:
  /// **'Video volume: player slider now syncs in real time with system media volume.'**
  String get changelog_v1133_opt_4;

  /// v1.1.33 changelog: changelog_v1133_opt_5
  ///
  /// In en, this message translates to:
  /// **'Audio playback mode: now persisted across app restarts.'**
  String get changelog_v1133_opt_5;

  /// v1.1.33 changelog: changelog_v1133_opt_6
  ///
  /// In en, this message translates to:
  /// **'Image editing: crop ratio fix (square / 4:3 / 3:4 / ID photo).'**
  String get changelog_v1133_opt_6;

  /// v1.1.33 changelog: changelog_v1133_fix_1
  ///
  /// In en, this message translates to:
  /// **'Text editor: hardcoded error toast when opening unknown files via \'Open as text\' is now localized.'**
  String get changelog_v1133_fix_1;

  /// v1.1.33 changelog: changelog_v1133_fix_2
  ///
  /// In en, this message translates to:
  /// **'Desktop lyrics: hardcoded Chinese permission Toast is now localized.'**
  String get changelog_v1133_fix_2;

  /// v1.1.33 changelog: changelog_v1133_fix_3
  ///
  /// In en, this message translates to:
  /// **'Directory picker: hardcoded Chinese \'Pin selection\' button is now localized.'**
  String get changelog_v1133_fix_3;

  /// v1.1.33 changelog: changelog_v1133_fix_4
  ///
  /// In en, this message translates to:
  /// **'Restricted directories (Android/data | obb): fixed copy-to-local/remote errors (second fix).'**
  String get changelog_v1133_fix_4;

  /// v1.1.33 changelog: changelog_v1133_fix_5
  ///
  /// In en, this message translates to:
  /// **'Long-press menu: restored v1.1.32 layout with high-contrast background and stroke.'**
  String get changelog_v1133_fix_5;

  /// v1.1.34 changelog: Web sharing freeze fixed
  ///
  /// In en, this message translates to:
  /// **'Fixed the app UI freezing when Web Sharing was accessed by another device — the whole-storage scan is now asynchronous and no longer blocks the UI thread.'**
  String get changelog_v1134_fix_1;

  /// v1.1.34 changelog: FTP IP selection rewrite
  ///
  /// In en, this message translates to:
  /// **'Fixed FTP failing to connect or picking the wrong network interface — local IP selection now prefers wlan/eth and skips Docker/VPN/virtual adapters.'**
  String get changelog_v1134_fix_2;

  /// v1.1.34 changelog: FTP custom port
  ///
  /// In en, this message translates to:
  /// **'FTP sharing now supports a custom port — configurable and persisted in settings, with live apply and auto-restart of the listener while running.'**
  String get changelog_v1134_fix_3;

  /// v1.1.34 changelog: FTP control port & PASV
  ///
  /// In en, this message translates to:
  /// **'Fixed FTP control-port binding & PASV: the control port is now bound to the concrete LAN IP and PASV resolution is simplified, fixing connection failures behind VPN/proxy.'**
  String get changelog_v1134_fix_4;

  /// v1.1.34 changelog: FTP stopped prompt
  ///
  /// In en, this message translates to:
  /// **'Added an \'FTP server stopped\' notification that replaces the previous incorrect \'port changed / not active\' message when the server stops.'**
  String get changelog_v1134_fix_5;

  /// v1.1.34 changelog: text editor save menu
  ///
  /// In en, this message translates to:
  /// **'Text editor save/save-as merged into a single Save button that opens a menu to choose Save or Save As.'**
  String get changelog_v1134_fix_6;

  /// v1.1.34 changelog: category toolbox entry
  ///
  /// In en, this message translates to:
  /// **'Added a Toolbox entry on the Categories page.'**
  String get changelog_v1134_new_1;

  /// v1.1.34 changelog: toolbox consolidation
  ///
  /// In en, this message translates to:
  /// **'Consolidated the Encrypted Vault, Wake-on-LAN, and Quick Transfer into the Toolbox for centralized access.'**
  String get changelog_v1134_new_2;

  /// v1.1.34 changelog: remembered devices
  ///
  /// In en, this message translates to:
  /// **'Quick Transfer now remembers connected devices — reconnect with one tap next time, and remove a remembered device individually from the list.'**
  String get changelog_v1134_new_3;

  /// v1.1.34 changelog: symmetric transfer
  ///
  /// In en, this message translates to:
  /// **'Quick Transfer is now symmetric — after connecting, either side can initiate sending; the send/receive mode toggle and top switch button were removed.'**
  String get changelog_v1134_opt_1;

  /// v1.1.34 changelog: UI beautify
  ///
  /// In en, this message translates to:
  /// **'Quick Transfer UI fully refreshed — section cards, device-row cards, icon badges, filled selection boxes, and a circular progress badge for a more unified look.'**
  String get changelog_v1134_opt_2;

  /// v1.1.34 changelog: compact layout
  ///
  /// In en, this message translates to:
  /// **'Quick Transfer main screen tightened — reduced card padding and spacing to minimize first-screen scrolling so the radar/device list is visible immediately.'**
  String get changelog_v1134_opt_3;

  /// Message shown when the FTP server is stopped.
  ///
  /// In en, this message translates to:
  /// **'FTP server stopped'**
  String get ftp_server_stopped;

  /// No description provided for @cat_toolbox.
  ///
  /// In en, this message translates to:
  /// **'Toolbox'**
  String get cat_toolbox;

  /// No description provided for @cat_toolbox_desc.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get cat_toolbox_desc;

  /// Quick Transfer P2P: waiting for peer to tap connect
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name} to tap connect…'**
  String quick_transfer_waiting_for_x(Object name);

  /// Quick Transfer P2P: ask peer to tap connect
  ///
  /// In en, this message translates to:
  /// **'Ask the other device to also tap the Connect button for this device in Quick Transfer'**
  String get quick_transfer_ask_peer_connect;

  /// SMB wizard button: scan share names on the entered server
  ///
  /// In en, this message translates to:
  /// **'Scan Shares'**
  String get ui_scan_shares;

  /// SMB wizard: scanning share names in progress
  ///
  /// In en, this message translates to:
  /// **'Scanning shares…'**
  String get ui_scanning_shares;

  /// SMB wizard: hint to tap a scanned share name to fill it
  ///
  /// In en, this message translates to:
  /// **'Tap a share name to fill it in'**
  String get ui_select_share_to_fill;

  /// SMB wizard: no share names found on the server
  ///
  /// In en, this message translates to:
  /// **'No shares found'**
  String get ui_no_shares_found;

  /// SMB wizard: anonymous login checkbox label (en)
  ///
  /// In en, this message translates to:
  /// **'Anonymous login'**
  String get ui_anonymous_login;

  /// SMB wizard: share scan failed with error
  ///
  /// In en, this message translates to:
  /// **'Failed to scan shares: {error}'**
  String ui_share_scan_failed(Object error);

  /// SMB wizard: button to scan LAN for SMB devices without entering an IP
  ///
  /// In en, this message translates to:
  /// **'Scan LAN devices'**
  String get ui_scan_lan_devices;

  /// SMB wizard: scanning LAN devices in progress
  ///
  /// In en, this message translates to:
  /// **'Scanning LAN devices…'**
  String get ui_scanning_lan;

  /// SMB wizard: no SMB devices found on the LAN
  ///
  /// In en, this message translates to:
  /// **'No SMB devices found on the LAN'**
  String get ui_lan_no_devices;

  /// SMB wizard: hint to tap a discovered device to fill address and share name
  ///
  /// In en, this message translates to:
  /// **'Tap a device to fill its address and share name'**
  String get ui_lan_scan_hint;

  /// SMB wizard: prompt to enter host and port before scanning
  ///
  /// In en, this message translates to:
  /// **'Enter the host address and port first'**
  String get ui_enter_host_first;

  /// No description provided for @vault_enter_password.
  ///
  /// In en, this message translates to:
  /// **'Enter password to unlock'**
  String get vault_enter_password;

  /// No description provided for @vault_set_password.
  ///
  /// In en, this message translates to:
  /// **'Set a password'**
  String get vault_set_password;

  /// No description provided for @vault_confirm_password.
  ///
  /// In en, this message translates to:
  /// **'Re-enter to confirm'**
  String get vault_confirm_password;

  /// No description provided for @vault_pins_mismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get vault_pins_mismatch;

  /// No description provided for @vault_incorrect_password.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password'**
  String get vault_incorrect_password;

  /// No description provided for @vault_password_set.
  ///
  /// In en, this message translates to:
  /// **'Password set'**
  String get vault_password_set;

  /// No description provided for @vault_next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get vault_next;

  /// No description provided for @vault_unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get vault_unlock;

  /// No description provided for @vault_use_keypad.
  ///
  /// In en, this message translates to:
  /// **'Use numeric keypad'**
  String get vault_use_keypad;

  /// No description provided for @vault_use_text_input.
  ///
  /// In en, this message translates to:
  /// **'Use alphanumeric'**
  String get vault_use_text_input;

  /// No description provided for @vault_fingerprint.
  ///
  /// In en, this message translates to:
  /// **'Unlock with fingerprint'**
  String get vault_fingerprint;

  /// No description provided for @vault_fingerprint_failed.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint authentication failed'**
  String get vault_fingerprint_failed;

  /// No description provided for @vault_min_length.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 4 characters'**
  String get vault_min_length;

  /// No description provided for @vault_pwd_alphanumeric.
  ///
  /// In en, this message translates to:
  /// **'Password (letters, digits or symbols)'**
  String get vault_pwd_alphanumeric;

  /// No description provided for @vault_enable_fingerprint.
  ///
  /// In en, this message translates to:
  /// **'Enable fingerprint unlock'**
  String get vault_enable_fingerprint;

  /// No description provided for @vault_biometric_desc.
  ///
  /// In en, this message translates to:
  /// **'Use your fingerprint to unlock the vault quickly'**
  String get vault_biometric_desc;

  /// No description provided for @vault_export_backup.
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get vault_export_backup;

  /// No description provided for @vault_export_backup_desc.
  ///
  /// In en, this message translates to:
  /// **'Export an encrypted vault backup (.zip)'**
  String get vault_export_backup_desc;

  /// No description provided for @vault_import_backup.
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get vault_import_backup;

  /// No description provided for @vault_backup_restore.
  ///
  /// In en, this message translates to:
  /// **'Backup / Restore'**
  String get vault_backup_restore;

  /// No description provided for @vault_import_backup_desc.
  ///
  /// In en, this message translates to:
  /// **'Restore vault from a backup (.zip)'**
  String get vault_import_backup_desc;

  /// No description provided for @vault_uninstall_warning_title.
  ///
  /// In en, this message translates to:
  /// **'Uninstall warning'**
  String get vault_uninstall_warning_title;

  /// No description provided for @vault_uninstall_warning.
  ///
  /// In en, this message translates to:
  /// **'Uninstalling the app clears sandbox-encrypted files. Export a backup first.'**
  String get vault_uninstall_warning;

  /// No description provided for @vault_backup_exported.
  ///
  /// In en, this message translates to:
  /// **'Backup exported to'**
  String get vault_backup_exported;

  /// No description provided for @vault_backup_imported.
  ///
  /// In en, this message translates to:
  /// **'Items imported'**
  String get vault_backup_imported;

  /// No description provided for @vault_export_failed.
  ///
  /// In en, this message translates to:
  /// **'Backup export failed'**
  String get vault_export_failed;

  /// No description provided for @vault_import_failed.
  ///
  /// In en, this message translates to:
  /// **'Backup import failed'**
  String get vault_import_failed;

  /// Slider label
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get ui_font_size;

  /// Slider label
  ///
  /// In en, this message translates to:
  /// **'Line width'**
  String get ui_line_width;

  /// archive_viewer_screen.dart failed to open an item in archive
  ///
  /// In en, this message translates to:
  /// **'Cannot open: {e}'**
  String archive_open_failed_with_reason(String e);

  /// archive_viewer_screen.dart failed to extract an item out of archive
  ///
  /// In en, this message translates to:
  /// **'Extraction failed: {e}'**
  String archive_extract_failed_with_reason(String e);

  /// archive_viewer_screen.dart specific message for empty/unsupported archive entries
  ///
  /// In en, this message translates to:
  /// **'File is empty or cannot be decompressed (it may be too large, corrupted, or use an unsupported compression format)'**
  String get archive_unsupported_format;

  /// vault backup UI string
  ///
  /// In en, this message translates to:
  /// **'The backup file will be saved to the following location:'**
  String get vault_export_backup_confirm;

  /// vault backup UI string
  ///
  /// In en, this message translates to:
  /// **'Only .zip backup files are supported'**
  String get vault_import_only_zip;

  /// vault backup UI string
  ///
  /// In en, this message translates to:
  /// **'This backup uses a different password. Please re-unlock the vault with the password used when the backup was created'**
  String get vault_import_password_hint;

  /// vault backup UI string
  ///
  /// In en, this message translates to:
  /// **'Open the folder where the backup is saved?'**
  String get vault_open_backup_location;

  /// No description provided for @open_file.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open_file;

  /// No description provided for @open_in_location.
  ///
  /// In en, this message translates to:
  /// **'Open file location'**
  String get open_in_location;

  /// No description provided for @open_with_title.
  ///
  /// In en, this message translates to:
  /// **'Open with'**
  String get open_with_title;

  /// No description provided for @open_with_no_apps.
  ///
  /// In en, this message translates to:
  /// **'No apps found that can open this file'**
  String get open_with_no_apps;

  /// Title for share permission prompt
  ///
  /// In en, this message translates to:
  /// **'Permission required'**
  String get share_permission_title;

  /// Message for share permission prompt
  ///
  /// In en, this message translates to:
  /// **'Z3nF113 does not have permission to access this file. Please share it again or grant permission and retry.'**
  String get share_permission_message;

  /// No description provided for @qqGroup.
  ///
  /// In en, this message translates to:
  /// **'QQ Group: 792408214'**
  String get qqGroup;

  /// No description provided for @emailCopied.
  ///
  /// In en, this message translates to:
  /// **'Email copied to clipboard'**
  String get emailCopied;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Scanning with VirusTotal (hash lookup)...'**
  String get vt_scanning;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Uploading to VirusTotal and waiting for analysis, about 1-2 minutes...'**
  String get vt_uploading;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Scan result: Safe'**
  String get vt_safe_title;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Scan result: Risk detected'**
  String get vt_risk_title;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Scan result: Not in database'**
  String get vt_unknown_title;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Malicious engines: {n}'**
  String vt_malicious_count(Object n);

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Suspicious engines: {n}'**
  String vt_suspicious_count(Object n);

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Harmless engines: {n}'**
  String vt_harmless_count(Object n);

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Undetected engines: {n}'**
  String vt_undetected_count(Object n);

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'This file is not in the VirusTotal database yet. You can upload it for a full scan, or skip and continue installing.'**
  String get vt_not_found_msg;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Scan failed: {error}'**
  String vt_scan_failed(Object error);

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'No VirusTotal API Key configured. Skipped scan and installed directly. Configure it in Settings to enable pre-install scanning.'**
  String get vt_no_key_msg;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Install anyway'**
  String get vt_continue_install;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Upload for full scan'**
  String get vt_upload_scan;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'View full report'**
  String get vt_open_report;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'VirusTotal API Key'**
  String get vt_apikey_title;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Scan APKs for safety before installing (free key at virustotal.com)'**
  String get vt_apikey_subtitle;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Configure VirusTotal API Key'**
  String get vt_apikey_dialog_title;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Paste your API key (free tier: 4 requests/min)'**
  String get vt_apikey_hint;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get vt_save;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'VirusTotal API key saved'**
  String get vt_key_saved;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Invalid API key, please check and retry'**
  String get vt_key_invalid;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Configured ({mask})'**
  String vt_key_masked(Object mask);

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Scanning APK with VirusTotal...'**
  String get vt_scan_before_install;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get vt_skip;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get vt_retry;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get vt_cancel;

  /// virustotal scan
  ///
  /// In en, this message translates to:
  /// **'Waiting for VirusTotal analysis...'**
  String get vt_analyzing;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'APK Installation Security Scan'**
  String get vt_settings_title;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'Automatically detect malware before installing APK (powered by VirusTotal)'**
  String get vt_settings_subtitle;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'What is this?'**
  String get vt_what_is_title;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'When enabled, files are automatically scanned with VirusTotal for malware before installing an APK. Without an API key, installation works exactly as before and is not affected.'**
  String get vt_what_is_desc;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'API Key'**
  String get vt_api_key_label;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'Configured'**
  String get vt_current_key_configured;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'Not configured'**
  String get vt_not_configured;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'Paste your VirusTotal API key'**
  String get vt_api_key_hint;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'Save & verify'**
  String get vt_save_key;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'How to get an API key?'**
  String get vt_how_to_get_title;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'1. Open virustotal.com and sign in (free registration with a Google account)'**
  String get vt_step_1;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'2. Tap your avatar in the top-right corner, then select \"API key\"'**
  String get vt_step_2;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'3. Tap the copy icon to copy your API key'**
  String get vt_step_3;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'4. Return to this page and paste it into the field above'**
  String get vt_step_4;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'5. Tap \"Save & verify\"; an invalid key will be flagged'**
  String get vt_step_5;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'Open website'**
  String get vt_open_vt;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'Free account limit: 4 requests/minute, enough for everyday installation scans.'**
  String get vt_limit_note;

  /// virustotal settings
  ///
  /// In en, this message translates to:
  /// **'Privacy note: by default only the file hash is uploaded for lookup, not the file itself; files are only uploaded when you actively choose \"Upload for full scan\".'**
  String get vt_privacy_note;

  /// virustotal settings / silent install
  ///
  /// In en, this message translates to:
  /// **'Silent install'**
  String get vt_silent_install;

  /// virustotal settings / silent install
  ///
  /// In en, this message translates to:
  /// **'Root or Shizuku access detected — installations proceed without confirmation'**
  String get vt_silent_install_ready;

  /// virustotal settings / silent install
  ///
  /// In en, this message translates to:
  /// **'Requires Root or Shizuku permission to enable'**
  String get vt_silent_install_requires;

  /// virustotal settings / silent install
  ///
  /// In en, this message translates to:
  /// **'Installation succeeded'**
  String get vt_install_success;

  /// virustotal settings / keep apk
  ///
  /// In en, this message translates to:
  /// **'Keep APK after install'**
  String get vt_keep_apk;

  /// virustotal settings / keep apk
  ///
  /// In en, this message translates to:
  /// **'Copy a temp copy before install to prevent the system installer from deleting the source APK'**
  String get vt_keep_apk_desc;

  /// apk open mode: apk_open_mode_title
  ///
  /// In en, this message translates to:
  /// **'APK open method'**
  String get apk_open_mode_title;

  /// apk open mode: apk_open_mode_desc
  ///
  /// In en, this message translates to:
  /// **'Use the system chooser to open APKs so third-party installers like InstallerX can handle them; off uses the built-in installer.'**
  String get apk_open_mode_desc;

  /// virustotal scan dialog buttons
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get vt_install;

  /// virustotal scan dialog buttons
  ///
  /// In en, this message translates to:
  /// **'Install directly'**
  String get vt_direct_install;

  /// biometric prompt messages
  ///
  /// In en, this message translates to:
  /// **'Verify your fingerprint to continue'**
  String get biometric_verify_hint;

  /// biometric prompt messages
  ///
  /// In en, this message translates to:
  /// **'Verify fingerprint to unlock the vault'**
  String get biometric_reason_vault;

  /// biometric prompt messages
  ///
  /// In en, this message translates to:
  /// **'Verify fingerprint to pass Remote Guard'**
  String get biometric_reason_remote_guard;

  /// biometric prompt messages
  ///
  /// In en, this message translates to:
  /// **'Verify fingerprint to enter the app'**
  String get biometric_reason_app_lock;

  /// apk install settings page title and subtitle
  ///
  /// In en, this message translates to:
  /// **'APK Install Settings'**
  String get vt_install_settings_title;

  /// apk install settings page title and subtitle
  ///
  /// In en, this message translates to:
  /// **'Silent install, keep installer, security scan'**
  String get vt_install_settings_subtitle;

  /// category noise filter (ui_noise_filter_images_subtitle)
  ///
  /// In en, this message translates to:
  /// **'Hide icons & tiny images (<30KB)'**
  String get ui_noise_filter_images_subtitle;

  /// category noise filter (ui_noise_filter_videos_subtitle)
  ///
  /// In en, this message translates to:
  /// **'Hide short clips & fragments (<1MB)'**
  String get ui_noise_filter_videos_subtitle;

  /// category noise filter (ui_noise_filter_screenshots_subtitle)
  ///
  /// In en, this message translates to:
  /// **'Hide notification & shortcut icons (<5KB)'**
  String get ui_noise_filter_screenshots_subtitle;

  /// category noise filter (ui_noise_filter_audios_subtitle)
  ///
  /// In en, this message translates to:
  /// **'Hide sound effects, alerts & recordings (<60s)'**
  String get ui_noise_filter_audios_subtitle;

  /// category noise filter (ui_noise_filter_documents_subtitle)
  ///
  /// In en, this message translates to:
  /// **'Hide broken/empty documents (0KB)'**
  String get ui_noise_filter_documents_subtitle;

  /// category noise filter (ui_noise_filter_archives_subtitle)
  ///
  /// In en, this message translates to:
  /// **'Hide broken/empty archives (<100B)'**
  String get ui_noise_filter_archives_subtitle;

  /// category noise filter (ui_noise_filter_downloads_subtitle)
  ///
  /// In en, this message translates to:
  /// **'Hide broken/empty downloads (0KB)'**
  String get ui_noise_filter_downloads_subtitle;

  /// category noise filter (ui_noise_filter_apks_subtitle)
  ///
  /// In en, this message translates to:
  /// **'Hide broken/tiny APKs (<100KB)'**
  String get ui_noise_filter_apks_subtitle;

  /// media filter screen (ui_media_filter_title)
  ///
  /// In en, this message translates to:
  /// **'Filter Settings'**
  String get ui_media_filter_title;

  /// media filter screen (ui_media_filter_description)
  ///
  /// In en, this message translates to:
  /// **'Customize file filtering conditions for this category'**
  String get ui_media_filter_description;

  /// media filter screen (ui_media_filter_master_switch)
  ///
  /// In en, this message translates to:
  /// **'Enable Smart Filter'**
  String get ui_media_filter_master_switch;

  /// media filter screen (ui_media_filter_master_hint)
  ///
  /// In en, this message translates to:
  /// **'When enabled, small files, short videos/audios and other noise will be filtered by the rules below'**
  String get ui_media_filter_master_hint;

  /// media filter screen (ui_media_filter_rules)
  ///
  /// In en, this message translates to:
  /// **'Filter Rules'**
  String get ui_media_filter_rules;

  /// media filter screen (ui_media_filter_restore_default)
  ///
  /// In en, this message translates to:
  /// **'Restore Default'**
  String get ui_media_filter_restore_default;

  /// category settings screen (ui_category_settings_title)
  ///
  /// In en, this message translates to:
  /// **'Category settings'**
  String get ui_category_settings_title;

  /// category settings screen description (ui_category_settings_description)
  ///
  /// In en, this message translates to:
  /// **'Manage filter rules and scan locations for this category'**
  String get ui_category_settings_description;

  /// category settings - blocked folders
  ///
  /// In en, this message translates to:
  /// **'Blocked folders'**
  String get ui_excluded_folders_title;

  /// category settings - blocked folders
  ///
  /// In en, this message translates to:
  /// **'No blocked folders yet. After adding, this category will no longer scan files in that folder'**
  String get ui_excluded_folders_empty;

  /// category settings - blocked folders
  ///
  /// In en, this message translates to:
  /// **'Add blocked folder'**
  String get ui_add_excluded_folder;

  /// category settings - blocked folders
  ///
  /// In en, this message translates to:
  /// **'Remove block'**
  String get ui_remove_excluded_folder;

  /// apk bundle install - extracting dialog
  ///
  /// In en, this message translates to:
  /// **'Extracting…'**
  String get vt_extracting;

  /// apk bundle install - no apk found in bundle
  ///
  /// In en, this message translates to:
  /// **'No installable APK found in the bundle'**
  String get vt_no_apk_in_bundle;

  /// apk bundle install - cannot launch split installer
  ///
  /// In en, this message translates to:
  /// **'Unable to launch split APK installer'**
  String get vt_split_installer_launch_failed;

  /// apk bundle install - extract failed prefix
  ///
  /// In en, this message translates to:
  /// **'Failed to extract package: '**
  String get vt_extract_failed;

  /// virus total - cannot open report link
  ///
  /// In en, this message translates to:
  /// **'Unable to open report link'**
  String get vt_open_report_failed;

  /// silent install fallback to system installer notice
  ///
  /// In en, this message translates to:
  /// **'Silent install attempted but lacked permission; using the system installer'**
  String get vt_silent_fallback;

  /// File browser action bar: go back in navigation history
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get ui_nav_back;

  /// File browser action bar: go forward in navigation history
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get ui_nav_forward;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get ui_custom_theme;

  /// Custom theme color picker: ui_preset_colors
  ///
  /// In en, this message translates to:
  /// **'Preset Colors'**
  String get ui_preset_colors;

  /// crypt: crypt_settings_title
  ///
  /// In en, this message translates to:
  /// **'Password Configuration'**
  String get crypt_settings_title;

  /// No description provided for @vault_config_password.
  ///
  /// In en, this message translates to:
  /// **'Password Configuration'**
  String get vault_config_password;

  /// issue 83 dual route: dual_host_title
  ///
  /// In en, this message translates to:
  /// **'Dual route (remote access)'**
  String get dual_host_title;

  /// issue 83 dual route: dual_host_desc
  ///
  /// In en, this message translates to:
  /// **'The primary address connects directly over the local network (LAN). If it is unreachable within 1.2 s, Z3nF113 switches to the fallback address below.'**
  String get dual_host_desc;

  /// issue 83 dual route: dual_host_fallback_host
  ///
  /// In en, this message translates to:
  /// **'Fallback remote address (e.g. Tailscale IP)'**
  String get dual_host_fallback_host;

  /// issue 83 dual route: dual_host_fallback_port
  ///
  /// In en, this message translates to:
  /// **'Fallback port'**
  String get dual_host_fallback_port;

  /// issue 83 dual route: dual_host_use_proxy
  ///
  /// In en, this message translates to:
  /// **'Use SOCKS5 proxy for the fallback address'**
  String get dual_host_use_proxy;

  /// issue 83 dual route: dual_host_route_indicator
  ///
  /// In en, this message translates to:
  /// **'Show route status indicator'**
  String get dual_host_route_indicator;

  /// issue 83 dual route: dual_host_route_indicator_desc
  ///
  /// In en, this message translates to:
  /// **'Green home = LAN direct, blue tunnel = SOCKS5, yellow sync = probing'**
  String get dual_host_route_indicator_desc;

  /// issue 83 dual route: dual_host_vpn_indicator
  ///
  /// In en, this message translates to:
  /// **'Show VPN badge when a system VPN is active'**
  String get dual_host_vpn_indicator;

  /// issue 83 dual route: dual_host_vpn_indicator_desc
  ///
  /// In en, this message translates to:
  /// **'Compact VPN badge at the top-left of the connection icon'**
  String get dual_host_vpn_indicator_desc;

  /// issue 83 dual route: dual_host_ping_interval
  ///
  /// In en, this message translates to:
  /// **'NAS probe interval'**
  String get dual_host_ping_interval;

  /// issue 83 dual route: dual_host_seconds
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get dual_host_seconds;

  /// issue 83 dual route: remote_shortcut_pin_title
  ///
  /// In en, this message translates to:
  /// **'Add to home screen'**
  String get remote_shortcut_pin_title;

  /// issue 83 dual route: remote_shortcut_pin_sent
  ///
  /// In en, this message translates to:
  /// **'Shortcut request for \"{name}\" sent to the home screen'**
  String remote_shortcut_pin_sent(String name);

  /// issue 83 dual route: remote_intent_dialog_title
  ///
  /// In en, this message translates to:
  /// **'Automation Intent (MacroDroid)'**
  String get remote_intent_dialog_title;

  /// issue 83 dual route: remote_intent_dialog_body_intent
  ///
  /// In en, this message translates to:
  /// **'1. Use a “Send Intent” action:\n• Target: Activity\n• Package and class: leave empty\n• Extras — type “String”:'**
  String get remote_intent_dialog_body_intent;

  /// issue 83 dual route: remote_intent_dialog_body_url
  ///
  /// In en, this message translates to:
  /// **'2. Or via “Open URL”:'**
  String get remote_intent_dialog_body_url;

  /// issue 83 dual route: remote_intent_label_action
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get remote_intent_label_action;

  /// issue 83 dual route: remote_intent_label_conn_id
  ///
  /// In en, this message translates to:
  /// **'Extra 1: connection_id (name or ID)'**
  String get remote_intent_label_conn_id;

  /// issue 83 dual route: remote_intent_label_remote_path
  ///
  /// In en, this message translates to:
  /// **'Extra 2: remote_path (target folder path)'**
  String get remote_intent_label_remote_path;

  /// issue 83 dual route: remote_intent_label_uri
  ///
  /// In en, this message translates to:
  /// **'URI link'**
  String get remote_intent_label_uri;

  /// issue 83 dual route: remote_shortcut_open_failed
  ///
  /// In en, this message translates to:
  /// **'Failed to open {name}: {error}'**
  String remote_shortcut_open_failed(String name, String error);

  /// issue 83 feedback: transfer_mode_title
  ///
  /// In en, this message translates to:
  /// **'Sequential file transfer'**
  String get transfer_mode_title;

  /// issue 83 feedback: transfer_mode_desc
  ///
  /// In en, this message translates to:
  /// **'When enabled, files are uploaded one by one and each is committed to the server immediately, so files already finished survive a dropped connection (great on mobile data / VPN tunnels); disabled = concurrent uploads for maximum speed'**
  String get transfer_mode_desc;

  /// issue 83 feedback: remote_download_progress
  ///
  /// In en, this message translates to:
  /// **'Downloading to local cache'**
  String get remote_download_progress;

  /// changelog 2.1.1: cl211_features
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get cl211_features;

  /// changelog 2.1.1: cl211_feat_1
  ///
  /// In en, this message translates to:
  /// **'Custom app icon from your own image: Settings → Appearance & Theme → App Icon. After picking an image you can add it to the home screen as a shortcut or as a 1x1 widget. Also fixed the case where it reported \"added\" without actually adding anything; if your launcher blocks shortcuts, use the widget instead.'**
  String get cl211_feat_1;

  /// changelog 2.1.1: cl211_feat_2
  ///
  /// In en, this message translates to:
  /// **'Delete confirmation can now be disabled: the delete dialog has a \"Don\'t ask again\" checkbox, and Settings → File Operations & Viewers has a \"Confirm before deleting\" switch.'**
  String get cl211_feat_2;

  /// changelog 2.1.1: cl211_ui
  ///
  /// In en, this message translates to:
  /// **'UI & Interaction'**
  String get cl211_ui;

  /// changelog 2.1.1: cl211_ui_1
  ///
  /// In en, this message translates to:
  /// **'All progress dialogs now use a dual ring: outer ring for overall progress, inner green ring for the current file. Covers copy/cut, compress/extract, encrypt/decrypt, vault import & restore, and category backup.'**
  String get cl211_ui_1;

  /// changelog 2.1.1: cl211_ui_2
  ///
  /// In en, this message translates to:
  /// **'Video playback controls are smaller and moved down just above the progress bar, so they no longer cover the center of the picture.'**
  String get cl211_ui_2;

  /// changelog 2.1.1: cl211_ui_3
  ///
  /// In en, this message translates to:
  /// **'Vault in-place encryption list gains a \"Remove\" action — it only hides the entry, the encrypted file on disk is untouched.'**
  String get cl211_ui_3;

  /// changelog 2.1.1: cl211_fixes
  ///
  /// In en, this message translates to:
  /// **'Fixes'**
  String get cl211_fixes;

  /// changelog 2.1.1: cl211_fix_1
  ///
  /// In en, this message translates to:
  /// **'Fixed black screen (audio only, no picture) on some devices, caused by a renderer compatibility issue introduced in 1.1.42. Rendering now uses the universally compatible path, and playback automatically falls back to software decoding when hardware decoding misbehaves.'**
  String get cl211_fix_1;

  /// changelog 2.1.1: cl211_fix_2
  ///
  /// In en, this message translates to:
  /// **'Fixed remote video playback over SMB / FTP / SFTP that stalled every few seconds, and the progress bar jumping back to the start after seeking.'**
  String get cl211_fix_2;

  /// changelog 2.1.1: cl211_fix_3
  ///
  /// In en, this message translates to:
  /// **'Fixed FTP occasionally taking a very long time to open or go up a directory.'**
  String get cl211_fix_3;

  /// changelog 2.1.1: cl211_fix_4
  ///
  /// In en, this message translates to:
  /// **'Fixed compression of large or many files hanging at 100%: ZIP compression is now streamed file by file, greatly reducing memory use while progress keeps advancing.'**
  String get cl211_fix_4;

  /// changelog 2.1.1: cl211_fix_5
  ///
  /// In en, this message translates to:
  /// **'Fixed the music player showing every track as \"FLAC x 24-bit\"; the real format is shown now, plus actual bit depth for lossless formats.'**
  String get cl211_fix_5;

  /// changelog 2.1.1: cl211_fix_6
  ///
  /// In en, this message translates to:
  /// **'Fixed plain (unencrypted) files wrongly asking for the vault password after configuring the vault or encrypting in place.'**
  String get cl211_fix_6;

  /// changelog 2.1.1: cl211_fix_7
  ///
  /// In en, this message translates to:
  /// **'Fixed two vault messages: a wrong password used to say \"please set the master password first\"; encrypt/decrypt result toasts were still Chinese in non-Chinese locales.'**
  String get cl211_fix_7;

  /// v2.1.2 changelog: cl212_features
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get cl212_features;

  /// v2.1.2 changelog: cl212_feat_1
  ///
  /// In en, this message translates to:
  /// **'Switchable APK open method: Settings -> APK Install Settings gains an \"APK open method\" option to choose between the built-in installer and the system chooser. With the system chooser, Z3nF113 no longer intercepts APK opens, so Shizuku-based third-party installers such as InstallerX and InstallWithOptions can take over - no more long-pressing each file to pick \"Open with\" when installing in bulk.'**
  String get cl212_feat_1;

  /// v2.1.2 changelog: cl212_ui
  ///
  /// In en, this message translates to:
  /// **'UI & Interaction'**
  String get cl212_ui;

  /// v2.1.2 changelog: cl212_ui_1
  ///
  /// In en, this message translates to:
  /// **'Wider \"Size & Spacing\" range: the card spacing slider now goes down to -50% (previously 40% minimum). At 0% card borders touch; negative values overlap adjacent card borders into a single line. The default is now 0% (new installs start flush; existing settings are kept).'**
  String get cl212_ui_1;

  /// v2.1.2 changelog: cl212_ui_2
  ///
  /// In en, this message translates to:
  /// **'Custom shortcut dialog: \"Icon shape\" and \"Columns per row\" are now dropdowns instead of side-by-side buttons, for a more compact layout.'**
  String get cl212_ui_2;

  /// v2.1.2 changelog: cl212_fixes
  ///
  /// In en, this message translates to:
  /// **'Fixes'**
  String get cl212_fixes;

  /// v2.1.2 changelog: cl212_fix_1
  ///
  /// In en, this message translates to:
  /// **'Fingerprint unlock now defaults to off: after install, fingerprint unlock under Settings -> Security is off until you turn it on, so biometric unlock is no longer enabled automatically.'**
  String get cl212_fix_1;

  /// v2.1.2 changelog: cl212_fix_2
  ///
  /// In en, this message translates to:
  /// **'Fixed being unable to reconfigure the APK security-scan API key: previously, once a key was saved, turning the switch off then on would not reopen the config page. The config page now opens both from the switch and by tapping the card.'**
  String get cl212_fix_2;

  /// v2.1.2 changelog: cl212_fix_3
  ///
  /// In en, this message translates to:
  /// **'Fixed \"permission denied\" from silent install even with Shizuku authorized: the Shizuku path now installs through a system PackageInstaller session instead of the shell install command that some systems block; the root path no longer passes an unnecessary downgrade flag.'**
  String get cl212_fix_3;

  /// v2.1.3 changelog: cl213_fixes
  ///
  /// In en, this message translates to:
  /// **'Bug fixes'**
  String get cl213_fixes;

  /// v2.1.3 changelog: cl213_feat_2
  ///
  /// In en, this message translates to:
  /// **'Remote “always open with” choice is now remembered: once you choose to always open remote files with this app or an external app, files of the same type open directly without asking again.'**
  String get cl213_feat_2;

  /// v2.1.3 changelog: cl213_fix_1
  ///
  /// In en, this message translates to:
  /// **'Fixed: swiping left/right in the remote image viewer only cycled through already downloaded images. It now browses the other images of the current remote folder and downloads them on demand.'**
  String get cl213_fix_1;

  /// v2.1.3 changelog: cl213_fix_2
  ///
  /// In en, this message translates to:
  /// **'Fixed: some screens (e.g. the connection test dialog) showed Chinese text in Korean, Japanese, German and other languages because those values were never translated. All are now translated.'**
  String get cl213_fix_2;

  /// v2.1.3 changelog: cl213_fix_3
  ///
  /// In en, this message translates to:
  /// **'Fixed: Traditional Chinese (Taiwan) displayed Simplified Chinese for many texts.'**
  String get cl213_fix_3;

  /// v2.1.3 changelog: cl213_features
  ///
  /// In en, this message translates to:
  /// **'Remote browsing & error messages'**
  String get cl213_features;

  /// v2.1.3 changelog: cl213_feat_1
  ///
  /// In en, this message translates to:
  /// **'Remote client errors (FTP / WebDAV / SFTP / SMB) now show clear, localized messages instead of raw English exceptions - e.g. connection failed, login failed, timeout, permission denied, file not found - so failures are easier to understand.'**
  String get cl213_feat_1;

  /// v2.1.3 remote error localization: remote_err_cancelled
  ///
  /// In en, this message translates to:
  /// **'Operation cancelled'**
  String get remote_err_cancelled;

  /// v2.1.3 remote error localization: remote_err_auth
  ///
  /// In en, this message translates to:
  /// **'Login failed: wrong username or password. If using a key, check the private key and its passphrase.'**
  String get remote_err_auth;

  /// v2.1.3 remote error localization: remote_err_not_connected
  ///
  /// In en, this message translates to:
  /// **'Not connected to the server. Connect first and try again.'**
  String get remote_err_not_connected;

  /// v2.1.3 remote error localization: remote_err_not_found
  ///
  /// In en, this message translates to:
  /// **'The file or folder does not exist (it may have been moved or deleted).'**
  String get remote_err_not_found;

  /// v2.1.3 remote error localization: remote_err_timeout
  ///
  /// In en, this message translates to:
  /// **'Connection timed out: the server responded too slowly or the network is unstable. Please try again.'**
  String get remote_err_timeout;

  /// v2.1.3 remote error localization: remote_err_connection
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the server: check the address, port, network, and that the server is running.'**
  String get remote_err_connection;

  /// v2.1.3 remote error localization: remote_err_reconnect
  ///
  /// In en, this message translates to:
  /// **'The connection to the server was lost and is trying to reconnect.'**
  String get remote_err_reconnect;

  /// v2.1.3 remote error localization: remote_err_download
  ///
  /// In en, this message translates to:
  /// **'Download failed. Check the network and try again.'**
  String get remote_err_download;

  /// v2.1.3 remote error localization: remote_err_upload
  ///
  /// In en, this message translates to:
  /// **'Upload failed. Check the network and try again.'**
  String get remote_err_upload;

  /// v2.1.3 remote error localization: remote_err_delete
  ///
  /// In en, this message translates to:
  /// **'Delete failed. Please try again.'**
  String get remote_err_delete;

  /// v2.1.3 remote error localization: remote_err_rename
  ///
  /// In en, this message translates to:
  /// **'Rename failed. Please try again.'**
  String get remote_err_rename;

  /// v2.1.3 remote error localization: remote_err_create_dir
  ///
  /// In en, this message translates to:
  /// **'Failed to create folder. Please try again.'**
  String get remote_err_create_dir;

  /// v2.1.3 remote error localization: remote_err_dir_open
  ///
  /// In en, this message translates to:
  /// **'Cannot open this folder. Make sure you have access.'**
  String get remote_err_dir_open;

  /// v2.1.3 remote error localization: remote_err_server
  ///
  /// In en, this message translates to:
  /// **'The server returned an error (status code {code}). Contact the server admin.'**
  String remote_err_server(Object code);

  /// v2.1.3 remote error localization: remote_err_generic
  ///
  /// In en, this message translates to:
  /// **'Operation failed. Please try again.'**
  String get remote_err_generic;

  /// app icon: app_icon_add_title
  ///
  /// In en, this message translates to:
  /// **'Add to home screen'**
  String get app_icon_add_title;

  /// app icon: app_icon_add_body
  ///
  /// In en, this message translates to:
  /// **'Android does not allow replacing the app icon with an external image. Use one of the options below to place your custom image on the home screen:'**
  String get app_icon_add_body;

  /// app icon: app_icon_add_shortcut
  ///
  /// In en, this message translates to:
  /// **'Shortcut'**
  String get app_icon_add_shortcut;

  /// app icon: app_icon_add_shortcut_desc
  ///
  /// In en, this message translates to:
  /// **'Adds a launch icon using your custom image'**
  String get app_icon_add_shortcut_desc;

  /// app icon: app_icon_add_widget
  ///
  /// In en, this message translates to:
  /// **'Home screen widget'**
  String get app_icon_add_widget;

  /// app icon: app_icon_add_widget_desc
  ///
  /// In en, this message translates to:
  /// **'A 1×1 widget, works with every launcher'**
  String get app_icon_add_widget_desc;

  /// app icon: app_icon_add_change_image
  ///
  /// In en, this message translates to:
  /// **'Change image'**
  String get app_icon_add_change_image;

  /// app icon: app_icon_add_change_image_desc
  ///
  /// In en, this message translates to:
  /// **'Pick another image to use as the icon'**
  String get app_icon_add_change_image_desc;

  /// app icon: app_icon_add_cancelled
  ///
  /// In en, this message translates to:
  /// **'Not added: cancelled'**
  String get app_icon_add_cancelled;

  /// app icon: app_icon_add_unsupported
  ///
  /// In en, this message translates to:
  /// **'Your launcher does not support adding automatically — long-press the home screen to add it manually'**
  String get app_icon_add_unsupported;

  /// vault/crypt: vault_encrypt_done
  ///
  /// In en, this message translates to:
  /// **'Encryption successful'**
  String get vault_encrypt_done;

  /// vault/crypt: vault_decrypt_done
  ///
  /// In en, this message translates to:
  /// **'Decryption successful'**
  String get vault_decrypt_done;

  /// vault/crypt: vault_encrypt_partial
  ///
  /// In en, this message translates to:
  /// **'Encryption finished: {success} succeeded, {failed} failed'**
  String vault_encrypt_partial(Object failed, Object success);

  /// vault/crypt: vault_decrypt_partial
  ///
  /// In en, this message translates to:
  /// **'Decryption finished: {success} succeeded, {failed} failed'**
  String vault_decrypt_partial(Object failed, Object success);

  /// vault/crypt: vault_no_encrypted_selected
  ///
  /// In en, this message translates to:
  /// **'No encrypted items selected'**
  String get vault_no_encrypted_selected;

  /// vault/crypt: vault_decrypt_confirm_multi_desc
  ///
  /// In en, this message translates to:
  /// **'Decrypt {count} selected files? They will be restored to normal files after decryption.'**
  String vault_decrypt_confirm_multi_desc(Object count);

  /// vault/crypt: vault_removed_from_list
  ///
  /// In en, this message translates to:
  /// **'Removed from list'**
  String get vault_removed_from_list;

  /// changelog 2.1.0: cl210_feat_6
  ///
  /// In en, this message translates to:
  /// **'Decibel meter: open it from the toolbox or the side drawer to measure ambient noise in real time, with a live noise curve, a verdict for your surroundings and notes on how the level affects hearing.'**
  String get cl210_feat_6;

  /// changelog 2.1.0: cl210_features
  ///
  /// In en, this message translates to:
  /// **'New features'**
  String get cl210_features;

  /// changelog 2.1.0: cl210_feat_1
  ///
  /// In en, this message translates to:
  /// **'Background video playback: a new \"Play in background\" entry keeps playback running after you leave the player, with play, pause and progress controls in the notification.'**
  String get cl210_feat_1;

  /// changelog 2.1.0: cl210_feat_2
  ///
  /// In en, this message translates to:
  /// **'Video sleep timer: stop playback after 15, 30, 45 or 60 minutes; a set timer can be cancelled at any time.'**
  String get cl210_feat_2;

  /// changelog 2.1.0: cl210_feat_3
  ///
  /// In en, this message translates to:
  /// **'Open with for folders: this entry used to appear for files only, and now works in grid, list and dual-pane views.'**
  String get cl210_feat_3;

  /// changelog 2.1.0: cl210_feat_4
  ///
  /// In en, this message translates to:
  /// **'Properties everywhere: the three-dot menu in the browser, in Recents and in the category pages can all show the properties of a file or folder.'**
  String get cl210_feat_4;

  /// changelog 2.1.0: cl210_feat_5
  ///
  /// In en, this message translates to:
  /// **'The home folder can be cleared: a folder already set as home shows \"Cancel set as home\" in its menu.'**
  String get cl210_feat_5;

  /// changelog 2.1.0: cl210_ui
  ///
  /// In en, this message translates to:
  /// **'Interface and interaction'**
  String get cl210_ui;

  /// changelog 2.1.0: cl210_ui_1
  ///
  /// In en, this message translates to:
  /// **'The three-dot menu is now an icon grid: the icon sits above the label, long labels wrap to two lines, and items are laid out in three or four columns depending on their number.'**
  String get cl210_ui_1;

  /// changelog 2.1.0: cl210_ui_2
  ///
  /// In en, this message translates to:
  /// **'The browser and category menus now share one order, with \"Set as home\" sitting where \"Show in location\" is.'**
  String get cl210_ui_2;

  /// changelog 2.1.0: cl210_ui_3
  ///
  /// In en, this message translates to:
  /// **'Better alignment in the icon grid: when long translated labels wrap, the icons in a row still stay on the same horizontal line.'**
  String get cl210_ui_3;

  /// changelog 2.1.0: cl210_ui_4
  ///
  /// In en, this message translates to:
  /// **'The three-dot button on files and folders is now vertical, in grid, list and compact views.'**
  String get cl210_ui_4;

  /// changelog 2.1.0: cl210_ui_5
  ///
  /// In en, this message translates to:
  /// **'Video playback: swiping to seek no longer interrupts playback, and the lock button moved to the middle of the left edge where it stays visible.'**
  String get cl210_ui_5;

  /// changelog 2.1.0: cl210_fixes
  ///
  /// In en, this message translates to:
  /// **'Fixes'**
  String get cl210_fixes;

  /// changelog 2.1.0: cl210_fix_1
  ///
  /// In en, this message translates to:
  /// **'Fixed files, folders and archives not being created inside restricted Android/data and Android/obb folders: the write path strategy was corrected and permission is now granted per app folder.'**
  String get cl210_fix_1;

  /// changelog 2.1.0: cl210_fix_2
  ///
  /// In en, this message translates to:
  /// **'Creation no longer fails silently: the reason is now shown, and creating directly in Android/data prompts you to open a specific app folder first.'**
  String get cl210_fix_2;

  /// changelog 2.1.0: cl210_fix_3
  ///
  /// In en, this message translates to:
  /// **'Fixed \"Pin to top\" in the category page multi-select menu doing nothing (the pin was saved but the list was never re-ordered), and corrected the menu label to \"Unpin\".'**
  String get cl210_fix_3;

  /// changelog 2.1.0: cl210_fix_4
  ///
  /// In en, this message translates to:
  /// **'Fixed \"Cancel set as home\" not working: the home setting was not actually cleared.'**
  String get cl210_fix_4;

  /// changelog 2.1.0: cl210_fix_5
  ///
  /// In en, this message translates to:
  /// **'Fixed \"Properties\" not responding on some pages.'**
  String get cl210_fix_5;

  /// changelog 2.0.0: cl200_notice
  ///
  /// In en, this message translates to:
  /// **'Version and package name change (please read)'**
  String get cl200_notice;

  /// changelog 2.0.0: cl200_notice_1
  ///
  /// In en, this message translates to:
  /// **'This release is 2.0.0 and the package name (application ID) changes from com.sequl.zenfile to com.sequl.zenfile2. Version 2.0 installs as a separate app and will not overwrite 1.x.'**
  String get cl200_notice_1;

  /// changelog 2.0.0: cl200_notice_2
  ///
  /// In en, this message translates to:
  /// **'Why: the vault encryption architecture has been reworked and is no longer compatible with vault data from older versions. A new package name lets both versions coexist, so an overwriting install cannot destroy your old vault data.'**
  String get cl200_notice_2;

  /// changelog 2.0.0: cl200_notice_3
  ///
  /// In en, this message translates to:
  /// **'Back up first: in the old version open Vault, then Backup / Restore, then Export backup; then in the new version open Vault, then Backup / Restore, then Import backup.'**
  String get cl200_notice_3;

  /// changelog 2.0.0: cl200_notice_4
  ///
  /// In en, this message translates to:
  /// **'Uninstall the old version only after you have confirmed the new one is complete. Sandbox-encrypted files live in the private app directory and are erased when the app is uninstalled, so never uninstall first.'**
  String get cl200_notice_4;

  /// changelog 2.0.0: cl200_notice_5
  ///
  /// In en, this message translates to:
  /// **'Because the package name changed, permissions granted per package such as Shizuku must be granted again in the new version.'**
  String get cl200_notice_5;

  /// changelog 2.0.0: cl200_vault
  ///
  /// In en, this message translates to:
  /// **'Vault'**
  String get cl200_vault;

  /// changelog 2.0.0: cl200_vault_1
  ///
  /// In en, this message translates to:
  /// **'Multiple password profiles: bind a different password profile to each folder. Encryption and decryption happen entirely on this device, and the master password and salt never leave it.'**
  String get cl200_vault_1;

  /// changelog 2.0.0: cl200_vault_2
  ///
  /// In en, this message translates to:
  /// **'Remote encrypted folders: link an rclone crypt folder on your cloud drive and browse it with plain names, with streaming playback for audio and video and no need to download the whole file.'**
  String get cl200_vault_2;

  /// changelog 2.0.0: cl200_vault_3
  ///
  /// In en, this message translates to:
  /// **'In-place encryption: files are encrypted where they are, so the location and folder structure stay unchanged. The browser adds a lock badge and other apps only see ciphertext names.'**
  String get cl200_vault_3;

  /// changelog 2.0.0: cl200_vault_4
  ///
  /// In en, this message translates to:
  /// **'Help page: the \"Activated\" badge in the top-right corner of the vault is replaced by a \"Help\" button that explains the highlights, basic operations and compatibility.'**
  String get cl200_vault_4;

  /// changelog 2.0.0: cl200_settings
  ///
  /// In en, this message translates to:
  /// **'Settings changes'**
  String get cl200_settings;

  /// changelog 2.0.0: cl200_settings_1
  ///
  /// In en, this message translates to:
  /// **'Security settings has moved from the vault home page to the Settings page, so every entry is now in one place.'**
  String get cl200_settings_1;

  /// changelog 2.0.0: cl200_fixes
  ///
  /// In en, this message translates to:
  /// **'Fixes and improvements'**
  String get cl200_fixes;

  /// changelog 2.0.0: cl200_fix_1
  ///
  /// In en, this message translates to:
  /// **'Fixed all files in a remote encrypted folder showing the unknown-format icon in the browser.'**
  String get cl200_fix_1;

  /// changelog 2.0.0: cl200_fix_2
  ///
  /// In en, this message translates to:
  /// **'Fixed remote encrypted audio and video failing to stream and images failing to render, which happened when a cloud drive does not report the file size and the decrypted size became 0.'**
  String get cl200_fix_2;

  /// changelog 2.0.0: cl200_fix_3
  ///
  /// In en, this message translates to:
  /// **'Fixed thumbnails never loading in remote encrypted folders.'**
  String get cl200_fix_3;

  /// changelog 2.0.0: cl200_fix_4
  ///
  /// In en, this message translates to:
  /// **'Improved streaming performance by removing a redundant network request per chunk, making playback and seeking of remote encrypted media much smoother.'**
  String get cl200_fix_4;

  /// vault help: vault_help
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get vault_help;

  /// vault help: vault_help_title
  ///
  /// In en, this message translates to:
  /// **'Vault Help'**
  String get vault_help_title;

  /// vault help: vault_help_intro
  ///
  /// In en, this message translates to:
  /// **'The vault uses the same crypt format as rclone. Encryption and decryption happen entirely on this device, and the key never leaves it.'**
  String get vault_help_intro;

  /// vault help: vault_help_highlights
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get vault_help_highlights;

  /// vault help: vault_help_hl1_title
  ///
  /// In en, this message translates to:
  /// **'Zero-knowledge encryption'**
  String get vault_help_hl1_title;

  /// vault help: vault_help_hl1_desc
  ///
  /// In en, this message translates to:
  /// **'The master password and salt stay on this device only, so no cloud service or third party can decrypt your files.'**
  String get vault_help_hl1_desc;

  /// vault help: vault_help_hl2_title
  ///
  /// In en, this message translates to:
  /// **'Works with rclone and OpenList'**
  String get vault_help_hl2_title;

  /// vault help: vault_help_hl2_desc
  ///
  /// In en, this message translates to:
  /// **'The same crypt format is used, so rclone on a computer can decrypt exactly the same files.'**
  String get vault_help_hl2_desc;

  /// vault help: vault_help_hl3_title
  ///
  /// In en, this message translates to:
  /// **'Multiple passwords, remote reading'**
  String get vault_help_hl3_title;

  /// vault help: vault_help_hl3_desc
  ///
  /// In en, this message translates to:
  /// **'Bind a different password profile to each folder, and browse or stream remote folders without downloading them first.'**
  String get vault_help_hl3_desc;

  /// vault help: vault_help_basics
  ///
  /// In en, this message translates to:
  /// **'Basic operations'**
  String get vault_help_basics;

  /// vault help: vault_help_b1_title
  ///
  /// In en, this message translates to:
  /// **'1. Set the master password first'**
  String get vault_help_b1_title;

  /// vault help: vault_help_b1_desc
  ///
  /// In en, this message translates to:
  /// **'Configure the master password and salt in Password profiles and memorise them; they are independent of the vault unlock password.'**
  String get vault_help_b1_desc;

  /// vault help: vault_help_b2_title
  ///
  /// In en, this message translates to:
  /// **'2. Encrypt files'**
  String get vault_help_b2_title;

  /// vault help: vault_help_b2_desc
  ///
  /// In en, this message translates to:
  /// **'Select files in the browser, tap Encrypt, then choose in-place or sandbox encryption.'**
  String get vault_help_b2_desc;

  /// vault help: vault_help_b3_title
  ///
  /// In en, this message translates to:
  /// **'3. View and open'**
  String get vault_help_b3_title;

  /// vault help: vault_help_b3_desc
  ///
  /// In en, this message translates to:
  /// **'Encrypted items are listed in the vault; tapping one decrypts it temporarily for preview.'**
  String get vault_help_b3_desc;

  /// vault help: vault_help_b4_title
  ///
  /// In en, this message translates to:
  /// **'4. Decrypt'**
  String get vault_help_b4_title;

  /// vault help: vault_help_b4_desc
  ///
  /// In en, this message translates to:
  /// **'Select an item and tap Decrypt to restore it as a normal file in its original place.'**
  String get vault_help_b4_desc;

  /// vault help: vault_help_b5_title
  ///
  /// In en, this message translates to:
  /// **'5. Back up and restore'**
  String get vault_help_b5_title;

  /// vault help: vault_help_b5_desc
  ///
  /// In en, this message translates to:
  /// **'Export a backup containing your encryption profiles from Backup / Restore before uninstalling the app.'**
  String get vault_help_b5_desc;

  /// vault help: vault_help_compat
  ///
  /// In en, this message translates to:
  /// **'Compatibility'**
  String get vault_help_compat;

  /// vault help: vault_help_c1_title
  ///
  /// In en, this message translates to:
  /// **'Encryption format'**
  String get vault_help_c1_title;

  /// vault help: vault_help_c1_desc
  ///
  /// In en, this message translates to:
  /// **'Content uses XSalsa20-Poly1305; names are EME-encrypted and encoded as base32/base64, optionally with a .bin suffix.'**
  String get vault_help_c1_desc;

  /// vault help: vault_help_c2_title
  ///
  /// In en, this message translates to:
  /// **'Cloud drives and sync'**
  String get vault_help_c2_title;

  /// vault help: vault_help_c2_desc
  ///
  /// In en, this message translates to:
  /// **'Ciphertext syncs fine with any drive or sync tool; the server only sees ciphertext and never the real file names.'**
  String get vault_help_c2_desc;

  /// vault help: vault_help_c3_title
  ///
  /// In en, this message translates to:
  /// **'Known limits'**
  String get vault_help_c3_title;

  /// vault help: vault_help_c3_desc
  ///
  /// In en, this message translates to:
  /// **'Encrypted names are much longer, so very long names may fail; rename only inside this app, since editing a ciphertext name makes it undecryptable.'**
  String get vault_help_c3_desc;

  /// vault help: vault_help_inplace
  ///
  /// In en, this message translates to:
  /// **'In-place encryption'**
  String get vault_help_inplace;

  /// vault help: vault_help_inplace_intro
  ///
  /// In en, this message translates to:
  /// **'In-place encryption encrypts files where they are: content and name are replaced by ciphertext, and the file stays in its original folder instead of moving into the private vault directory.'**
  String get vault_help_inplace_intro;

  /// vault help: vault_help_ip1_title
  ///
  /// In en, this message translates to:
  /// **'Relation to the original folder'**
  String get vault_help_ip1_title;

  /// vault help: vault_help_ip1_desc
  ///
  /// In en, this message translates to:
  /// **'Location and folder structure stay unchanged; encrypted files get a lock badge in the browser.'**
  String get vault_help_ip1_desc;

  /// vault help: vault_help_ip2_title
  ///
  /// In en, this message translates to:
  /// **'What other apps see'**
  String get vault_help_ip2_title;

  /// vault help: vault_help_ip2_desc
  ///
  /// In en, this message translates to:
  /// **'Other file managers and players only see meaningless ciphertext names and cannot open them, which is exactly the protection.'**
  String get vault_help_ip2_desc;

  /// vault help: vault_help_ip3_title
  ///
  /// In en, this message translates to:
  /// **'When to use it'**
  String get vault_help_ip3_title;

  /// vault help: vault_help_ip3_desc
  ///
  /// In en, this message translates to:
  /// **'When you want to keep the folder structure and let third-party cloud apps keep syncing those files.'**
  String get vault_help_ip3_desc;

  /// vault help: vault_help_ip4_title
  ///
  /// In en, this message translates to:
  /// **'Risks and advice'**
  String get vault_help_ip4_title;

  /// vault help: vault_help_ip4_desc
  ///
  /// In en, this message translates to:
  /// **'Encryption replaces the original file directly, so an interruption may leave partial files. Back up first and make sure the target folder is writable when decrypting.'**
  String get vault_help_ip4_desc;

  /// vault help: vault_help_notice
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get vault_help_notice;

  /// vault help: vault_help_n1
  ///
  /// In en, this message translates to:
  /// **'The password and salt already used for encrypted files cannot be changed; create a new profile if you need a different one.'**
  String get vault_help_n1;

  /// vault help: vault_help_n2
  ///
  /// In en, this message translates to:
  /// **'Sandbox-encrypted files live in the private app directory and are removed when the app is uninstalled.'**
  String get vault_help_n2;

  /// vault help: vault_help_n3
  ///
  /// In en, this message translates to:
  /// **'If the master password is forgotten, no encrypted file can be recovered, so always export a backup and keep it safe.'**
  String get vault_help_n3;

  /// crypt: vault_remote_encrypt
  ///
  /// In en, this message translates to:
  /// **'Remote Encryption'**
  String get vault_remote_encrypt;

  /// crypt: vault_import_source_title
  ///
  /// In en, this message translates to:
  /// **'Choose encryption source'**
  String get vault_import_source_title;

  /// crypt: vault_import_source_remote
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get vault_import_source_remote;

  /// crypt: vault_import_source_remote_desc
  ///
  /// In en, this message translates to:
  /// **'Link a remote encrypted folder, or encrypt local files and upload'**
  String get vault_import_source_remote_desc;

  /// crypt: vault_link_remote_crypt_desc
  ///
  /// In en, this message translates to:
  /// **'Link an existing rclone crypt folder on the server (decrypted on device)'**
  String get vault_link_remote_crypt_desc;

  /// crypt: vault_encrypt_upload
  ///
  /// In en, this message translates to:
  /// **'Encrypt and upload to remote'**
  String get vault_encrypt_upload;

  /// crypt: vault_encrypt_upload_desc
  ///
  /// In en, this message translates to:
  /// **'Pick local files, encrypt them and upload to the remote server'**
  String get vault_encrypt_upload_desc;

  /// crypt: vault_encrypt_uploading
  ///
  /// In en, this message translates to:
  /// **'Encrypting and uploading...'**
  String get vault_encrypt_uploading;

  /// crypt: vault_encrypt_upload_done
  ///
  /// In en, this message translates to:
  /// **'Encrypted upload complete'**
  String get vault_encrypt_upload_done;

  /// crypt: vault_encrypt_upload_failed
  ///
  /// In en, this message translates to:
  /// **'Encrypted upload failed'**
  String get vault_encrypt_upload_failed;

  /// crypt: crypt_remote_upload
  ///
  /// In en, this message translates to:
  /// **'Encrypt and upload'**
  String get crypt_remote_upload;

  /// crypt: crypt_remote_download
  ///
  /// In en, this message translates to:
  /// **'Decrypt and download'**
  String get crypt_remote_download;

  /// crypt: crypt_remote_downloading
  ///
  /// In en, this message translates to:
  /// **'Decrypting and downloading...'**
  String get crypt_remote_downloading;

  /// crypt: crypt_remote_download_done
  ///
  /// In en, this message translates to:
  /// **'Decrypted download complete'**
  String get crypt_remote_download_done;

  /// crypt: crypt_remote_download_failed
  ///
  /// In en, this message translates to:
  /// **'Decrypted download failed'**
  String get crypt_remote_download_failed;

  /// crypt: vault_remote_crypt_open_failed
  ///
  /// In en, this message translates to:
  /// **'Failed to open remote encrypted file'**
  String get vault_remote_crypt_open_failed;

  /// crypt: vault_remote_crypt_unsupported
  ///
  /// In en, this message translates to:
  /// **'This file type is not supported for remote encrypted streaming'**
  String get vault_remote_crypt_unsupported;

  /// crypt: vault_link_remote_crypt
  ///
  /// In en, this message translates to:
  /// **'Link remote encrypted folder'**
  String get vault_link_remote_crypt;

  /// crypt: vault_link_remote_crypt_success
  ///
  /// In en, this message translates to:
  /// **'Remote encrypted folder linked'**
  String get vault_link_remote_crypt_success;

  /// crypt: vault_unlink_remote_crypt
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get vault_unlink_remote_crypt;

  /// vault/crypt: vault_exporting
  ///
  /// In en, this message translates to:
  /// **'Exporting...'**
  String get vault_exporting;

  /// vault/crypt: vault_importing
  ///
  /// In en, this message translates to:
  /// **'Importing...'**
  String get vault_importing;

  /// vault/crypt: vault_importing_backup
  ///
  /// In en, this message translates to:
  /// **'Importing backup...'**
  String get vault_importing_backup;

  /// vault/crypt: vault_restoring
  ///
  /// In en, this message translates to:
  /// **'Restoring...'**
  String get vault_restoring;

  /// vault/crypt: vault_decrypting
  ///
  /// In en, this message translates to:
  /// **'Decrypting...'**
  String get vault_decrypting;

  /// vault/crypt: vault_decrypt_open_progress
  ///
  /// In en, this message translates to:
  /// **'Decrypting and opening...'**
  String get vault_decrypt_open_progress;

  /// crash forensics: crash_report_saved
  ///
  /// In en, this message translates to:
  /// **'Previous abnormal exit detected. Diagnostic report saved to Z3nF113/crash'**
  String get crash_report_saved;

  /// vault/crypt: vault_import_backup_confirm
  ///
  /// In en, this message translates to:
  /// **'Importing will overwrite the current vault sandbox and encryption config with the backup contents (unlock password is not affected). Continue?'**
  String get vault_import_backup_confirm;

  /// vault/crypt: vault_load_error
  ///
  /// In en, this message translates to:
  /// **'Failed to load vault: {error}'**
  String vault_load_error(Object error);

  /// vault/crypt: vault_restore_folder_hint
  ///
  /// In en, this message translates to:
  /// **'For folders, long-press and choose \"Restore\" to view them at the original location'**
  String get vault_restore_folder_hint;

  /// vault/crypt: vault_decrypt_open_failed
  ///
  /// In en, this message translates to:
  /// **'Failed to decrypt and open: {error}'**
  String vault_decrypt_open_failed(Object error);

  /// vault/crypt: vault_badge_inplace
  ///
  /// In en, this message translates to:
  /// **'In-place'**
  String get vault_badge_inplace;

  /// vault/crypt: vault_badge_sandbox
  ///
  /// In en, this message translates to:
  /// **'Sandbox'**
  String get vault_badge_sandbox;

  /// vault/crypt: vault_item_folder
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get vault_item_folder;

  /// vault/crypt: crypt_need_master_title
  ///
  /// In en, this message translates to:
  /// **'Encryption master password not set'**
  String get crypt_need_master_title;

  /// vault/crypt: crypt_need_master_body
  ///
  /// In en, this message translates to:
  /// **'In-place and sandbox encryption both use the master password from Encryption settings. Please set it up first.'**
  String get crypt_need_master_body;

  /// vault/crypt: crypt_master_banner
  ///
  /// In en, this message translates to:
  /// **'The master password and salt configured here are used for in-place and sandbox encryption. Keep them safe; they are independent of the vault unlock password.'**
  String get crypt_master_banner;

  /// crypt: crypt_profile_name
  ///
  /// In en, this message translates to:
  /// **'Encryption name'**
  String get crypt_profile_name;

  /// crypt: crypt_profile_name_hint
  ///
  /// In en, this message translates to:
  /// **'e.g. Work / Personal'**
  String get crypt_profile_name_hint;

  /// crypt: crypt_profile_name_required
  ///
  /// In en, this message translates to:
  /// **'Please enter an encryption name'**
  String get crypt_profile_name_required;

  /// crypt: crypt_profile_name_duplicate
  ///
  /// In en, this message translates to:
  /// **'This name already exists'**
  String get crypt_profile_name_duplicate;

  /// crypt: crypt_profile_title_new
  ///
  /// In en, this message translates to:
  /// **'New encryption profile'**
  String get crypt_profile_title_new;

  /// crypt: crypt_profile_title_edit
  ///
  /// In en, this message translates to:
  /// **'Edit encryption profile'**
  String get crypt_profile_title_edit;

  /// crypt: crypt_profile_section
  ///
  /// In en, this message translates to:
  /// **'Password Configuration'**
  String get crypt_profile_section;

  /// crypt: crypt_profile_add
  ///
  /// In en, this message translates to:
  /// **'New profile'**
  String get crypt_profile_add;

  /// crypt: crypt_profile_default
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get crypt_profile_default;

  /// crypt: crypt_profile_set_default
  ///
  /// In en, this message translates to:
  /// **'Set as default'**
  String get crypt_profile_set_default;

  /// crypt: crypt_profile_set_default_desc
  ///
  /// In en, this message translates to:
  /// **'Files without a bound profile use this one'**
  String get crypt_profile_set_default_desc;

  /// crypt: crypt_profile_default_done
  ///
  /// In en, this message translates to:
  /// **'Default profile updated'**
  String get crypt_profile_default_done;

  /// crypt: crypt_profile_delete_message
  ///
  /// In en, this message translates to:
  /// **'Deleting this profile makes files encrypted with it undecryptable.'**
  String get crypt_profile_delete_message;

  /// crypt: crypt_profile_empty
  ///
  /// In en, this message translates to:
  /// **'No encryption profile yet'**
  String get crypt_profile_empty;

  /// crypt: crypt_profile_action_config
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get crypt_profile_action_config;

  /// crypt: crypt_profile_select_title
  ///
  /// In en, this message translates to:
  /// **'Select encryption profile'**
  String get crypt_profile_select_title;

  /// crypt: crypt_profile_bound_done
  ///
  /// In en, this message translates to:
  /// **'Profile bound'**
  String get crypt_profile_bound_done;

  /// crypt: crypt_profile_credential_locked
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get crypt_profile_credential_locked;

  /// crypt: crypt_profile_credential_locked_desc
  ///
  /// In en, this message translates to:
  /// **'Password and salt define the key. Changing them makes existing files undecryptable - create a new profile instead.'**
  String get crypt_profile_credential_locked_desc;

  /// crypt: crypt_profile_suffix_none
  ///
  /// In en, this message translates to:
  /// **'no suffix'**
  String get crypt_profile_suffix_none;

  /// crypt: crypt_profile_sandbox_title
  ///
  /// In en, this message translates to:
  /// **'Switch sandbox profile'**
  String get crypt_profile_sandbox_title;

  /// crypt: crypt_profile_sandbox_message
  ///
  /// In en, this message translates to:
  /// **'The sandbox uses one profile as a whole. Other sandbox files may show as ciphertext after switching. Continue?'**
  String get crypt_profile_sandbox_message;

  /// crypt: crypt_mount_section
  ///
  /// In en, this message translates to:
  /// **'Encrypted locations'**
  String get crypt_mount_section;

  /// crypt: crypt_settings_subtitle
  ///
  /// In en, this message translates to:
  /// **'Manage encrypted folders and mount points'**
  String get crypt_settings_subtitle;

  /// crypt: crypt_add_mount
  ///
  /// In en, this message translates to:
  /// **'Add Encrypted Folder'**
  String get crypt_add_mount;

  /// crypt: crypt_edit_mount
  ///
  /// In en, this message translates to:
  /// **'Edit Encrypted Folder'**
  String get crypt_edit_mount;

  /// crypt: crypt_no_mounts_title
  ///
  /// In en, this message translates to:
  /// **'No Encrypted Folders'**
  String get crypt_no_mounts_title;

  /// crypt: crypt_no_mounts_subtitle
  ///
  /// In en, this message translates to:
  /// **'Tap the button below to add your first encrypted folder'**
  String get crypt_no_mounts_subtitle;

  /// crypt: crypt_field_name
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get crypt_field_name;

  /// crypt: crypt_field_name_hint
  ///
  /// In en, this message translates to:
  /// **'Optional, uses folder name if empty'**
  String get crypt_field_name_hint;

  /// crypt: crypt_field_path
  ///
  /// In en, this message translates to:
  /// **'Folder Path'**
  String get crypt_field_path;

  /// crypt: crypt_field_path_hint
  ///
  /// In en, this message translates to:
  /// **'Select folder to encrypt'**
  String get crypt_field_path_hint;

  /// crypt: crypt_field_password
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get crypt_field_password;

  /// crypt: crypt_field_confirm_password
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get crypt_field_confirm_password;

  /// crypt: crypt_error_path_required
  ///
  /// In en, this message translates to:
  /// **'Please select a folder path'**
  String get crypt_error_path_required;

  /// crypt: crypt_error_password_required
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get crypt_error_password_required;

  /// crypt: crypt_error_password_short
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 4 characters'**
  String get crypt_error_password_short;

  /// crypt: crypt_error_password_mismatch
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get crypt_error_password_mismatch;

  /// crypt: crypt_section_mode
  ///
  /// In en, this message translates to:
  /// **'Encryption Mode'**
  String get crypt_section_mode;

  /// crypt: crypt_mode_inplace
  ///
  /// In en, this message translates to:
  /// **'In-place Encryption'**
  String get crypt_mode_inplace;

  /// crypt: crypt_mode_inplace_desc
  ///
  /// In en, this message translates to:
  /// **'Files stay in place, names and content are encrypted'**
  String get crypt_mode_inplace_desc;

  /// crypt: crypt_mode_sandbox
  ///
  /// In en, this message translates to:
  /// **'Sandbox Encryption'**
  String get crypt_mode_sandbox;

  /// crypt: crypt_mode_sandbox_desc
  ///
  /// In en, this message translates to:
  /// **'Files moved to sandbox, more secure but slightly slower'**
  String get crypt_mode_sandbox_desc;

  /// crypt: crypt_section_advanced
  ///
  /// In en, this message translates to:
  /// **'Advanced Options'**
  String get crypt_section_advanced;

  /// crypt: crypt_advanced_toggle
  ///
  /// In en, this message translates to:
  /// **'Show advanced encryption options'**
  String get crypt_advanced_toggle;

  /// crypt: crypt_field_filename_enc
  ///
  /// In en, this message translates to:
  /// **'Filename Encryption'**
  String get crypt_field_filename_enc;

  /// crypt: crypt_field_dirname_enc
  ///
  /// In en, this message translates to:
  /// **'Encrypt Directory Names'**
  String get crypt_field_dirname_enc;

  /// crypt: crypt_field_filename_encoding
  ///
  /// In en, this message translates to:
  /// **'Filename Encoding'**
  String get crypt_field_filename_encoding;

  /// crypt: crypt_field_suffix
  ///
  /// In en, this message translates to:
  /// **'Encrypted Suffix'**
  String get crypt_field_suffix;

  /// crypt: crypt_field_salt
  ///
  /// In en, this message translates to:
  /// **'Salt (optional)'**
  String get crypt_field_salt;

  /// crypt: crypt_field_salt_hint
  ///
  /// In en, this message translates to:
  /// **'Auto-generated if empty'**
  String get crypt_field_salt_hint;

  /// crypt: crypt_action_browse
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get crypt_action_browse;

  /// crypt: crypt_delete_title
  ///
  /// In en, this message translates to:
  /// **'Delete Encrypted Folder'**
  String get crypt_delete_title;

  /// crypt: crypt_delete_message
  ///
  /// In en, this message translates to:
  /// **'Delete encryption config for \"{name}\"? Files will not be deleted.'**
  String crypt_delete_message(Object name);

  /// crypt: crypt_filename_enc
  ///
  /// In en, this message translates to:
  /// **'Filename Enc'**
  String get crypt_filename_enc;

  /// crypt: crypt_share_title
  ///
  /// In en, this message translates to:
  /// **'Share Encrypted Folder'**
  String get crypt_share_title;

  /// crypt: crypt_share_hint
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code to import encryption config. Password is required to decrypt files.'**
  String get crypt_share_hint;

  /// crypt: crypt_action_share
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get crypt_action_share;

  /// crypt: crypt_share_password_note
  ///
  /// In en, this message translates to:
  /// **'Password is NOT included in the QR code. Share it separately via a secure channel.'**
  String get crypt_share_password_note;

  /// crypt: crypt_action_encrypt
  ///
  /// In en, this message translates to:
  /// **'Encrypt Now'**
  String get crypt_action_encrypt;

  /// crypt: crypt_action_decrypt
  ///
  /// In en, this message translates to:
  /// **'Decrypt'**
  String get crypt_action_decrypt;

  /// crypt: crypt_encrypt_title
  ///
  /// In en, this message translates to:
  /// **'Encryption Confirmation'**
  String get crypt_encrypt_title;

  /// crypt: crypt_encrypt_message
  ///
  /// In en, this message translates to:
  /// **'This will encrypt all files and subfolders. After encryption, other file managers cannot view file contents or names. Continue?'**
  String get crypt_encrypt_message;

  /// crypt: crypt_encrypting
  ///
  /// In en, this message translates to:
  /// **'Encrypting...'**
  String get crypt_encrypting;

  /// crypt: crypt_encrypt_success
  ///
  /// In en, this message translates to:
  /// **'Encryption completed'**
  String get crypt_encrypt_success;

  /// crypt: crypt_encrypt_failed
  ///
  /// In en, this message translates to:
  /// **'Encryption failed: {error}'**
  String crypt_encrypt_failed(Object error);

  /// crypt: crypt_decrypt_title
  ///
  /// In en, this message translates to:
  /// **'Decryption Confirmation'**
  String get crypt_decrypt_title;

  /// crypt: crypt_decrypt_message
  ///
  /// In en, this message translates to:
  /// **'This will decrypt all files and subfolders. After decryption, files will be restored to normal. Continue?'**
  String get crypt_decrypt_message;

  /// crypt: crypt_decrypting
  ///
  /// In en, this message translates to:
  /// **'Decrypting...'**
  String get crypt_decrypting;

  /// crypt: crypt_decrypt_success
  ///
  /// In en, this message translates to:
  /// **'Decryption completed'**
  String get crypt_decrypt_success;

  /// crypt: crypt_decrypt_failed
  ///
  /// In en, this message translates to:
  /// **'Decryption failed: {error}'**
  String crypt_decrypt_failed(Object error);

  /// crypt: crypt_filename_enc_off
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get crypt_filename_enc_off;

  /// crypt: crypt_filename_enc_standard
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get crypt_filename_enc_standard;

  /// crypt: crypt_filename_enc_obfuscate
  ///
  /// In en, this message translates to:
  /// **'Obfuscate'**
  String get crypt_filename_enc_obfuscate;

  /// crypt: crypt_filename_enc_base64
  ///
  /// In en, this message translates to:
  /// **'Base64'**
  String get crypt_filename_enc_base64;

  /// crypt: crypt_filename_enc_base32
  ///
  /// In en, this message translates to:
  /// **'Base32'**
  String get crypt_filename_enc_base32;

  /// crypt: crypt_filename_enc_base32768
  ///
  /// In en, this message translates to:
  /// **'Base32768'**
  String get crypt_filename_enc_base32768;

  /// crypt: crypt_dirname_enc_yes
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get crypt_dirname_enc_yes;

  /// crypt: crypt_dirname_enc_no
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get crypt_dirname_enc_no;

  /// vault/crypt: crypt_params_locked_hint
  ///
  /// In en, this message translates to:
  /// **'Encryption parameters are locked after creation. Changing them makes existing encrypted files unreadable, because the on-disk encrypted names were generated with these settings. Create a new profile if you need different parameters.'**
  String get crypt_params_locked_hint;

  /// vault/crypt: vault_encrypt_new_files
  ///
  /// In en, this message translates to:
  /// **'Encrypt New Files'**
  String get vault_encrypt_new_files;

  /// vault/crypt: vault_encrypt_new_files_none
  ///
  /// In en, this message translates to:
  /// **'No new files to encrypt'**
  String get vault_encrypt_new_files_none;

  /// vault/crypt: vault_encrypt_new_files_done
  ///
  /// In en, this message translates to:
  /// **'New files encrypted and merged into this folder'**
  String get vault_encrypt_new_files_done;

  /// vault/crypt: vault_encrypt_files
  ///
  /// In en, this message translates to:
  /// **'+ Encrypt Files'**
  String get vault_encrypt_files;

  /// vault/crypt: vault_select_encryption_method
  ///
  /// In en, this message translates to:
  /// **'Select Encryption Method'**
  String get vault_select_encryption_method;

  /// vault/crypt: vault_inplace_encrypt
  ///
  /// In en, this message translates to:
  /// **'In-place Encryption'**
  String get vault_inplace_encrypt;

  /// vault/crypt: vault_inplace_encrypt_desc
  ///
  /// In en, this message translates to:
  /// **'Files stay in original directory, filenames become encrypted after encryption, 🔐 badge shown in browser'**
  String get vault_inplace_encrypt_desc;

  /// vault/crypt: vault_sandbox_encrypt
  ///
  /// In en, this message translates to:
  /// **'Sandbox Encryption'**
  String get vault_sandbox_encrypt;

  /// vault/crypt: vault_sandbox_encrypt_desc
  ///
  /// In en, this message translates to:
  /// **'Files moved to vault private directory, filenames hidden, only visible in vault page'**
  String get vault_sandbox_encrypt_desc;

  /// vault/crypt: vault_need_set_password
  ///
  /// In en, this message translates to:
  /// **'Need to Set Master Password First'**
  String get vault_need_set_password;

  /// vault/crypt: vault_need_set_password_desc
  ///
  /// In en, this message translates to:
  /// **'Please configure encryption master password and salt in encryption settings first, then you can perform in-place encryption.'**
  String get vault_need_set_password_desc;

  /// vault/crypt: vault_go_set_password
  ///
  /// In en, this message translates to:
  /// **'Set Password'**
  String get vault_go_set_password;

  /// vault/crypt: vault_encrypting
  ///
  /// In en, this message translates to:
  /// **'Encrypting...'**
  String get vault_encrypting;

  /// vault/crypt: vault_encrypting_desc
  ///
  /// In en, this message translates to:
  /// **'Encrypting selected files/folders, please wait...'**
  String get vault_encrypting_desc;

  /// vault/crypt: vault_inplace_encrypt_done
  ///
  /// In en, this message translates to:
  /// **'In-place encryption completed, {count} files/folders encrypted'**
  String vault_inplace_encrypt_done(Object count);

  /// vault/crypt: vault_encrypt_failed
  ///
  /// In en, this message translates to:
  /// **'Encryption failed: {error}'**
  String vault_encrypt_failed(Object error);

  /// vault/crypt: vault_inplace_section
  ///
  /// In en, this message translates to:
  /// **'In-place Encryption'**
  String get vault_inplace_section;

  /// vault/crypt: vault_open_location
  ///
  /// In en, this message translates to:
  /// **'Open Location'**
  String get vault_open_location;

  /// vault/crypt: vault_decrypt_action
  ///
  /// In en, this message translates to:
  /// **'Decrypt'**
  String get vault_decrypt_action;

  /// vault/crypt: vault_decrypt_confirm_title
  ///
  /// In en, this message translates to:
  /// **'Decrypt File'**
  String get vault_decrypt_confirm_title;

  /// vault/crypt: vault_decrypt_confirm_desc
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to decrypt \"{name}\"? The file will be restored to normal after decryption.'**
  String vault_decrypt_confirm_desc(Object name);

  /// vault/crypt: vault_decrypt_success
  ///
  /// In en, this message translates to:
  /// **'Decryption successful'**
  String get vault_decrypt_success;

  /// vault/crypt: vault_decrypt_failed
  ///
  /// In en, this message translates to:
  /// **'Decryption failed: {error}'**
  String vault_decrypt_failed(Object error);

  /// vault/crypt: crypt_set_master_password
  ///
  /// In en, this message translates to:
  /// **'Set Encryption Master Password'**
  String get crypt_set_master_password;

  /// vault: vault_section_unencrypted
  ///
  /// In en, this message translates to:
  /// **'Unencrypted files'**
  String get vault_section_unencrypted;

  /// vault: vault_section_inplace_files
  ///
  /// In en, this message translates to:
  /// **'In-place encrypted files'**
  String get vault_section_inplace_files;

  /// vault: vault_section_sandbox_files
  ///
  /// In en, this message translates to:
  /// **'Sandbox encrypted files'**
  String get vault_section_sandbox_files;

  /// vault: vault_import_files
  ///
  /// In en, this message translates to:
  /// **'Import files/folders'**
  String get vault_import_files;

  /// vault: vault_action_encrypt
  ///
  /// In en, this message translates to:
  /// **'Encrypt'**
  String get vault_action_encrypt;

  /// vault: vault_import_done
  ///
  /// In en, this message translates to:
  /// **'Imported: {plain} unencrypted, {enc} encrypted'**
  String vault_import_done(Object enc, Object plain);

  /// vault: vault_import_partial
  ///
  /// In en, this message translates to:
  /// **'Imported: {plain} unencrypted, {enc} encrypted, {failed} failed'**
  String vault_import_partial(Object enc, Object failed, Object plain);

  /// vault: vault_import_failed_detail
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String vault_import_failed_detail(Object error);

  /// vault: vault_no_files
  ///
  /// In en, this message translates to:
  /// **'No files'**
  String get vault_no_files;

  /// vault: vault_decrypt_password_mismatch
  ///
  /// In en, this message translates to:
  /// **'The configured password or salt cannot decrypt this file. Please enter the correct master password and salt.'**
  String get vault_decrypt_password_mismatch;

  /// vault: vault_remove_from_list
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get vault_remove_from_list;

  /// security settings
  ///
  /// In en, this message translates to:
  /// **'Enable the private vault feature'**
  String get security_vault_switch_desc;

  /// security settings
  ///
  /// In en, this message translates to:
  /// **'Enter your password to open Security Settings'**
  String get security_verify_password_desc;

  /// security settings
  ///
  /// In en, this message translates to:
  /// **'Verify Password'**
  String get vault_verify_password_title;

  /// security settings
  ///
  /// In en, this message translates to:
  /// **'Enter your security password'**
  String get vault_verify_password_hint;

  /// security settings
  ///
  /// In en, this message translates to:
  /// **'Go to Security Settings'**
  String get vault_go_security_settings;

  /// security settings
  ///
  /// In en, this message translates to:
  /// **'Vault, Remote Guard, app protection and fingerprint unlock'**
  String get security_settings_subtitle;

  /// vault: vault_disabled_hint
  ///
  /// In en, this message translates to:
  /// **'The vault is disabled. Enable it in Settings → Security Settings'**
  String get vault_disabled_hint;

  /// security settings: security_set_password_desc
  ///
  /// In en, this message translates to:
  /// **'Set a security password for accessing Security Settings and unlocking the vault'**
  String get security_set_password_desc;

  /// security settings: security_confirm_password
  ///
  /// In en, this message translates to:
  /// **'Enter the password again to confirm'**
  String get security_confirm_password;

  /// biometric: biometric_reason_security_settings
  ///
  /// In en, this message translates to:
  /// **'Verify fingerprint to access Security Settings'**
  String get biometric_reason_security_settings;

  /// scan: toolbox_scan
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get toolbox_scan;

  /// scan: scan_result_title
  ///
  /// In en, this message translates to:
  /// **'Scan Result'**
  String get scan_result_title;

  /// scan: scan_copy
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get scan_copy;

  /// scan: scan_copied
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get scan_copied;

  /// scan: scan_open_link
  ///
  /// In en, this message translates to:
  /// **'Open Link'**
  String get scan_open_link;

  /// scan: scan_continue
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get scan_continue;

  /// scan: scan_torch
  ///
  /// In en, this message translates to:
  /// **'Flashlight'**
  String get scan_torch;

  /// scan: scan_switch_camera
  ///
  /// In en, this message translates to:
  /// **'Switch Camera'**
  String get scan_switch_camera;

  /// scan: scan_camera_error
  ///
  /// In en, this message translates to:
  /// **'Cannot access camera. Please check camera permission.'**
  String get scan_camera_error;

  /// scan: scan_hint
  ///
  /// In en, this message translates to:
  /// **'Place QR code/barcode inside the frame to scan automatically'**
  String get scan_hint;

  /// scan: scan_from_gallery
  ///
  /// In en, this message translates to:
  /// **'From Gallery'**
  String get scan_from_gallery;

  /// scan: scan_no_barcode
  ///
  /// In en, this message translates to:
  /// **'No QR code or barcode detected in the image'**
  String get scan_no_barcode;

  /// No description provided for @ui_backup_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Confirm Backup'**
  String get ui_backup_confirm_title;

  /// No description provided for @ui_backup_confirm_message.
  ///
  /// In en, this message translates to:
  /// **'Will backup to the following path:\n{path}\n\nContinue?'**
  String ui_backup_confirm_message(String path);

  /// No description provided for @ui_cancel_set_as_home.
  ///
  /// In en, this message translates to:
  /// **'Unset as Home'**
  String get ui_cancel_set_as_home;

  /// No description provided for @ui_unpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get ui_unpin;

  /// No description provided for @msg_background_play.
  ///
  /// In en, this message translates to:
  /// **'Background Play'**
  String get msg_background_play;

  /// No description provided for @msg_sleep_timer.
  ///
  /// In en, this message translates to:
  /// **'Sleep Timer'**
  String get msg_sleep_timer;

  /// No description provided for @msg_background_play_active.
  ///
  /// In en, this message translates to:
  /// **'Playing in background, control from the notification'**
  String get msg_background_play_active;

  /// No description provided for @ui_delete_confirm_enabled.
  ///
  /// In en, this message translates to:
  /// **'Delete Confirmation'**
  String get ui_delete_confirm_enabled;

  /// No description provided for @ui_delete_confirm_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Show a confirmation dialog before deleting files. Turn off to delete directly.'**
  String get ui_delete_confirm_subtitle;

  /// Trailing row of the delete confirmation preview: number of items hidden because they exceed the preview limit
  ///
  /// In en, this message translates to:
  /// **'and {count} more'**
  String ui_delete_more_items(int count);

  /// File action menu: open (and edit) any file with the built-in text editor
  ///
  /// In en, this message translates to:
  /// **'Open with text editor'**
  String get ui_open_with_text_editor;

  /// No description provided for @ui_delete_confirm_dont_ask.
  ///
  /// In en, this message translates to:
  /// **'Don\'t ask again'**
  String get ui_delete_confirm_dont_ask;

  /// No description provided for @ui_delete_confirm_dont_ask_title.
  ///
  /// In en, this message translates to:
  /// **'Turn off delete confirmation?'**
  String get ui_delete_confirm_dont_ask_title;

  /// No description provided for @ui_delete_confirm_dont_ask_hint.
  ///
  /// In en, this message translates to:
  /// **'Files will be deleted without asking again. You can turn it back on in General → Media & Default Actions → Delete Confirmation.'**
  String get ui_delete_confirm_dont_ask_hint;

  /// 删除确认弹窗中的「移入回收站」勾选框：勾选后本次删除移入回收站而非直接删除；回收站未开启时勾选并确认会自动开启回收站
  ///
  /// In en, this message translates to:
  /// **'Move to recycle bin'**
  String get ui_move_to_recycle_bin;

  /// No description provided for @video_auto_fallback_soft.
  ///
  /// In en, this message translates to:
  /// **'Hardware decoding issue detected. Switched to software decoding automatically.'**
  String get video_auto_fallback_soft;

  /// No description provided for @video_vo_compat.
  ///
  /// In en, this message translates to:
  /// **'Video rendering issue detected. Switched to compatibility rendering mode.'**
  String get video_vo_compat;

  /// audio_player_screen.dart OpenSL ES output switch
  ///
  /// In en, this message translates to:
  /// **'Audio Output (AO) Mode'**
  String get audio_opensles_title;

  /// audio_player_screen.dart OpenSL ES output switch subtitle
  ///
  /// In en, this message translates to:
  /// **'Audio effect apps (e.g. RootlessJamesDSP) can only attach to AudioTrack modes; OpenSL ES uses a system-assigned session that they cannot attach to. Switching takes effect immediately.'**
  String get audio_opensles_desc;

  /// No description provided for @ui_transfers.
  ///
  /// In en, this message translates to:
  /// **'Connections'**
  String get ui_transfers;

  /// No description provided for @ui_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get ui_profile;

  /// No description provided for @msg_coming_soon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get msg_coming_soon;

  /// toolbox: text editor entry
  ///
  /// In en, this message translates to:
  /// **'Text Editor'**
  String get toolbox_text_editor;

  /// media settings: ui_video_progress_always_show
  ///
  /// In en, this message translates to:
  /// **'Always show progress bar'**
  String get ui_video_progress_always_show;

  /// video player: menu item showing measurable playback diagnostics
  ///
  /// In en, this message translates to:
  /// **'Playback info'**
  String get video_playback_info;

  /// media settings: ui_image_fit_width
  ///
  /// In en, this message translates to:
  /// **'Fit width'**
  String get ui_image_fit_width;

  /// media settings: ui_image_fit_height
  ///
  /// In en, this message translates to:
  /// **'Fit height'**
  String get ui_image_fit_height;

  /// media settings: ui_image_fit_original
  ///
  /// In en, this message translates to:
  /// **'Original size'**
  String get ui_image_fit_original;

  /// media settings: ui_image_fit_mode
  ///
  /// In en, this message translates to:
  /// **'Fit mode'**
  String get ui_image_fit_mode;

  /// text editor: new blank text file (plus button menu)
  ///
  /// In en, this message translates to:
  /// **'New text file'**
  String get ui_text_editor_new_file;

  /// text editor: import text file
  ///
  /// In en, this message translates to:
  /// **'Import text file'**
  String get ui_text_editor_import;

  /// Navigation bar (visibility + position)
  ///
  /// In en, this message translates to:
  /// **'Navigation Bar'**
  String get ui_bottom_tab_bar;

  /// Navigation bar settings (entry title in General & behavior)
  ///
  /// In en, this message translates to:
  /// **'Navigation Bar Settings'**
  String get ui_nav_bar_settings;

  /// Show navigation bar (switch title)
  ///
  /// In en, this message translates to:
  /// **'Show Navigation Bar'**
  String get ui_show_nav_bar;

  /// Navigation bar opacity (slider label)
  ///
  /// In en, this message translates to:
  /// **'Navigation Bar Opacity'**
  String get ui_nav_bar_opacity;

  /// Navigation bar opacity slider hint
  ///
  /// In en, this message translates to:
  /// **'Lower is more transparent; highest is fully opaque'**
  String get ui_nav_bar_opacity_hint;

  /// Reset navigation bar opacity to theme default
  ///
  /// In en, this message translates to:
  /// **'Reset to Default'**
  String get ui_nav_bar_opacity_reset;

  /// Category page settings (section divider label)
  ///
  /// In en, this message translates to:
  /// **'Category Page Settings'**
  String get ui_category_settings;

  /// No description provided for @ui_persistent_tab_bar.
  ///
  /// In en, this message translates to:
  /// **'Keep Nav Bar on Other Pages'**
  String get ui_persistent_tab_bar;

  /// Choose bottom entry
  ///
  /// In en, this message translates to:
  /// **'Customize entries'**
  String get ui_pick_bottom_tab;

  /// Long press to change
  ///
  /// In en, this message translates to:
  /// **'Long press to change'**
  String get ui_long_press_switch;

  /// Slot {index}
  ///
  /// In en, this message translates to:
  /// **'Slot {index}'**
  String ui_bottom_tab_slot(Object index);

  /// Bottom entries can be replaced with any shortcut
  ///
  /// In en, this message translates to:
  /// **'Bottom entries can be replaced with any shortcut'**
  String get ui_bottom_tab_custom_hint;

  /// Classic app icon
  ///
  /// In en, this message translates to:
  /// **'Classic Icon'**
  String get app_icon_original;

  /// ui\widgets\cut_destination_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Cut to clipboard'**
  String get cut_to_clipboard;

  /// ui\widgets\cut_destination_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Cut to other window'**
  String get cut_to_other_window;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Auto-open created folders'**
  String get auto_open_created_folder;

  /// ui\screens\more_settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Automatically enter the folder after creating it'**
  String get auto_open_created_folder_desc;

  /// ui\widgets\clipboard_menu_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Keep clipboard after paste'**
  String get paste_keep_clipboard;

  /// ui\widgets\clipboard_menu_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Clipboard is cleared after paste when unchecked'**
  String get paste_keep_clipboard_desc;

  /// Share mode: share original files as-is
  ///
  /// In en, this message translates to:
  /// **'Normal share'**
  String get share_normal_share;

  /// Share mode hint: original file is not modified
  ///
  /// In en, this message translates to:
  /// **'Share the original file without any modification'**
  String get share_normal_share_hint;

  /// Share mode: strip metadata (EXIF/GPS) before sharing
  ///
  /// In en, this message translates to:
  /// **'Safe share'**
  String get share_safe_share;

  /// Safe share hint: strips location/camera privacy data, original unchanged
  ///
  /// In en, this message translates to:
  /// **'Removes location, camera and document metadata; the original file stays untouched'**
  String get share_safe_share_hint;

  /// Share: no shareable items found
  ///
  /// In en, this message translates to:
  /// **'No shareable items found.'**
  String get share_nothing_found;

  /// Share: error while preparing files (with error text)
  ///
  /// In en, this message translates to:
  /// **'Error preparing files for sharing: {error}'**
  String share_prepare_error(Object error);

  /// Share: loading dialog title while preparing files
  ///
  /// In en, this message translates to:
  /// **'Preparing to share…'**
  String get share_preparing_title;

  /// Share: loading dialog body while preparing files
  ///
  /// In en, this message translates to:
  /// **'Processing files, please wait'**
  String get share_preparing_body;

  /// Safe share: files that could not be stripped were shared as-is
  ///
  /// In en, this message translates to:
  /// **'{count} file(s) could not be stripped of metadata (possibly encrypted) and were shared as-is'**
  String share_safe_unsupported(Object count);

  /// Security setting: ui_ftp_password
  ///
  /// In en, this message translates to:
  /// **'FTP password'**
  String get ui_ftp_password;

  /// Security setting: ui_ftp_password_required
  ///
  /// In en, this message translates to:
  /// **'Please set a password, otherwise the FTP server will reject all clients'**
  String get ui_ftp_password_required;

  /// Security setting: ui_web_share_password
  ///
  /// In en, this message translates to:
  /// **'Access password'**
  String get ui_web_share_password;

  /// Security setting: ui_web_share_password_hint
  ///
  /// In en, this message translates to:
  /// **'Leave empty to disable authentication (trusted LAN only)'**
  String get ui_web_share_password_hint;

  /// Security setting: ui_web_share_password_generated
  ///
  /// In en, this message translates to:
  /// **'Auto-generated password for internet access: {password}'**
  String ui_web_share_password_generated(Object password);

  /// Security setting: ui_web_share_password_required_for_tunnel
  ///
  /// In en, this message translates to:
  /// **'An access password is required for internet sharing'**
  String get ui_web_share_password_required_for_tunnel;

  /// Auto-encrypt new files feature: crypt_auto_encrypt_section
  ///
  /// In en, this message translates to:
  /// **'Auto associate'**
  String get crypt_auto_encrypt_section;

  /// Auto-encrypt new files feature: crypt_auto_encrypt_title
  ///
  /// In en, this message translates to:
  /// **'Auto-associate local encrypted files'**
  String get crypt_auto_encrypt_title;

  /// Auto-encrypt new files feature: crypt_auto_encrypt_desc
  ///
  /// In en, this message translates to:
  /// **'When on, browsing a local folder detects ciphertext, registers it in the vault \"In-place encryption\" list and shows plaintext names right away; when off, the browser shows files exactly as they are on disk (encrypted files appear under their ciphertext names, but still open and decrypt normally); off by default'**
  String get crypt_auto_encrypt_desc;

  /// Auto-encrypt new files feature: crypt_auto_encrypt_watching
  ///
  /// In en, this message translates to:
  /// **'{count} local encrypted folder(s) associated'**
  String crypt_auto_encrypt_watching(Object count);

  /// Auto-associate remote encrypted files: crypt_auto_remote_title
  ///
  /// In en, this message translates to:
  /// **'Auto-associate remote encrypted files'**
  String get crypt_auto_remote_title;

  /// Auto-associate remote encrypted files: crypt_auto_remote_desc
  ///
  /// In en, this message translates to:
  /// **'When on, browsing a remote folder detects encrypted files, registers them and immediately switches the current folder to plaintext names; they can also be opened and decrypted from the vault later. When off, only manually linked remote encrypted folders apply; off by default'**
  String get crypt_auto_remote_desc;

  /// Auto-associate performance note: crypt_auto_assoc_note
  ///
  /// In en, this message translates to:
  /// **'Note: both switches decide from the directory listing that is already loaded (no extra network requests on the remote side), so the performance impact is negligible. Only \"standard\" filename encryption can be detected reliably; obfuscate mode leaves names almost plain and cannot be identified from names.'**
  String get crypt_auto_assoc_note;

  /// Warning dialog title shown when a user-entered file/folder name is invalid
  ///
  /// In en, this message translates to:
  /// **'Invalid name'**
  String get msg_name_invalid_title;

  /// Warning shown when a name contains path separators such as / or backslash
  ///
  /// In en, this message translates to:
  /// **'The name cannot contain path separators such as / or \\'**
  String get msg_name_invalid_separator;

  /// Warning shown when a name is . or .. (path traversal segment)
  ///
  /// In en, this message translates to:
  /// **'The name cannot be . or ..'**
  String get msg_name_invalid_dot;

  /// Warning shown when a name contains control characters or ends with a dot
  ///
  /// In en, this message translates to:
  /// **'The name contains invalid characters (control characters or a trailing dot)'**
  String get msg_name_invalid_chars;

  /// Notice shown when a download target collides with an existing file/folder and the item is skipped
  ///
  /// In en, this message translates to:
  /// **'A file or folder with the same name already exists at the destination; skipped'**
  String get msg_transfer_target_conflict;

  /// Prompt shown when the archive is encrypted and no password was entered
  ///
  /// In en, this message translates to:
  /// **'This archive is encrypted. Please enter the password'**
  String get msg_archive_password_required;

  /// Error shown when the archive password is wrong; the user is asked to retry
  ///
  /// In en, this message translates to:
  /// **'Incorrect password. Please try again'**
  String get msg_archive_password_invalid;

  /// Error shown when archive entries cannot be read (corrupted archive or wrong password)
  ///
  /// In en, this message translates to:
  /// **'Unable to read the archive contents. It may be corrupted or the password may be wrong'**
  String get msg_archive_content_unavailable;

  /// Snackbar title shown when creating an archive fails
  ///
  /// In en, this message translates to:
  /// **'Compression failed'**
  String get msg_archive_compress_failed;

  /// Snackbar title shown when extracting an archive fails
  ///
  /// In en, this message translates to:
  /// **'Extraction failed'**
  String get msg_archive_extract_failed;

  /// Label above the destination folder path in the extract archive dialog
  ///
  /// In en, this message translates to:
  /// **'Extract to folder'**
  String get msg_extract_target_folder;

  /// No description provided for @lyric_display.
  ///
  /// In en, this message translates to:
  /// **'Lyrics'**
  String get lyric_display;

  /// No description provided for @lyric_mode_off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get lyric_mode_off;

  /// No description provided for @lyric_mode_single.
  ///
  /// In en, this message translates to:
  /// **'Single line'**
  String get lyric_mode_single;

  /// No description provided for @lyric_mode_half.
  ///
  /// In en, this message translates to:
  /// **'Half screen'**
  String get lyric_mode_half;

  /// No description provided for @lyric_mode_full.
  ///
  /// In en, this message translates to:
  /// **'Full screen'**
  String get lyric_mode_full;

  /// No description provided for @lyric_settings.
  ///
  /// In en, this message translates to:
  /// **'Lyric settings'**
  String get lyric_settings;

  /// No description provided for @lyric_style_pv.
  ///
  /// In en, this message translates to:
  /// **'Text PV'**
  String get lyric_style_pv;

  /// No description provided for @lyric_style_pv_desc.
  ///
  /// In en, this message translates to:
  /// **'Giant single line with flying glyphs, particle trails and sparkles'**
  String get lyric_style_pv_desc;

  /// No description provided for @lyric_style_echo.
  ///
  /// In en, this message translates to:
  /// **'Echo fragments'**
  String get lyric_style_echo;

  /// No description provided for @lyric_style_echo_desc.
  ///
  /// In en, this message translates to:
  /// **'Sung words burst into hollow fragments that drift away'**
  String get lyric_style_echo_desc;

  /// No description provided for @lyric_style_drop.
  ///
  /// In en, this message translates to:
  /// **'Falling drop'**
  String get lyric_style_drop;

  /// No description provided for @lyric_style_drop_desc.
  ///
  /// In en, this message translates to:
  /// **'Sung characters drop from above and slam into place with a ring of sparks; unsung ones hang waiting'**
  String get lyric_style_drop_desc;

  /// No description provided for @lyric_style_burst.
  ///
  /// In en, this message translates to:
  /// **'Side burst'**
  String get lyric_style_burst;

  /// No description provided for @lyric_style_burst_desc.
  ///
  /// In en, this message translates to:
  /// **'Characters shoot in from alternating sides with trails and overshoot; the sung one fires radiating rays'**
  String get lyric_style_burst_desc;

  /// No description provided for @lyric_style_cube.
  ///
  /// In en, this message translates to:
  /// **'3D spin-in'**
  String get lyric_style_cube;

  /// No description provided for @lyric_style_cube_desc.
  ///
  /// In en, this message translates to:
  /// **'Characters spin in on their vertical axis with real thickness and shadow; the sung one keeps turning'**
  String get lyric_style_cube_desc;

  /// No description provided for @lyric_style_punch.
  ///
  /// In en, this message translates to:
  /// **'Impact burst'**
  String get lyric_style_punch;

  /// No description provided for @lyric_style_punch_desc.
  ///
  /// In en, this message translates to:
  /// **'The sung character snaps from double size into place, blasting shockwave rings and speed lines'**
  String get lyric_style_punch_desc;

  /// No description provided for @lyric_style_wave.
  ///
  /// In en, this message translates to:
  /// **'Floating wave'**
  String get lyric_style_wave;

  /// No description provided for @lyric_style_wave_desc.
  ///
  /// In en, this message translates to:
  /// **'Characters ripple up and down with a mirrored reflection fading below'**
  String get lyric_style_wave_desc;

  /// No description provided for @lyric_style_mixed.
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get lyric_style_mixed;

  /// No description provided for @lyric_style_mixed_desc.
  ///
  /// In en, this message translates to:
  /// **'Only the line being sung is shown; each line randomly gets one complete style out of ten, changing line by line'**
  String get lyric_style_mixed_desc;

  /// No description provided for @lyric_color_settings.
  ///
  /// In en, this message translates to:
  /// **'Lyric colors'**
  String get lyric_color_settings;

  /// No description provided for @lyric_color_unplayed.
  ///
  /// In en, this message translates to:
  /// **'Not played'**
  String get lyric_color_unplayed;

  /// No description provided for @lyric_color_unplayed_desc.
  ///
  /// In en, this message translates to:
  /// **'Lyrics not yet sung'**
  String get lyric_color_unplayed_desc;

  /// No description provided for @lyric_color_current.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get lyric_color_current;

  /// No description provided for @lyric_color_current_desc.
  ///
  /// In en, this message translates to:
  /// **'The word being sung'**
  String get lyric_color_current_desc;

  /// No description provided for @lyric_color_played.
  ///
  /// In en, this message translates to:
  /// **'Played'**
  String get lyric_color_played;

  /// No description provided for @lyric_color_played_desc.
  ///
  /// In en, this message translates to:
  /// **'Lyrics already sung'**
  String get lyric_color_played_desc;

  /// No description provided for @lyric_color_default.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get lyric_color_default;

  /// No description provided for @lyric_color_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get lyric_color_reset;

  /// No description provided for @lyric_offset.
  ///
  /// In en, this message translates to:
  /// **'Lyric offset'**
  String get lyric_offset;

  /// No description provided for @lyric_offset_desc.
  ///
  /// In en, this message translates to:
  /// **'Shift the timing of all lyrics: negative = earlier, positive = later'**
  String get lyric_offset_desc;

  /// No description provided for @lyric_offset_scope_current.
  ///
  /// In en, this message translates to:
  /// **'Current song'**
  String get lyric_offset_scope_current;

  /// No description provided for @lyric_offset_scope_global.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get lyric_offset_scope_global;

  /// No description provided for @lyric_offset_effective.
  ///
  /// In en, this message translates to:
  /// **'Effective'**
  String get lyric_offset_effective;

  /// No description provided for @lyric_offset_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get lyric_offset_reset;

  /// No description provided for @lyric_offset_clear_current.
  ///
  /// In en, this message translates to:
  /// **'Clear song offset'**
  String get lyric_offset_clear_current;

  /// No description provided for @lyric_offset_input_title.
  ///
  /// In en, this message translates to:
  /// **'Enter offset'**
  String get lyric_offset_input_title;

  /// No description provided for @lyric_offset_input_hint.
  ///
  /// In en, this message translates to:
  /// **'Offset (seconds)'**
  String get lyric_offset_input_hint;

  /// quick_categories_grid.dart：底部导航槽位被「关闭」后配置行上的状态文案
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get ui_bottom_tab_slot_disabled;

  /// more_settings_screen.dart：设置页主列表「通用设置」卡片标题（v2.2 设置页重组新增）
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get ui_settings_general;

  /// 「通用设置」卡片副标题
  ///
  /// In en, this message translates to:
  /// **'Language, appearance, date & time and media defaults'**
  String get ui_settings_general_desc;

  /// 设置页主列表「分类页设置」卡片标题（v2.2 新增子页面）
  ///
  /// In en, this message translates to:
  /// **'Category page'**
  String get ui_settings_category_page;

  /// 「分类页设置」卡片副标题
  ///
  /// In en, this message translates to:
  /// **'Home screen layout and shortcuts'**
  String get ui_settings_category_page_desc;

  /// 设置页主列表「浏览页设置」卡片标题（v2.2 新增子页面）
  ///
  /// In en, this message translates to:
  /// **'Browse page'**
  String get ui_settings_browse_page;

  /// 「浏览页设置」卡片副标题
  ///
  /// In en, this message translates to:
  /// **'Address bar, tabs, drag & drop and list layout'**
  String get ui_settings_browse_page_desc;

  /// 设置页主列表顶层入口「导航栏设置」标题，点击打开 NavBarSettingsSheet（v2.2 新增）
  ///
  /// In en, this message translates to:
  /// **'Navigation Bar Settings'**
  String get ui_settings_nav_and_bar;

  /// 「导航栏设置」入口副标题
  ///
  /// In en, this message translates to:
  /// **'Show/hide, position, opacity and labels'**
  String get ui_settings_nav_and_bar_desc;

  /// 「通用设置 → 外观与主题」入口卡副标题（v2.3 分组子页新增）
  ///
  /// In en, this message translates to:
  /// **'Accent color, icons, font and AMOLED mode'**
  String get ui_settings_appearance_desc;

  /// 「通用设置 → 常规与行为」入口卡副标题（v2.3 分组子页新增）
  ///
  /// In en, this message translates to:
  /// **'Default home, swipe mode and time format'**
  String get ui_settings_behavior_desc;

  /// 「通用设置 → 媒体与默认操作」入口卡副标题（v2.3 分组子页新增）
  ///
  /// In en, this message translates to:
  /// **'Thumbnails, open-with and viewer cache'**
  String get ui_settings_media_ops_desc;

  /// 「通用设置 → APK 安装设置」入口卡副标题（v2.3 分组子页新增）
  ///
  /// In en, this message translates to:
  /// **'Silent install, APK retention and security scan'**
  String get ui_settings_apk_install_desc;

  /// 「浏览页设置 → 文件浏览器与导航」入口卡副标题（v2.3 分组子页新增）
  ///
  /// In en, this message translates to:
  /// **'Address bar, tabs, split screen and drag & drop'**
  String get ui_settings_browser_nav_desc;

  /// 「浏览页设置 → 列表与布局样式」入口卡副标题（v2.3 分组子页新增）
  ///
  /// In en, this message translates to:
  /// **'Counts, sizes and menu buttons'**
  String get ui_settings_list_layout_desc;

  /// 克隆应用功能标题（工具箱/抽屉/管理页 AppBar）
  ///
  /// In en, this message translates to:
  /// **'Clone apps'**
  String get ui_clone_feature_title;

  /// app_clone_manager_screen.dart：克隆应用功能说明
  ///
  /// In en, this message translates to:
  /// **'Repackages an APK under a different package name so the clone can be installed alongside the original and run in parallel. Clone packages are saved to Backups/Apps for manual installation.'**
  String get ui_clone_feature_desc;

  /// APK/已装应用长按菜单：克隆应用动作项
  ///
  /// In en, this message translates to:
  /// **'Clone app'**
  String get ui_clone_menu;

  /// app_clone_manager_screen.dart：克隆局限说明（签名校验类应用不可用）
  ///
  /// In en, this message translates to:
  /// **'Clone packages are signed with a built-in key different from the original; apps with strict signature checks (banking, payment) may not work after cloning.'**
  String get ui_clone_limit_note;

  /// app_clone_manager_screen.dart：克隆份数选择对话框标题
  ///
  /// In en, this message translates to:
  /// **'Number of clones'**
  String get ui_clone_count_title;

  /// app_clone_manager_screen.dart：克隆份数说明（n = 份数）
  ///
  /// In en, this message translates to:
  /// **'Generates {n} installer(s) with distinct package names, saved to Backups/Apps. Each can be installed alongside the original app.'**
  String ui_clone_count_desc(int n);

  /// app_clone_manager_screen.dart：生成克隆包进度文案
  ///
  /// In en, this message translates to:
  /// **'Generating clone package…'**
  String get ui_clone_working;

  /// app_clone_manager_screen.dart：多份克隆进度（done 已完成 / total 总数）
  ///
  /// In en, this message translates to:
  /// **'Generating clone packages ({done}/{total})…'**
  String ui_clone_count_progress(int done, int total);

  /// app_clone_manager_screen.dart：单份克隆成功提示
  ///
  /// In en, this message translates to:
  /// **'Clone package generated'**
  String get ui_clone_done_one;

  /// app_clone_manager_screen.dart：多份克隆成功提示（n = 生成的份数）
  ///
  /// In en, this message translates to:
  /// **'Generated {n} clone packages'**
  String ui_clone_done_many(int n);

  /// app_clone_manager_screen.dart：成功提示上跳转克隆管理页的动作
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get ui_clone_view;

  /// app_clone_manager_screen.dart：拆分 APK（App Bundle）不支持克隆提示
  ///
  /// In en, this message translates to:
  /// **'This app is a split APK (App Bundle) and cannot be cloned yet.'**
  String get ui_clone_split_unsupported;

  /// app_clone_manager_screen.dart：源 APK 读取/解析失败提示
  ///
  /// In en, this message translates to:
  /// **'Cannot read this APK; the file may be corrupted.'**
  String get ui_clone_read_failed;

  /// app_clone_manager_screen.dart：克隆通用失败提示（e = 错误信息）
  ///
  /// In en, this message translates to:
  /// **'Clone failed: {e}'**
  String ui_clone_failed(String e);

  /// app_clone_manager_screen.dart：克隆包列表区块标题
  ///
  /// In en, this message translates to:
  /// **'Generated clone packages'**
  String get ui_clone_list_title;

  /// app_clone_manager_screen.dart：克隆包列表空态标题
  ///
  /// In en, this message translates to:
  /// **'No clone packages yet'**
  String get ui_clone_list_empty_title;

  /// app_clone_manager_screen.dart：克隆包列表空态说明
  ///
  /// In en, this message translates to:
  /// **'Generate from the \"Clone app\" menu of an APK file or an installed app'**
  String get ui_clone_list_empty_desc;

  /// app_clone_manager_screen.dart：安装克隆包动作
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get ui_clone_install;

  /// app_clone_manager_screen.dart：分享克隆包动作
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get ui_clone_share;

  /// app_clone_manager_screen.dart：删除克隆包动作
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get ui_clone_delete;

  /// app_clone_manager_screen.dart：删除克隆包确认（name = 文件名）
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String ui_clone_delete_confirm(String name);

  /// app_clone_manager_screen.dart：删除成功提示
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get ui_clone_deleted;

  /// app_clone_manager_screen.dart：克隆包安装失败提示
  ///
  /// In en, this message translates to:
  /// **'Install failed, please install manually'**
  String get ui_clone_install_failed;

  /// Clone count dropdown item: generate N clones
  ///
  /// In en, this message translates to:
  /// **'Generate {n}'**
  String ui_clone_count_item(int n);

  /// Clone saved to path, ask to open location
  ///
  /// In en, this message translates to:
  /// **'Saved to {path}. Open the location?'**
  String ui_clone_saved_ask(String path);

  /// After clone install, ask to open the app
  ///
  /// In en, this message translates to:
  /// **'Open this app?'**
  String get ui_clone_open_ask;

  /// app_clone_manager_screen.dart：加固/加壳应用克隆警告标题
  ///
  /// In en, this message translates to:
  /// **'App hardening / packing detected'**
  String get ui_clone_hardened_title;

  /// app_clone_manager_screen.dart：加固/加壳应用克隆警告正文
  ///
  /// In en, this message translates to:
  /// **'This app is protected by code hardening (a runtime-decrypted shell). Its package name and provider authorities are embedded in protected code or native libraries. Cloning only rewrites the manifest and resources, so the clone may install side-by-side but will likely crash or malfunction at runtime.'**
  String get ui_clone_hardened_warn;

  /// app_clone_manager_screen.dart：仍要克隆按钮
  ///
  /// In en, this message translates to:
  /// **'Clone anyway'**
  String get ui_clone_hardened_continue;

  /// network_connection_wizard_screen.dart：代理设置分段控件标题
  ///
  /// In en, this message translates to:
  /// **'Proxy'**
  String get ui_proxy_settings;

  /// 代理分段控件「直连（不使用代理）」选项
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get ui_proxy_direct;

  /// 代理服务器地址输入框
  ///
  /// In en, this message translates to:
  /// **'Proxy host'**
  String get ui_proxy_host;

  /// 代理服务器端口输入框
  ///
  /// In en, this message translates to:
  /// **'Proxy port'**
  String get ui_proxy_port;

  /// 代理认证用户名（可选）
  ///
  /// In en, this message translates to:
  /// **'Proxy username'**
  String get ui_proxy_username;

  /// 代理认证密码（可选）
  ///
  /// In en, this message translates to:
  /// **'Proxy password'**
  String get ui_proxy_password;

  /// SOCKS5 代理说明文字
  ///
  /// In en, this message translates to:
  /// **'Connections are tunneled through the SOCKS5 proxy, so servers inside a virtual intranet can be reached.'**
  String get ui_proxy_hint;

  /// No description provided for @ui_privacy_policy_title.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get ui_privacy_policy_title;

  /// No description provided for @privacy_intro.
  ///
  /// In en, this message translates to:
  /// **'Last updated: 2026-10-30\n\nZ3nF113 (\"the app\") is provided by developer l930203811. We process information on a minimal-necessary basis: the app contains no advertising or tracking SDK, all file operations happen locally on your device, and we never upload, sell, or share your file contents with any third party. Please read this policy carefully before use:'**
  String get privacy_intro;

  /// No description provided for @privacy_perm_storage.
  ///
  /// In en, this message translates to:
  /// **'Storage permission (manage all files / media): used to browse, organize, transfer, and classify local files and your audio/video library. File data stays on your device only.'**
  String get privacy_perm_storage;

  /// No description provided for @privacy_perm_location.
  ///
  /// In en, this message translates to:
  /// **'Location permission (precise location on Android 12 or below; nearby devices on Android 13+): used only for Quick Transfer to discover nearby devices on the local network. The app never tracks your GPS location.'**
  String get privacy_perm_location;

  /// No description provided for @privacy_perm_others.
  ///
  /// In en, this message translates to:
  /// **'Notifications: background playback controls and transfer progress; Display over other apps: desktop lyrics; Install/uninstall packages: app management; Query all apps and usage access: app management and storage analysis; Photo location: only used to organize your media library by place taken.'**
  String get privacy_perm_others;

  /// No description provided for @privacy_logs.
  ///
  /// In en, this message translates to:
  /// **'Crash and diagnostic logs: when the app exits abnormally (crash or not responding), a crash report (stack trace, device model, system and app version) is saved locally to Z3nF113/crash on your device. The app never uploads these reports; you can share or delete them yourself at any time.'**
  String get privacy_logs;

  /// No description provided for @privacy_local_third.
  ///
  /// In en, this message translates to:
  /// **'Data storage: all of the above data is stored locally on your device (app-private directory). The app contains no crash-reporting, analytics or tracking SDK and does not send this data to any server. Network requests are only made by features you use (remote connections, lyrics search, VirusTotal lookup, update check).'**
  String get privacy_local_third;

  /// No description provided for @privacy_rights.
  ///
  /// In en, this message translates to:
  /// **'Your rights: revoke any permission anytime in system settings; clearing app data deletes all local records. For questions about this policy, contact us via GitHub Issues (github.com/l930203811/ZenFile/issues) or the channels under \"Contact & Share\" in the app.\n\nThis policy is updated along with app releases; for material changes, the app will ask for your consent again at next launch.'**
  String get privacy_rights;

  /// No description provided for @ui_privacy_agree.
  ///
  /// In en, this message translates to:
  /// **'Agree and continue'**
  String get ui_privacy_agree;

  /// No description provided for @ui_privacy_disagree.
  ///
  /// In en, this message translates to:
  /// **'Disagree'**
  String get ui_privacy_disagree;

  /// No description provided for @ui_privacy_read.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get ui_privacy_read;

  /// No description provided for @ui_privacy_exit_title.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy not accepted'**
  String get ui_privacy_exit_title;

  /// No description provided for @ui_privacy_exit_body.
  ///
  /// In en, this message translates to:
  /// **'You must agree to the Privacy Policy to use this app.'**
  String get ui_privacy_exit_body;

  /// No description provided for @ui_privacy_exit_yes.
  ///
  /// In en, this message translates to:
  /// **'Exit app'**
  String get ui_privacy_exit_yes;

  /// No description provided for @ui_privacy_exit_no.
  ///
  /// In en, this message translates to:
  /// **'Review again'**
  String get ui_privacy_exit_no;

  /// No description provided for @ui_special_thanks_title.
  ///
  /// In en, this message translates to:
  /// **'Special Thanks'**
  String get ui_special_thanks_title;

  /// No description provided for @thanks_donors_section.
  ///
  /// In en, this message translates to:
  /// **'Donors'**
  String get thanks_donors_section;

  /// No description provided for @thanks_donors_note.
  ///
  /// In en, this message translates to:
  /// **'Thanks to the following friends for their support and trust — your generosity is the biggest motivation for Z3nF113\'s continued development:'**
  String get thanks_donors_note;

  /// No description provided for @thanks_author_section.
  ///
  /// In en, this message translates to:
  /// **'Original Author'**
  String get thanks_author_section;

  /// No description provided for @thanks_author_note.
  ///
  /// In en, this message translates to:
  /// **'This project is developed based on NFile, the open-source project by Senzme. Thanks for the excellent foundation:'**
  String get thanks_author_note;

  /// No description provided for @thanks_icon_section.
  ///
  /// In en, this message translates to:
  /// **'Icon Design'**
  String get thanks_icon_section;

  /// No description provided for @thanks_icon_note.
  ///
  /// In en, this message translates to:
  /// **'Thanks to the user who designed the app icon — it is the first impression Z3nF113 gives:'**
  String get thanks_icon_note;

  /// No description provided for @thanks_opensource_section.
  ///
  /// In en, this message translates to:
  /// **'Open Source'**
  String get thanks_opensource_section;

  /// No description provided for @thanks_opensource_note.
  ///
  /// In en, this message translates to:
  /// **'Z3nF113 stands on the shoulders of these excellent open-source components (in no particular order):'**
  String get thanks_opensource_note;

  /// No description provided for @thanks_feedback_section.
  ///
  /// In en, this message translates to:
  /// **'Suggestions & Feedback'**
  String get thanks_feedback_section;

  /// No description provided for @thanks_feedback_note.
  ///
  /// In en, this message translates to:
  /// **'Thanks to the following users for their valuable suggestions and bug reports that made Z3nF113 better:'**
  String get thanks_feedback_note;

  /// No description provided for @thanks_github_note.
  ///
  /// In en, this message translates to:
  /// **'As well as everyone who reported issues via GitHub Issues:'**
  String get thanks_github_note;

  /// No description provided for @dup_files_title.
  ///
  /// In en, this message translates to:
  /// **'Duplicate files'**
  String get dup_files_title;

  /// No description provided for @dup_files_desc.
  ///
  /// In en, this message translates to:
  /// **'Find files with identical content and pre-select the older copies to clean up'**
  String get dup_files_desc;

  /// No description provided for @dup_scan_button.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get dup_scan_button;

  /// No description provided for @dup_scanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning for duplicate files…'**
  String get dup_scanning;

  /// No description provided for @dup_none.
  ///
  /// In en, this message translates to:
  /// **'No duplicate files found'**
  String get dup_none;

  /// ui/screens/storage_analyzer/duplicate_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Found {count} groups of duplicates, {size} reclaimable'**
  String dup_found(int count, String size);

  /// No description provided for @dup_auto_hint.
  ///
  /// In en, this message translates to:
  /// **'The older copies are pre-selected and the newest file in each group is kept — adjust before cleaning'**
  String get dup_auto_hint;

  /// ui/screens/storage_analyzer/duplicate_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count} identical files'**
  String dup_group_count(int count);

  /// ui/screens/storage_analyzer/duplicate_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{size} reclaimable'**
  String dup_reclaimable(String size);

  /// No description provided for @dup_keep_label.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get dup_keep_label;

  /// ui/screens/storage_analyzer/duplicate_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count} files selected'**
  String dup_selected(int count);

  /// No description provided for @dup_clean_button.
  ///
  /// In en, this message translates to:
  /// **'Clean'**
  String get dup_clean_button;

  /// No description provided for @dup_clean_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Clean up duplicate files?'**
  String get dup_clean_confirm_title;

  /// ui/screens/storage_analyzer/duplicate_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count} files will be removed, freeing {size}. This can be undone while the recycle bin is on, otherwise it is permanent.'**
  String dup_clean_confirm_body(int count, String size);

  /// ui/screens/storage_analyzer/duplicate_files_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Cleaned {count} files and freed {size}'**
  String dup_clean_done(int count, String size);

  /// No description provided for @dup_failed.
  ///
  /// In en, this message translates to:
  /// **'Cleanup failed, please check permissions and try again'**
  String get dup_failed;

  /// ui/screens/remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Can\'t fetch the share list'**
  String get smb_share_enum_failed_title;

  /// ui/screens/remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The server refused the share list query (common on Windows with a standard account). You can enter the share name manually to connect directly.'**
  String get smb_share_enum_failed_body;

  /// ui/screens/remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enter share name'**
  String get smb_share_manual_btn;

  /// ui/screens/remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Share name'**
  String get smb_share_input_title;

  /// ui/screens/remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enter the share\'s own name (e.g. Share, D, Documents) — no IP address and no slashes.'**
  String get smb_share_input_body;

  /// ui/screens/remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'e.g. Share or D'**
  String get smb_share_input_hint;

  /// ui/screens/remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get smb_share_input_ok;

  /// ui/screens/remote_explorer_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get smb_share_input_cancel;

  /// No description provided for @docSheetPreviewTruncated.
  ///
  /// In en, this message translates to:
  /// **'This sheet is large; only the first {shown} rows are previewed. Tap the button in the top-right corner to open it in an external app for the full content'**
  String docSheetPreviewTruncated(int shown);

  /// Title of the permission request dialog
  ///
  /// In en, this message translates to:
  /// **'Permission Request'**
  String get msg_permission_request_title;

  /// Description text for the permission request dialog
  ///
  /// In en, this message translates to:
  /// **'To access files on your device, you need to manually grant Z3nF113 the [All files access] permission. Tap OK to open Settings, select [Z3nF113] and enable the permission.'**
  String get msg_permission_request_desc;

  /// ui\widgets\restricted_folder_banner.dart - 绕过FUSE限制
  ///
  /// In en, this message translates to:
  /// **'One-tap compatible access'**
  String get fusebypass;

  /// Changelog v1.1.1 line 1
  ///
  /// In en, this message translates to:
  /// **'📹 Video Player'**
  String get log_v1_1_1_line1;

  /// Changelog v1.1.1 line 2
  ///
  /// In en, this message translates to:
  /// **'External subtitles: automatically detects subtitle files (e.g. .srt, .ass) with the same name in the same folder as the video, while keeping the option to load subtitle files manually.'**
  String get log_v1_1_1_line2;

  /// Changelog v1.1.1 line 3
  ///
  /// In en, this message translates to:
  /// **'Added custom aspect-ratio scaling to fit notched and non-standard screens.'**
  String get log_v1_1_1_line3;

  /// Changelog v1.1.1 line 4
  ///
  /// In en, this message translates to:
  /// **'🎵 Audio Player'**
  String get log_v1_1_1_line4;

  /// Changelog v1.1.1 line 5
  ///
  /// In en, this message translates to:
  /// **'Fixed UI display issues on landscape devices such as tablets and car head units for a better large-screen experience.'**
  String get log_v1_1_1_line5;

  /// Changelog v1.1.1 line 6
  ///
  /// In en, this message translates to:
  /// **'📂 File Browsing & Operations'**
  String get log_v1_1_1_line6;

  /// Changelog v1.1.1 line 7
  ///
  /// In en, this message translates to:
  /// **'Unified the width of the side drawer and the quick-action popup for a more consistent look.'**
  String get log_v1_1_1_line7;

  /// Changelog v1.1.1 line 8
  ///
  /// In en, this message translates to:
  /// **'Common actions in the quick-action panel can now be collapsed/expanded, and the state is remembered for next time.'**
  String get log_v1_1_1_line8;

  /// Changelog v1.1.1 line 9
  ///
  /// In en, this message translates to:
  /// **'Changed file opening: tapping a file now opens it in this app by default; to use another app, select the file and choose \"Open with\" from the top three-dot menu or the \"More\" option in the bottom action bar.'**
  String get log_v1_1_1_line9;

  /// Changelog v1.1.1 line 10
  ///
  /// In en, this message translates to:
  /// **'🗂️ Category Page'**
  String get log_v1_1_1_line10;

  /// Changelog v1.1.1 line 11
  ///
  /// In en, this message translates to:
  /// **'Default layout changed to 4 columns per row for a more compact view.'**
  String get log_v1_1_1_line11;

  /// Changelog v1.1.1 line 12
  ///
  /// In en, this message translates to:
  /// **'You can switch between 3 and 4 columns per row in the \"Custom shortcuts\" settings.'**
  String get log_v1_1_1_line12;

  /// Changelog v1.1.1 line 13
  ///
  /// In en, this message translates to:
  /// **'Long-press and drag category icons to reorder categories freely.'**
  String get log_v1_1_1_line13;

  /// Settings section header for diagnostic tools
  ///
  /// In en, this message translates to:
  /// **'Diagnostics'**
  String get ui_settings_diagnostics;

  /// Title of the in-app log viewer screen
  ///
  /// In en, this message translates to:
  /// **'Debug logs'**
  String get ui_debug_logs;

  /// Subtitle of the debug logs settings entry
  ///
  /// In en, this message translates to:
  /// **'View app output and Android logcat'**
  String get ui_debug_logs_desc;

  /// Tab label for captured Dart and Flutter output
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get debug_logs_app_tab;

  /// Tab label for Android logcat output
  ///
  /// In en, this message translates to:
  /// **'Logcat'**
  String get debug_logs_logcat_tab;

  /// Hint text of the debug log filter field
  ///
  /// In en, this message translates to:
  /// **'Filter logs'**
  String get debug_logs_filter_hint;

  /// Label of the auto-refresh switch in the debug log screen
  ///
  /// In en, this message translates to:
  /// **'Auto refresh'**
  String get debug_logs_auto_refresh;

  /// Warning shown at the top of the debug log screen
  ///
  /// In en, this message translates to:
  /// **'Logs can contain file paths and other sensitive data. Review before sharing.'**
  String get debug_logs_warning;

  /// Empty state of the debug log screen
  ///
  /// In en, this message translates to:
  /// **'No log entries yet.'**
  String get debug_logs_empty;

  /// Snackbar shown after copying debug logs
  ///
  /// In en, this message translates to:
  /// **'Logs copied to clipboard.'**
  String get debug_logs_copied;

  /// Subject line when sharing debug logs
  ///
  /// In en, this message translates to:
  /// **'Z3nF113 debug logs'**
  String get debug_logs_share_subject;

  /// Snackbar shown when exporting debug logs fails
  ///
  /// In en, this message translates to:
  /// **'Could not export logs: {error}'**
  String debug_logs_export_failed(String error);

  /// Snackbar shown after clearing the displayed logs
  ///
  /// In en, this message translates to:
  /// **'Logs cleared.'**
  String get debug_logs_cleared;
}

class _L10nDelegate extends LocalizationsDelegate<L10n> {
  const _L10nDelegate();

  @override
  Future<L10n> load(Locale locale) {
    return SynchronousFuture<L10n>(lookupL10n(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_L10nDelegate old) => false;
}

L10n lookupL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return L10nEn();
  }

  throw FlutterError(
    'L10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
