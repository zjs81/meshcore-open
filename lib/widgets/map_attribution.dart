import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/map_tile_cache_service.dart';

/// The credit the map tiles require, for the map source in use. Each name
/// opens its provider's page.
///
/// A child of every [FlutterMap], in its bottom left corner. Map services
/// forbid covering it: it is [height] high, so panels stay that far from the
/// bottom edge.
class MapAttribution extends StatelessWidget {
  static const double height = 16;

  const MapAttribution({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final settings = context.read<MapTileCacheService>().appSettingsService;
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        final source = MapRasterSourceCatalog.fromSettings(settings.settings);
        return Align(
          alignment: Alignment.bottomLeft,
          child: ColoredBox(
            color: scheme.surfaceContainerLow.withValues(alpha: 0.9),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: height),
              // One line: shrinks instead of growing into the panels above.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4,
                    children: [
                      for (final credit in source.credits)
                        Semantics(
                          link: true,
                          child: GestureDetector(
                            onTap: () => launchUrl(
                              Uri.parse(credit.url),
                              mode: LaunchMode.externalApplication,
                            ),
                            child: MouseRegion(
                              cursor: SystemMouseCursors.click,
                              child: Text(
                                credit.label,
                                style: TextStyle(
                                  fontSize: 12,
                                  height: 1.3,
                                  color: scheme.onSurface,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
