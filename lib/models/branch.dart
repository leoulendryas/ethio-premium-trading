class Branch {
  final String id;
  final String nameEn;
  final String nameAm;
  final String cityEn;
  final String cityAm;
  final String addressEn;
  final String addressAm;
  final String phone;
  final String email;
  final String hoursEn;
  final String hoursAm;
  final List<String> servicesEn;
  final List<String> servicesAm;
  final String mapQuery;

  const Branch({
    required this.id,
    required this.nameEn,
    required this.nameAm,
    required this.cityEn,
    required this.cityAm,
    required this.addressEn,
    required this.addressAm,
    required this.phone,
    required this.email,
    required this.hoursEn,
    required this.hoursAm,
    required this.servicesEn,
    required this.servicesAm,
    required this.mapQuery,
  });

  String getName(String lang) => lang == 'am' ? nameAm : nameEn;
  String getCity(String lang) => lang == 'am' ? cityAm : cityEn;
  String getAddress(String lang) => lang == 'am' ? addressAm : addressEn;
  String getHours(String lang) => lang == 'am' ? hoursAm : hoursEn;
  List<String> getServices(String lang) => lang == 'am' ? servicesAm : servicesEn;
}
