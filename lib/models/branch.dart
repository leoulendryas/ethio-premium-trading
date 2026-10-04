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
  final double latitude;
  final double longitude;
  final String appleMapsUrl;
  final String googleMapsUrl;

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
    this.latitude = 9.032129850433638,
    this.longitude = 38.74166099991801,
    this.appleMapsUrl =
        'https://maps.apple.com/maps?ll=9.032129850433638,38.74166099991801&q=9.032129850433638,38.74166099991801&t=m',
    this.googleMapsUrl =
        'https://maps.google.com/?q=9.032129850433638,38.74166099991801',
  });

  String getName(String lang) => lang == 'am' ? nameAm : nameEn;
  String getCity(String lang) => lang == 'am' ? cityAm : cityEn;
  String getAddress(String lang) => lang == 'am' ? addressAm : addressEn;
  String getHours(String lang) => lang == 'am' ? hoursAm : hoursEn;
  List<String> getServices(String lang) => lang == 'am' ? servicesAm : servicesEn;
}
