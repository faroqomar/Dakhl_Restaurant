/// Canonical stored Arabic names of the four built-in spending categories.
///
/// This is the single source for persisted values (legacy codec defaults,
/// category validation) and for display translation of untouched built-ins.
/// Persisted names stay Arabic; only display text is localized.
const Map<String, String> coreCategoryNames = {
  'samoon': 'الصمون',
  'bread': 'الخبز',
  'falafel': 'الفلافل',
  'market': 'الأسواق',
};
