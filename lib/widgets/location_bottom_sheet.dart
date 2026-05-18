// lib/widgets/location_bottom_sheet.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/location_data.dart';
import '../providers/location_provider.dart';

enum SheetStep { country, province, city }

class LocationBottomSheet extends StatefulWidget {
  const LocationBottomSheet({super.key});

  @override
  State<LocationBottomSheet> createState() => _LocationBottomSheetState();
}

class _LocationBottomSheetState extends State<LocationBottomSheet>
    with TickerProviderStateMixin {
  SheetStep _step = SheetStep.country;
  Country? _pendingCountry;
  Province? _pendingProvince;

  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    _slideController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  void _goToStep(SheetStep step) {
    _slideController.reset();
    setState(() => _step = step);
    _slideController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0f172a),
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHandle(),
          _buildHeader(context),
          const SizedBox(height: 4),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.55,
            ),
            child: SlideTransition(
              position: _slideAnimation,
              child: _buildStepContent(context),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
        ],
      ),
    );
  }

  Widget _buildHandle() {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: Colors.white24,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    String title;
    bool canGoBack = _step != SheetStep.country;

    switch (_step) {
      case SheetStep.country:
        title = 'Select Country';
        break;
      case SheetStep.province:
        title = '${_pendingCountry?.flagEmoji ?? ''} ${_pendingCountry?.name ?? ''} — Region';
        break;
      case SheetStep.city:
        title = '${_pendingProvince?.name ?? ''} — City';
        break;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          if (canGoBack)
            GestureDetector(
              onTap: () {
                if (_step == SheetStep.city) {
                  _goToStep(SheetStep.province);
                } else {
                  _goToStep(SheetStep.country);
                }
              },
              child: Container(
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: Colors.white70, size: 16),
              ),
            ),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.close_rounded,
                  color: Colors.white70, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent(BuildContext context) {
    switch (_step) {
      case SheetStep.country:
        return _buildCountryList(context);
      case SheetStep.province:
        return _buildProvinceList(context);
      case SheetStep.city:
        return _buildCityList(context);
    }
  }

  Widget _buildCountryList(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      shrinkWrap: true,
      itemCount: locationData.length,
      itemBuilder: (context, i) {
        final country = locationData[i];
        return _LocationTile(
          leading: Text(country.flagEmoji,
              style: const TextStyle(fontSize: 24)),
          title: country.name,
          subtitle: '${country.provinces.length} regions',
          onTap: () {
            setState(() => _pendingCountry = country);
            context.read<LocationProvider>().selectCountry(country);
            _goToStep(SheetStep.province);
          },
        );
      },
    );
  }

  Widget _buildProvinceList(BuildContext context) {
    if (_pendingCountry == null) return const SizedBox();
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      shrinkWrap: true,
      itemCount: _pendingCountry!.provinces.length,
      itemBuilder: (context, i) {
        final province = _pendingCountry!.provinces[i];
        final hasCities = province.cities.isNotEmpty;
        return _LocationTile(
          leading: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: hasCities
                  ? const Color(0xFF0ea5e9).withValues(alpha: 0.2)
                  : Colors.white10,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              hasCities ? Icons.location_city_rounded : Icons.map_outlined,
              color: hasCities ? const Color(0xFF0ea5e9) : Colors.white38,
              size: 18,
            ),
          ),
          title: province.name,
          subtitle: hasCities
              ? '${province.cities.length} city available'
              : 'Coming soon',
          subtitleColor: hasCities ? const Color(0xFF22d3ee) : Colors.white38,
          onTap: hasCities
              ? () {
                  setState(() => _pendingProvince = province);
                  context.read<LocationProvider>().selectProvince(province);
                  _goToStep(SheetStep.city);
                }
              : null,
        );
      },
    );
  }

  Widget _buildCityList(BuildContext context) {
    if (_pendingProvince == null) return const SizedBox();
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      shrinkWrap: true,
      itemCount: _pendingProvince!.cities.length,
      itemBuilder: (context, i) {
        final city = _pendingProvince!.cities[i];
        return _LocationTile(
          leading: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0ea5e9), Color(0xFF14b8a6)],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.storefront_rounded,
                color: Colors.white, size: 18),
          ),
          title: city.name,
          subtitle: city.serverUrl,
          onTap: () {
            context.read<LocationProvider>().selectCity(city);
            Navigator.pop(context);
          },
        );
      },
    );
  }
}

class _LocationTile extends StatelessWidget {
  final Widget leading;
  final String title;
  final String subtitle;
  final Color? subtitleColor;
  final VoidCallback? onTap;

  const _LocationTile({
    required this.leading,
    required this.title,
    required this.subtitle,
    this.subtitleColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onTap == null ? 0.45 : 1.0,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              leading,
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: subtitleColor ?? Colors.white54,
                        fontSize: 12,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (onTap != null)
                const Icon(Icons.chevron_right_rounded,
                    color: Colors.white38, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
