class AppConstants {
  static const String developerName = 'Ahmed Tarek';
  static const String developerNameAr = 'أحمد طارق';
  static const String developerTitle = 'Flutter & POS Systems Engineer';
  static const String developerTitleAr = 'مهندس تطبيقات Flutter وأنظمة نقاط البيع';

  static const String brandName = 'MODU';
  static const String productDesktop = 'ModuPOS';
  static const String productMobile = 'ModuX';
  static const String slogan = 'One Business. One System';

  static const String appTitle = 'Ahmed Tarek — Flutter & POS Systems Engineer | MODU';

  static const String email = 'modytareq225@gmail.com';
  static const String phone = '+201092400184';
  static const String cleanPhone = '201092400184';
  static const String whatsapp = 'https://wa.me/201092400184';
  static const String github = 'https://github.com/A7MEDTAREK2';
  static const String linkedin = 'https://www.linkedin.com/in/ahmed-tarek-6881a8203';
  static const String facebook = 'https://www.facebook.com/1573465775847450';

  static const double maxWidth = 1220;
  static const double sectionPadding = 84.0;
  static const double cardBorderRadius = 20.0;
  static const double buttonHeight = 52.0;

  static String whatsappContactUrl({required bool isAr, String? customText}) {
    final defaultMsg = isAr
        ? 'السلام عليكم مهندس أحمد، شفت البورتفوليو بتاعك ومنظومة MODU وحابب أتواصل معاك.'
        : 'Hello Ahmed, I saw your portfolio and the MODU ecosystem and would like to get in touch.';
    final encoded = Uri.encodeComponent(customText ?? defaultMsg);
    return 'https://wa.me/$cleanPhone?text=$encoded';
  }
}
