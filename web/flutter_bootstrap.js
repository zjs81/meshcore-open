{{flutter_js}}
{{flutter_build_config}}
// Fallback fonts come from this host (scripts/web_fallback_fonts.dart), not fonts.gstatic.com.
_flutter.loader.load({
  config: {
    fontFallbackBaseUrl: new URL('fallback-fonts/', document.baseURI).href,
  },
});
