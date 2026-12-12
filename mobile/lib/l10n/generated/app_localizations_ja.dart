// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => '予約';

  @override
  String get retry => '再試行';

  @override
  String get cancel => 'キャンセル';

  @override
  String get confirm => 'OK';

  @override
  String get save => '保存';

  @override
  String get delete => '削除';

  @override
  String get back => '戻る';

  @override
  String get errorNetwork => 'サーバーに接続できません。ネットワークを確認してもう一度お試しください。';

  @override
  String get errorUnknown => '予期しないエラーが発生しました。しばらくしてからお試しください。';

  @override
  String get errorValidation => '入力内容に誤りがあります。確認してもう一度お試しください。';

  @override
  String get errorUnauthorized => 'ログインの有効期限が切れました。もう一度ログインしてください。';

  @override
  String get errorForbidden => 'この操作を行う権限がありません。';

  @override
  String get errorEmailAlreadyRegistered => 'このメールアドレスは既に登録されています。';

  @override
  String get errorInvalidCredentials => 'メールアドレスまたはパスワードが正しくありません。';

  @override
  String get errorShopNotFound => '店舗が見つかりません。';

  @override
  String get errorShopAlreadyExists => 'このアカウントには既に店舗があります。';

  @override
  String get errorScheduleSettingsLocked => '今後の予約がある間は、枠の長さとタイムゾーンを変更できません。';

  @override
  String get errorClosedDateAlreadyExists => 'この日は既に休業日に設定されています。';

  @override
  String get errorClosedDateNotFound => 'この日は休業日ではありません。';

  @override
  String get errorBookingNotFound => '予約が見つかりません。';

  @override
  String get errorSlotNotAvailable => 'この時間枠は予約できません。';

  @override
  String get errorSlotAlreadyBooked => 'この時間枠はたった今ほかの方が予約しました。別の時間を選んでください。';

  @override
  String get errorBookingNotModifiable => 'この予約は変更できません。';

  @override
  String get errorConcurrentModification => 'データが更新されました。再読み込みしてからもう一度お試しください。';

  @override
  String get loginTitle => 'ログイン';

  @override
  String get registerTitle => '新規登録';

  @override
  String get email => 'メールアドレス';

  @override
  String get password => 'パスワード';

  @override
  String get displayName => '表示名';

  @override
  String get accountType => 'アカウントの種類';

  @override
  String get roleCustomer => 'お客様';

  @override
  String get roleOwner => '店舗';

  @override
  String get loginButton => 'ログイン';

  @override
  String get registerButton => 'アカウント作成';

  @override
  String get goToRegister => 'アカウントをお持ちでない方はこちら';

  @override
  String get goToLogin => 'アカウントをお持ちの方はこちら';

  @override
  String get validationRequired => '必須項目です';

  @override
  String get validationEmail => '正しいメールアドレスを入力してください';

  @override
  String get validationPasswordLength => 'パスワードは8文字以上にしてください';

  @override
  String get demoAccountsHint =>
      'デモアカウント（パスワードはすべて password123）\nお客様：customer.jp@example.com\n店舗：owner3@example.com';

  @override
  String get navShops => '店舗';

  @override
  String get navBookings => '予約一覧';

  @override
  String get navSettings => '設定';

  @override
  String get navOwnerBookings => '予約管理';

  @override
  String get navOwnerShop => '店舗情報';

  @override
  String get searchHint => '店名・住所で検索';

  @override
  String get noShops => '該当する店舗がありません';

  @override
  String get businessHours => '営業時間';

  @override
  String get closedDay => '定休日';

  @override
  String get chooseDate => '日付を選択';

  @override
  String get chooseTime => '時間を選択';

  @override
  String get noSlotsOnDate => 'この日は予約を受け付けていません';

  @override
  String get noteLabel => '備考（任意）';

  @override
  String get bookButton => '予約する';

  @override
  String get bookingConfirmTitle => '予約の確認';

  @override
  String bookingConfirmMessage(String shop, String dateTime) {
    return '$shop\n$dateTime';
  }

  @override
  String get bookingSuccess => '予約が完了しました！';

  @override
  String shopLocalTimeNote(String timezone) {
    return '時間は店舗の現地時間です（$timezone）';
  }

  @override
  String get upcoming => '今後の予約';

  @override
  String get past => '履歴';

  @override
  String get noUpcomingBookings => '予約はありません';

  @override
  String get noPastBookings => '過去の予約はありません';

  @override
  String get statusConfirmed => '予約済み';

  @override
  String get statusCancelled => 'キャンセル済み';

  @override
  String get cancelledByCustomer => 'お客様がキャンセル';

  @override
  String get cancelledByOwner => '店舗がキャンセル';

  @override
  String get bookingDetailTitle => '予約内容';

  @override
  String get cancelBooking => '予約をキャンセル';

  @override
  String get cancelBookingConfirm => 'この予約をキャンセルしますか？';

  @override
  String get cancelSuccess => '予約をキャンセルしました';

  @override
  String get reschedule => '日時変更';

  @override
  String get rescheduleTitle => '新しい時間を選択';

  @override
  String get rescheduleButton => 'この時間に変更';

  @override
  String get rescheduleSuccess => '日時を変更しました';

  @override
  String get currentBooking => '現在の予約';

  @override
  String get ownerBookingsTitle => '予約管理';

  @override
  String get noBookingsOnDate => 'この日の予約はありません';

  @override
  String get customerLabel => 'お客様';

  @override
  String ownerCancelConfirm(String customer) {
    return '$customer 様の予約をキャンセルしますか？';
  }

  @override
  String get createShopPrompt => 'まだ店舗が登録されていません。登録するとお客様が予約できるようになります。';

  @override
  String get createShopTitle => '店舗を登録';

  @override
  String get editShopTitle => '店舗情報';

  @override
  String get shopName => '店名';

  @override
  String get shopDescription => '紹介文';

  @override
  String get shopAddress => '住所';

  @override
  String get shopPhone => '電話番号';

  @override
  String get timezone => 'タイムゾーン';

  @override
  String get timezoneTaipei => '台北（Asia/Taipei）';

  @override
  String get timezoneTokyo => '東京（Asia/Tokyo）';

  @override
  String get slotLength => '1枠の長さ';

  @override
  String minutes(int count) {
    return '$count分';
  }

  @override
  String get shopSaved => '店舗情報を保存しました';

  @override
  String get businessHoursTitle => '営業時間';

  @override
  String get businessHoursHint => 'オフにした曜日は定休日となり、予約を受け付けません。';

  @override
  String get openLabel => '営業';

  @override
  String get hoursSaved => '営業時間を保存しました';

  @override
  String get invalidHours => '開始時刻は終了時刻より前にしてください';

  @override
  String get closedDatesTitle => '休業日';

  @override
  String get addClosedDate => '休業日を追加';

  @override
  String get reasonLabel => '理由（任意）';

  @override
  String get noClosedDates => '休業日は設定されていません';

  @override
  String get settingsTitle => '設定';

  @override
  String get language => '言語';

  @override
  String get languageSystem => 'システムに従う';

  @override
  String get logout => 'ログアウト';

  @override
  String get reminderInfo => '予約開始の1時間前にリマインダー通知が届きます。';

  @override
  String get reminderTitle => '予約リマインダー';

  @override
  String reminderBody(String shop, String time) {
    return '$shop のご予約は $time に始まります';
  }

  @override
  String get keepBooking => '予約を残す';

  @override
  String get confirmCancelBooking => 'キャンセルする';
}
