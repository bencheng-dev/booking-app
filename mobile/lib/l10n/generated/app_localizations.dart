import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ja.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ja'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In zh, this message translates to:
  /// **'預約'**
  String get appTitle;

  /// No description provided for @retry.
  ///
  /// In zh, this message translates to:
  /// **'重試'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In zh, this message translates to:
  /// **'確定'**
  String get confirm;

  /// No description provided for @save.
  ///
  /// In zh, this message translates to:
  /// **'儲存'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In zh, this message translates to:
  /// **'刪除'**
  String get delete;

  /// No description provided for @back.
  ///
  /// In zh, this message translates to:
  /// **'返回'**
  String get back;

  /// No description provided for @errorNetwork.
  ///
  /// In zh, this message translates to:
  /// **'無法連線到伺服器，請確認網路後再試一次。'**
  String get errorNetwork;

  /// No description provided for @errorUnknown.
  ///
  /// In zh, this message translates to:
  /// **'發生未預期的錯誤，請稍後再試。'**
  String get errorUnknown;

  /// No description provided for @errorValidation.
  ///
  /// In zh, this message translates to:
  /// **'輸入的資料有誤，請檢查後再試一次。'**
  String get errorValidation;

  /// No description provided for @errorUnauthorized.
  ///
  /// In zh, this message translates to:
  /// **'登入已失效，請重新登入。'**
  String get errorUnauthorized;

  /// No description provided for @errorForbidden.
  ///
  /// In zh, this message translates to:
  /// **'你沒有權限執行這個操作。'**
  String get errorForbidden;

  /// No description provided for @errorEmailAlreadyRegistered.
  ///
  /// In zh, this message translates to:
  /// **'這個 Email 已經註冊過了。'**
  String get errorEmailAlreadyRegistered;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In zh, this message translates to:
  /// **'Email 或密碼不正確。'**
  String get errorInvalidCredentials;

  /// No description provided for @errorShopNotFound.
  ///
  /// In zh, this message translates to:
  /// **'找不到這間店家。'**
  String get errorShopNotFound;

  /// No description provided for @errorShopAlreadyExists.
  ///
  /// In zh, this message translates to:
  /// **'這個帳號已經建立過店家了。'**
  String get errorShopAlreadyExists;

  /// No description provided for @errorScheduleSettingsLocked.
  ///
  /// In zh, this message translates to:
  /// **'還有未來的預約時，不能變更時段長度或時區。'**
  String get errorScheduleSettingsLocked;

  /// No description provided for @errorClosedDateAlreadyExists.
  ///
  /// In zh, this message translates to:
  /// **'這一天已經設定為公休日。'**
  String get errorClosedDateAlreadyExists;

  /// No description provided for @errorClosedDateNotFound.
  ///
  /// In zh, this message translates to:
  /// **'這一天不是公休日。'**
  String get errorClosedDateNotFound;

  /// No description provided for @errorBookingNotFound.
  ///
  /// In zh, this message translates to:
  /// **'找不到這筆預約。'**
  String get errorBookingNotFound;

  /// No description provided for @errorSlotNotAvailable.
  ///
  /// In zh, this message translates to:
  /// **'這個時段無法預約。'**
  String get errorSlotNotAvailable;

  /// No description provided for @errorSlotAlreadyBooked.
  ///
  /// In zh, this message translates to:
  /// **'這個時段剛剛被其他人預約了，請選擇其他時段。'**
  String get errorSlotAlreadyBooked;

  /// No description provided for @errorBookingNotModifiable.
  ///
  /// In zh, this message translates to:
  /// **'這筆預約已經無法變更。'**
  String get errorBookingNotModifiable;

  /// No description provided for @errorConcurrentModification.
  ///
  /// In zh, this message translates to:
  /// **'這筆資料剛剛被更新了，請重新整理後再試一次。'**
  String get errorConcurrentModification;

  /// No description provided for @loginTitle.
  ///
  /// In zh, this message translates to:
  /// **'登入'**
  String get loginTitle;

  /// No description provided for @registerTitle.
  ///
  /// In zh, this message translates to:
  /// **'註冊'**
  String get registerTitle;

  /// No description provided for @email.
  ///
  /// In zh, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In zh, this message translates to:
  /// **'密碼'**
  String get password;

  /// No description provided for @displayName.
  ///
  /// In zh, this message translates to:
  /// **'顯示名稱'**
  String get displayName;

  /// No description provided for @accountType.
  ///
  /// In zh, this message translates to:
  /// **'帳號類型'**
  String get accountType;

  /// No description provided for @roleCustomer.
  ///
  /// In zh, this message translates to:
  /// **'顧客'**
  String get roleCustomer;

  /// No description provided for @roleOwner.
  ///
  /// In zh, this message translates to:
  /// **'店家'**
  String get roleOwner;

  /// No description provided for @loginButton.
  ///
  /// In zh, this message translates to:
  /// **'登入'**
  String get loginButton;

  /// No description provided for @registerButton.
  ///
  /// In zh, this message translates to:
  /// **'建立帳號'**
  String get registerButton;

  /// No description provided for @goToRegister.
  ///
  /// In zh, this message translates to:
  /// **'還沒有帳號？註冊'**
  String get goToRegister;

  /// No description provided for @goToLogin.
  ///
  /// In zh, this message translates to:
  /// **'已經有帳號？登入'**
  String get goToLogin;

  /// No description provided for @validationRequired.
  ///
  /// In zh, this message translates to:
  /// **'必填'**
  String get validationRequired;

  /// No description provided for @validationEmail.
  ///
  /// In zh, this message translates to:
  /// **'請輸入正確的 Email'**
  String get validationEmail;

  /// No description provided for @validationPasswordLength.
  ///
  /// In zh, this message translates to:
  /// **'密碼至少需要 8 個字元'**
  String get validationPasswordLength;

  /// No description provided for @demoAccountsHint.
  ///
  /// In zh, this message translates to:
  /// **'Demo 帳號（密碼都是 password123）\n顧客：customer@example.com\n店家：owner1@example.com'**
  String get demoAccountsHint;

  /// No description provided for @navShops.
  ///
  /// In zh, this message translates to:
  /// **'店家'**
  String get navShops;

  /// No description provided for @navBookings.
  ///
  /// In zh, this message translates to:
  /// **'我的預約'**
  String get navBookings;

  /// No description provided for @navSettings.
  ///
  /// In zh, this message translates to:
  /// **'設定'**
  String get navSettings;

  /// No description provided for @navOwnerBookings.
  ///
  /// In zh, this message translates to:
  /// **'預約管理'**
  String get navOwnerBookings;

  /// No description provided for @navOwnerShop.
  ///
  /// In zh, this message translates to:
  /// **'我的店家'**
  String get navOwnerShop;

  /// No description provided for @searchHint.
  ///
  /// In zh, this message translates to:
  /// **'搜尋店名或地址'**
  String get searchHint;

  /// No description provided for @noShops.
  ///
  /// In zh, this message translates to:
  /// **'沒有符合的店家'**
  String get noShops;

  /// No description provided for @businessHours.
  ///
  /// In zh, this message translates to:
  /// **'營業時間'**
  String get businessHours;

  /// No description provided for @closedDay.
  ///
  /// In zh, this message translates to:
  /// **'公休'**
  String get closedDay;

  /// No description provided for @chooseDate.
  ///
  /// In zh, this message translates to:
  /// **'選擇日期'**
  String get chooseDate;

  /// No description provided for @chooseTime.
  ///
  /// In zh, this message translates to:
  /// **'選擇時段'**
  String get chooseTime;

  /// No description provided for @noSlotsOnDate.
  ///
  /// In zh, this message translates to:
  /// **'這一天沒有開放預約'**
  String get noSlotsOnDate;

  /// No description provided for @noteLabel.
  ///
  /// In zh, this message translates to:
  /// **'備註（選填）'**
  String get noteLabel;

  /// No description provided for @bookButton.
  ///
  /// In zh, this message translates to:
  /// **'預約'**
  String get bookButton;

  /// No description provided for @bookingConfirmTitle.
  ///
  /// In zh, this message translates to:
  /// **'確認預約'**
  String get bookingConfirmTitle;

  /// No description provided for @bookingConfirmMessage.
  ///
  /// In zh, this message translates to:
  /// **'{shop}\n{dateTime}'**
  String bookingConfirmMessage(String shop, String dateTime);

  /// No description provided for @bookingSuccess.
  ///
  /// In zh, this message translates to:
  /// **'預約成功！'**
  String get bookingSuccess;

  /// No description provided for @shopLocalTimeNote.
  ///
  /// In zh, this message translates to:
  /// **'時間為店家當地時間（{timezone}）'**
  String shopLocalTimeNote(String timezone);

  /// No description provided for @upcoming.
  ///
  /// In zh, this message translates to:
  /// **'即將到來'**
  String get upcoming;

  /// No description provided for @past.
  ///
  /// In zh, this message translates to:
  /// **'歷史紀錄'**
  String get past;

  /// No description provided for @noUpcomingBookings.
  ///
  /// In zh, this message translates to:
  /// **'目前沒有預約'**
  String get noUpcomingBookings;

  /// No description provided for @noPastBookings.
  ///
  /// In zh, this message translates to:
  /// **'沒有過去的預約'**
  String get noPastBookings;

  /// No description provided for @statusConfirmed.
  ///
  /// In zh, this message translates to:
  /// **'已預約'**
  String get statusConfirmed;

  /// No description provided for @statusCancelled.
  ///
  /// In zh, this message translates to:
  /// **'已取消'**
  String get statusCancelled;

  /// No description provided for @cancelledByCustomer.
  ///
  /// In zh, this message translates to:
  /// **'由顧客取消'**
  String get cancelledByCustomer;

  /// No description provided for @cancelledByOwner.
  ///
  /// In zh, this message translates to:
  /// **'由店家取消'**
  String get cancelledByOwner;

  /// No description provided for @bookingDetailTitle.
  ///
  /// In zh, this message translates to:
  /// **'預約內容'**
  String get bookingDetailTitle;

  /// No description provided for @cancelBooking.
  ///
  /// In zh, this message translates to:
  /// **'取消預約'**
  String get cancelBooking;

  /// No description provided for @cancelBookingConfirm.
  ///
  /// In zh, this message translates to:
  /// **'確定要取消這筆預約嗎？'**
  String get cancelBookingConfirm;

  /// No description provided for @cancelSuccess.
  ///
  /// In zh, this message translates to:
  /// **'已取消預約'**
  String get cancelSuccess;

  /// No description provided for @reschedule.
  ///
  /// In zh, this message translates to:
  /// **'改期'**
  String get reschedule;

  /// No description provided for @rescheduleTitle.
  ///
  /// In zh, this message translates to:
  /// **'選擇新的時段'**
  String get rescheduleTitle;

  /// No description provided for @rescheduleButton.
  ///
  /// In zh, this message translates to:
  /// **'改到這個時段'**
  String get rescheduleButton;

  /// No description provided for @rescheduleSuccess.
  ///
  /// In zh, this message translates to:
  /// **'已完成改期'**
  String get rescheduleSuccess;

  /// No description provided for @currentBooking.
  ///
  /// In zh, this message translates to:
  /// **'目前的預約'**
  String get currentBooking;

  /// No description provided for @ownerBookingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'預約管理'**
  String get ownerBookingsTitle;

  /// No description provided for @noBookingsOnDate.
  ///
  /// In zh, this message translates to:
  /// **'這一天沒有預約'**
  String get noBookingsOnDate;

  /// No description provided for @customerLabel.
  ///
  /// In zh, this message translates to:
  /// **'顧客'**
  String get customerLabel;

  /// No description provided for @ownerCancelConfirm.
  ///
  /// In zh, this message translates to:
  /// **'確定要取消 {customer} 的預約嗎？'**
  String ownerCancelConfirm(String customer);

  /// No description provided for @createShopPrompt.
  ///
  /// In zh, this message translates to:
  /// **'你還沒有建立店家。建立後顧客就能看到並預約你的店。'**
  String get createShopPrompt;

  /// No description provided for @createShopTitle.
  ///
  /// In zh, this message translates to:
  /// **'建立店家'**
  String get createShopTitle;

  /// No description provided for @editShopTitle.
  ///
  /// In zh, this message translates to:
  /// **'店家資料'**
  String get editShopTitle;

  /// No description provided for @shopName.
  ///
  /// In zh, this message translates to:
  /// **'店名'**
  String get shopName;

  /// No description provided for @shopDescription.
  ///
  /// In zh, this message translates to:
  /// **'介紹'**
  String get shopDescription;

  /// No description provided for @shopAddress.
  ///
  /// In zh, this message translates to:
  /// **'地址'**
  String get shopAddress;

  /// No description provided for @shopPhone.
  ///
  /// In zh, this message translates to:
  /// **'電話'**
  String get shopPhone;

  /// No description provided for @timezone.
  ///
  /// In zh, this message translates to:
  /// **'時區'**
  String get timezone;

  /// No description provided for @timezoneTaipei.
  ///
  /// In zh, this message translates to:
  /// **'台北（Asia/Taipei）'**
  String get timezoneTaipei;

  /// No description provided for @timezoneTokyo.
  ///
  /// In zh, this message translates to:
  /// **'東京（Asia/Tokyo）'**
  String get timezoneTokyo;

  /// No description provided for @slotLength.
  ///
  /// In zh, this message translates to:
  /// **'每個時段長度'**
  String get slotLength;

  /// No description provided for @minutes.
  ///
  /// In zh, this message translates to:
  /// **'{count} 分鐘'**
  String minutes(int count);

  /// No description provided for @shopSaved.
  ///
  /// In zh, this message translates to:
  /// **'已儲存店家資料'**
  String get shopSaved;

  /// No description provided for @businessHoursTitle.
  ///
  /// In zh, this message translates to:
  /// **'營業時間'**
  String get businessHoursTitle;

  /// No description provided for @businessHoursHint.
  ///
  /// In zh, this message translates to:
  /// **'關閉的星期幾代表公休，不開放預約。'**
  String get businessHoursHint;

  /// No description provided for @openLabel.
  ///
  /// In zh, this message translates to:
  /// **'營業'**
  String get openLabel;

  /// No description provided for @hoursSaved.
  ///
  /// In zh, this message translates to:
  /// **'已儲存營業時間'**
  String get hoursSaved;

  /// No description provided for @invalidHours.
  ///
  /// In zh, this message translates to:
  /// **'開始時間必須早於結束時間'**
  String get invalidHours;

  /// No description provided for @closedDatesTitle.
  ///
  /// In zh, this message translates to:
  /// **'公休日'**
  String get closedDatesTitle;

  /// No description provided for @addClosedDate.
  ///
  /// In zh, this message translates to:
  /// **'新增公休日'**
  String get addClosedDate;

  /// No description provided for @reasonLabel.
  ///
  /// In zh, this message translates to:
  /// **'原因（選填）'**
  String get reasonLabel;

  /// No description provided for @noClosedDates.
  ///
  /// In zh, this message translates to:
  /// **'沒有設定公休日'**
  String get noClosedDates;

  /// No description provided for @settingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'設定'**
  String get settingsTitle;

  /// No description provided for @language.
  ///
  /// In zh, this message translates to:
  /// **'語言'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟隨系統'**
  String get languageSystem;

  /// No description provided for @logout.
  ///
  /// In zh, this message translates to:
  /// **'登出'**
  String get logout;

  /// No description provided for @reminderInfo.
  ///
  /// In zh, this message translates to:
  /// **'預約開始前 1 小時會收到提醒通知。'**
  String get reminderInfo;

  /// No description provided for @reminderTitle.
  ///
  /// In zh, this message translates to:
  /// **'預約提醒'**
  String get reminderTitle;

  /// No description provided for @reminderBody.
  ///
  /// In zh, this message translates to:
  /// **'{shop} 的預約將在 {time} 開始'**
  String reminderBody(String shop, String time);

  /// No description provided for @keepBooking.
  ///
  /// In zh, this message translates to:
  /// **'保留預約'**
  String get keepBooking;

  /// No description provided for @confirmCancelBooking.
  ///
  /// In zh, this message translates to:
  /// **'確定取消'**
  String get confirmCancelBooking;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ja', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ja':
      return AppLocalizationsJa();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
