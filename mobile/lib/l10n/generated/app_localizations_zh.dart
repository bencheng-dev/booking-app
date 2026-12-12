// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '預約';

  @override
  String get retry => '重試';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '確定';

  @override
  String get save => '儲存';

  @override
  String get delete => '刪除';

  @override
  String get back => '返回';

  @override
  String get errorNetwork => '無法連線到伺服器，請確認網路後再試一次。';

  @override
  String get errorUnknown => '發生未預期的錯誤，請稍後再試。';

  @override
  String get errorValidation => '輸入的資料有誤，請檢查後再試一次。';

  @override
  String get errorUnauthorized => '登入已失效，請重新登入。';

  @override
  String get errorForbidden => '你沒有權限執行這個操作。';

  @override
  String get errorEmailAlreadyRegistered => '這個 Email 已經註冊過了。';

  @override
  String get errorInvalidCredentials => 'Email 或密碼不正確。';

  @override
  String get errorShopNotFound => '找不到這間店家。';

  @override
  String get errorShopAlreadyExists => '這個帳號已經建立過店家了。';

  @override
  String get errorScheduleSettingsLocked => '還有未來的預約時，不能變更時段長度或時區。';

  @override
  String get errorClosedDateAlreadyExists => '這一天已經設定為公休日。';

  @override
  String get errorClosedDateNotFound => '這一天不是公休日。';

  @override
  String get errorBookingNotFound => '找不到這筆預約。';

  @override
  String get errorSlotNotAvailable => '這個時段無法預約。';

  @override
  String get errorSlotAlreadyBooked => '這個時段剛剛被其他人預約了，請選擇其他時段。';

  @override
  String get errorBookingNotModifiable => '這筆預約已經無法變更。';

  @override
  String get errorConcurrentModification => '這筆資料剛剛被更新了，請重新整理後再試一次。';

  @override
  String get loginTitle => '登入';

  @override
  String get registerTitle => '註冊';

  @override
  String get email => 'Email';

  @override
  String get password => '密碼';

  @override
  String get displayName => '顯示名稱';

  @override
  String get accountType => '帳號類型';

  @override
  String get roleCustomer => '顧客';

  @override
  String get roleOwner => '店家';

  @override
  String get loginButton => '登入';

  @override
  String get registerButton => '建立帳號';

  @override
  String get goToRegister => '還沒有帳號？註冊';

  @override
  String get goToLogin => '已經有帳號？登入';

  @override
  String get validationRequired => '必填';

  @override
  String get validationEmail => '請輸入正確的 Email';

  @override
  String get validationPasswordLength => '密碼至少需要 8 個字元';

  @override
  String get demoAccountsHint =>
      'Demo 帳號（密碼都是 password123）\n顧客：customer@example.com\n店家：owner1@example.com';

  @override
  String get navShops => '店家';

  @override
  String get navBookings => '我的預約';

  @override
  String get navSettings => '設定';

  @override
  String get navOwnerBookings => '預約管理';

  @override
  String get navOwnerShop => '我的店家';

  @override
  String get searchHint => '搜尋店名或地址';

  @override
  String get noShops => '沒有符合的店家';

  @override
  String get businessHours => '營業時間';

  @override
  String get closedDay => '公休';

  @override
  String get chooseDate => '選擇日期';

  @override
  String get chooseTime => '選擇時段';

  @override
  String get noSlotsOnDate => '這一天沒有開放預約';

  @override
  String get noteLabel => '備註（選填）';

  @override
  String get bookButton => '預約';

  @override
  String get bookingConfirmTitle => '確認預約';

  @override
  String bookingConfirmMessage(String shop, String dateTime) {
    return '$shop\n$dateTime';
  }

  @override
  String get bookingSuccess => '預約成功！';

  @override
  String shopLocalTimeNote(String timezone) {
    return '時間為店家當地時間（$timezone）';
  }

  @override
  String get upcoming => '即將到來';

  @override
  String get past => '歷史紀錄';

  @override
  String get noUpcomingBookings => '目前沒有預約';

  @override
  String get noPastBookings => '沒有過去的預約';

  @override
  String get statusConfirmed => '已預約';

  @override
  String get statusCancelled => '已取消';

  @override
  String get cancelledByCustomer => '由顧客取消';

  @override
  String get cancelledByOwner => '由店家取消';

  @override
  String get bookingDetailTitle => '預約內容';

  @override
  String get cancelBooking => '取消預約';

  @override
  String get cancelBookingConfirm => '確定要取消這筆預約嗎？';

  @override
  String get cancelSuccess => '已取消預約';

  @override
  String get reschedule => '改期';

  @override
  String get rescheduleTitle => '選擇新的時段';

  @override
  String get rescheduleButton => '改到這個時段';

  @override
  String get rescheduleSuccess => '已完成改期';

  @override
  String get currentBooking => '目前的預約';

  @override
  String get ownerBookingsTitle => '預約管理';

  @override
  String get noBookingsOnDate => '這一天沒有預約';

  @override
  String get customerLabel => '顧客';

  @override
  String ownerCancelConfirm(String customer) {
    return '確定要取消 $customer 的預約嗎？';
  }

  @override
  String get createShopPrompt => '你還沒有建立店家。建立後顧客就能看到並預約你的店。';

  @override
  String get createShopTitle => '建立店家';

  @override
  String get editShopTitle => '店家資料';

  @override
  String get shopName => '店名';

  @override
  String get shopDescription => '介紹';

  @override
  String get shopAddress => '地址';

  @override
  String get shopPhone => '電話';

  @override
  String get timezone => '時區';

  @override
  String get timezoneTaipei => '台北（Asia/Taipei）';

  @override
  String get timezoneTokyo => '東京（Asia/Tokyo）';

  @override
  String get slotLength => '每個時段長度';

  @override
  String minutes(int count) {
    return '$count 分鐘';
  }

  @override
  String get shopSaved => '已儲存店家資料';

  @override
  String get businessHoursTitle => '營業時間';

  @override
  String get businessHoursHint => '關閉的星期幾代表公休，不開放預約。';

  @override
  String get openLabel => '營業';

  @override
  String get hoursSaved => '已儲存營業時間';

  @override
  String get invalidHours => '開始時間必須早於結束時間';

  @override
  String get closedDatesTitle => '公休日';

  @override
  String get addClosedDate => '新增公休日';

  @override
  String get reasonLabel => '原因（選填）';

  @override
  String get noClosedDates => '沒有設定公休日';

  @override
  String get settingsTitle => '設定';

  @override
  String get language => '語言';

  @override
  String get languageSystem => '跟隨系統';

  @override
  String get logout => '登出';

  @override
  String get reminderInfo => '預約開始前 1 小時會收到提醒通知。';

  @override
  String get reminderTitle => '預約提醒';

  @override
  String reminderBody(String shop, String time) {
    return '$shop 的預約將在 $time 開始';
  }

  @override
  String get keepBooking => '保留預約';

  @override
  String get confirmCancelBooking => '確定取消';
}
