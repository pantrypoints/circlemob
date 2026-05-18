// lib/models/location_data.dart

class City {
  final String name;
  final String serverUrl;

  const City({required this.name, required this.serverUrl});
}

class Province {
  final String name;
  final List<City> cities;

  const Province({required this.name, required this.cities});
}

class Country {
  final String name;
  final String flagEmoji;
  final List<Province> provinces;

  const Country({
    required this.name,
    required this.flagEmoji,
    required this.provinces,
  });
}

final List<Country> locationData = [
  Country(
    name: 'Philippines',
    flagEmoji: '🇵🇭',
    provinces: [
      Province(
        name: 'NCR',
        cities: [
          City(name: 'Las Piñas', serverUrl: 'https://lp.pantrypoints.com'),
        ],
      ),
      Province(name: 'Ilocos Region', cities: []),
      Province(name: 'Cagayan Valley', cities: []),
      Province(name: 'Central Luzon', cities: []),
      Province(name: 'CALABARZON', cities: []),
      Province(name: 'MIMAROPA', cities: []),
      Province(name: 'Bicol Region', cities: []),
      Province(name: 'Western Visayas', cities: []),
      Province(name: 'Central Visayas', cities: []),
      Province(name: 'Eastern Visayas', cities: []),
      Province(name: 'Zamboanga Peninsula', cities: []),
      Province(name: 'Northern Mindanao', cities: []),
      Province(name: 'Davao Region', cities: []),
      Province(name: 'SOCCSKSARGEN', cities: []),
      Province(name: 'Caraga', cities: []),
      Province(name: 'BARMM', cities: []),
      Province(name: 'CAR', cities: []),
    ],
  ),
  Country(
    name: 'Vietnam',
    flagEmoji: '🇻🇳',
    provinces: [
      Province(name: 'Hanoi', cities: []),
      Province(name: 'Ho Chi Minh City', cities: []),
      Province(name: 'Da Nang', cities: []),
      Province(name: 'Hai Phong', cities: []),
      Province(name: 'Can Tho', cities: []),
      Province(name: 'Binh Duong', cities: []),
      Province(name: 'Dong Nai', cities: []),
      Province(name: 'Khanh Hoa', cities: []),
    ],
  ),
  Country(
    name: 'Pakistan',
    flagEmoji: '🇵🇰',
    provinces: [
      Province(name: 'Punjab', cities: []),
      Province(name: 'Sindh', cities: []),
      Province(name: 'Khyber Pakhtunkhwa', cities: []),
      Province(name: 'Balochistan', cities: []),
      Province(name: 'Gilgit-Baltistan', cities: []),
      Province(name: 'Azad Kashmir', cities: []),
      Province(name: 'Islamabad Capital Territory', cities: []),
    ],
  ),
  Country(
    name: 'Congo',
    flagEmoji: '🇨🇩',
    provinces: [
      Province(name: 'Kinshasa', cities: []),
      Province(name: 'Kongo Central', cities: []),
      Province(name: 'Kwango', cities: []),
      Province(name: 'Kwilu', cities: []),
      Province(name: 'Mai-Ndombe', cities: []),
      Province(name: 'Kasaï', cities: []),
      Province(name: 'Kasaï-Central', cities: []),
      Province(name: 'Kasaï-Oriental', cities: []),
    ],
  ),
  Country(
    name: 'India',
    flagEmoji: '🇮🇳',
    provinces: [
      Province(name: 'Maharashtra', cities: []),
      Province(name: 'Uttar Pradesh', cities: []),
      Province(name: 'Tamil Nadu', cities: []),
      Province(name: 'Karnataka', cities: []),
      Province(name: 'Gujarat', cities: []),
      Province(name: 'Rajasthan', cities: []),
      Province(name: 'West Bengal', cities: []),
      Province(name: 'Andhra Pradesh', cities: []),
      Province(name: 'Telangana', cities: []),
      Province(name: 'Kerala', cities: []),
    ],
  ),
  Country(
    name: 'Japan',
    flagEmoji: '🇯🇵',
    provinces: [
      Province(name: 'Tokyo', cities: []),
      Province(name: 'Osaka', cities: []),
      Province(name: 'Kanagawa', cities: []),
      Province(name: 'Aichi', cities: []),
      Province(name: 'Saitama', cities: []),
      Province(name: 'Chiba', cities: []),
      Province(name: 'Hyogo', cities: []),
      Province(name: 'Hokkaido', cities: []),
      Province(name: 'Fukuoka', cities: []),
      Province(name: 'Kyoto', cities: []),
    ],
  ),
];
