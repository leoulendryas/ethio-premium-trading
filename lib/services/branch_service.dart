import '../models/branch.dart';

class BranchService {
  BranchService._();

  static const String appleMapsUrl =
      'https://maps.apple.com/maps?ll=9.032129850433638,38.74166099991801&q=9.032129850433638,38.74166099991801&t=m';
  static const String googleMapsUrl =
      'https://maps.google.com/?q=9.032129850433638,38.74166099991801';
  static const double latitude = 9.032129850433638;
  static const double longitude = 38.74166099991801;

  static final List<Branch> branches = [
    const Branch(
      id: 'branch-main',
      nameEn: 'Main Commercial Branch & Distribution Depot',
      nameAm: 'ዋና የሽያጭና የስርጭት ማዕከል',
      cityEn: 'Addis Ababa (Addis Ketema)',
      cityAm: 'አዲስ አበባ (አዲስ ከተማ)',
      addressEn:
          'Kenya Street, Mintaf Tera / American Gibi, Addis Ketema, Addis Ababa, Ethiopia',
      addressAm:
          'ኬንያ ጎዳና፣ ምንጣፍ ተራ / አሜሪካን ግቢ፣ አዲስ ከተማ፣ አዲስ አበባ፣ ኢትዮጵያ',
      phone: '0952161601',
      email: 'sales@ethiopremiumtrading.com',
      hoursEn: 'Mon – Sat: 7:30 AM – 6:00 PM',
      hoursAm: 'ሰኞ – ቅዳሜ፡ ከጠዋቱ 1:30 – ማታ 12:00',
      servicesEn: [
        'EGA & Corrugated Iron (CIS) Roofing Sheets Fast Loading',
        'Reinforcement Steel (Rebar / ፌሮ) & Tubolare Dispatch',
        'Direct Factory Cement Orders (Dangote, Mugher, National, Lemi)',
        'Technical Specifications & Commercial Project Estimations',
        'Heavy Crane Loading & Fast Site Truck Dispatch across Addis Ababa & Regions',
      ],
      servicesAm: [
        'የጣሪያ ቆርቆሮ (ኢጂኤና CIS) እና ታይልስ ፈጣን ጫኝ',
        'የአርማታ ብረት (ፌሮ) እና የቱቦላሬ መዋቅር ብረት አቅርቦት',
        'ቀጥታ የፋብሪካ ሲሚንቶ ትዕዛዝ (ዳንጎቴ፣ ሙገር፣ ናሽናል፣ ለሚ)',
        'የግንባታ እቃዎች ዝርዝርና የፕሮጀክት ዋጋ ስሌት',
        'በክሬን ማውረጃና ጭነት ወደ ማንኛውም ሳይት ፈጣን ማጓጓዝ',
      ],
      mapQuery: '9.032129850433638,38.74166099991801',
      latitude: latitude,
      longitude: longitude,
      appleMapsUrl: appleMapsUrl,
      googleMapsUrl: googleMapsUrl,
    ),
  ];

  static Branch get mainBranch => branches.first;
}
