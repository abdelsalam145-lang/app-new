/// بيانات البائع النظامية المستخدمة في الفاتورة الضريبية ورمز ZATCA QR.
///
/// ملاحظة: الرقم الضريبي مزوّد من العميل. استكمل [crNumber] و[address] و[phone]
/// بالقيم الرسمية قبل الإنتاج (قيم مؤقتة حالياً).
class CompanyInfo {
  const CompanyInfo({
    required this.name,
    required this.vatNumber,
    required this.crNumber,
    required this.address,
    required this.phone,
  });

  /// الاسم النظامي للبائع (يظهر في الفاتورة ورمز QR).
  final String name;

  /// الرقم الضريبي (VAT) — 15 رقمًا.
  final String vatNumber;

  /// رقم السجل التجاري.
  final String crNumber;

  /// العنوان الوطني المختصر.
  final String address;

  /// رقم التواصل.
  final String phone;

  /// بيانات شركة عاصمة الكون للمصاعد.
  static const CompanyInfo asemaaElkoon = CompanyInfo(
    name: 'عاصمة الكون للمصاعد',
    vatNumber: '300298564600003',
    crNumber: '4031226005',
    address: 'المملكة العربية السعودية', // TODO: العنوان الوطني المختصر
    phone: '', // TODO: رقم التواصل
  );
}
