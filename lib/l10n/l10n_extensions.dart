import 'package:flutter/widgets.dart';
import 'package:kariyer_testi/l10n/app_localizations.dart';
import '../models/riasec_dimension.dart';
import '../models/test_result.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}

extension RiasecDimensionL10n on RiasecDimension {
  String displayName(AppLocalizations l10n) => switch (this) {
        RiasecDimension.realistic => l10n.dimensionRealistic,
        RiasecDimension.investigative => l10n.dimensionInvestigative,
        RiasecDimension.artistic => l10n.dimensionArtistic,
        RiasecDimension.social => l10n.dimensionSocial,
        RiasecDimension.enterprising => l10n.dimensionEnterprising,
        RiasecDimension.conventional => l10n.dimensionConventional,
      };

  String shortDescription(AppLocalizations l10n) => switch (this) {
        RiasecDimension.realistic => l10n.riasecDescRealistic,
        RiasecDimension.investigative => l10n.riasecDescInvestigative,
        RiasecDimension.artistic => l10n.riasecDescArtistic,
        RiasecDimension.social => l10n.riasecDescSocial,
        RiasecDimension.enterprising => l10n.riasecDescEnterprising,
        RiasecDimension.conventional => l10n.riasecDescConventional,
      };
}

extension ConsistencyLevelL10n on ConsistencyLevel {
  String label(AppLocalizations l10n) => switch (this) {
        ConsistencyLevel.high => l10n.consistencyHigh,
        ConsistencyLevel.medium => l10n.consistencyMedium,
        ConsistencyLevel.low => l10n.consistencyLow,
      };
}

String careerInsight(AppLocalizations l10n, String pathCode) {
  return switch (pathCode) {
    'R-MECH' => l10n.insight_R_MECH,
    'R-NET' => l10n.insight_R_NET,
    'R-CIV' => l10n.insight_R_CIV,
    'R-AGRI' => l10n.insight_R_AGRI,
    'I-AI' => l10n.insight_I_AI,
    'I-MED' => l10n.insight_I_MED,
    'I-SCI' => l10n.insight_I_SCI,
    'I-QUANT' => l10n.insight_I_QUANT,
    'A-UIX' => l10n.insight_A_UIX,
    'A-WRITE' => l10n.insight_A_WRITE,
    'A-DIR' => l10n.insight_A_DIR,
    'A-ARCH' => l10n.insight_A_ARCH,
    'S-PSY' => l10n.insight_S_PSY,
    'S-EDU' => l10n.insight_S_EDU,
    'S-NGO' => l10n.insight_S_NGO,
    'S-HR' => l10n.insight_S_HR,
    'E-FOUNDER' => l10n.insight_E_FOUNDER,
    'E-CONSULT' => l10n.insight_E_CONSULT,
    'E-MKT' => l10n.insight_E_MKT,
    'E-LAW' => l10n.insight_E_LAW,
    'C-FIN' => l10n.insight_C_FIN,
    'C-DATA' => l10n.insight_C_DATA,
    'C-ARCHIVE' => l10n.insight_C_ARCHIVE,
    'C-QUAL' => l10n.insight_C_QUAL,
    _ => l10n.insightDefault,
  };
}
