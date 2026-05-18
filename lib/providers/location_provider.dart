// lib/providers/location_provider.dart

import 'package:flutter/foundation.dart';
import '../models/location_data.dart';

const String kDefaultServerUrl = 'https://lp.pantrypoints.com';

class LocationProvider extends ChangeNotifier {
  Country? _selectedCountry;
  Province? _selectedProvince;
  City? _selectedCity;
  String _currentServerUrl = kDefaultServerUrl;

  Country? get selectedCountry => _selectedCountry;
  Province? get selectedProvince => _selectedProvince;
  City? get selectedCity => _selectedCity;
  String get currentServerUrl => _currentServerUrl;

  String get locationLabel {
    if (_selectedCity != null &&
        _selectedProvince != null &&
        _selectedCountry != null) {
      return '${_selectedCity!.name}, ${_selectedProvince!.name}, ${_selectedCountry!.name}';
    }
    if (_selectedProvince != null && _selectedCountry != null) {
      return '${_selectedProvince!.name}, ${_selectedCountry!.name}';
    }
    if (_selectedCountry != null) {
      return _selectedCountry!.name;
    }
    return 'Las Piñas, NCR, Philippines';
  }

  void selectCountry(Country country) {
    _selectedCountry = country;
    _selectedProvince = null;
    _selectedCity = null;
    notifyListeners();
  }

  void selectProvince(Province province) {
    _selectedProvince = province;
    _selectedCity = null;
    notifyListeners();
  }

  void selectCity(City city) {
    _selectedCity = city;
    _currentServerUrl = city.serverUrl;
    notifyListeners();
  }

  void resetToDefault() {
    _selectedCountry = locationData.firstWhere((c) => c.name == 'Philippines');
    _selectedProvince =
        _selectedCountry!.provinces.firstWhere((p) => p.name == 'NCR');
    _selectedCity = _selectedProvince!.cities.first;
    _currentServerUrl = kDefaultServerUrl;
    notifyListeners();
  }
}
