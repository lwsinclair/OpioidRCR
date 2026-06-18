/* Adapted from Final_regression.sas, "Regression 1: Adjusted risk of OUD
   in patients with opioid exposure - Cancer Excluded."
   The CLASS/MODEL specification and the ODS SELECT table list are kept
   exactly as written upstream; only the ODS PDF / PROC PRINTTO log
   plumbing (which depends on site-specific output paths) is omitted so
   the model runs standalone against the bundled sample. */

title "Regression 1: Adjusted risk of OUD in patients with opioid exposure - Cancer Excluded.";
proc logistic data=dmlocal.opioid_flat_model_binary descending;
  class binary_race(ref='01') binary_sex(ref='01') binary_hispanic(ref='01') AGEGRP1(ref='>=65') eventyear(ref='2017') ;
  model Opioid_Use_DO_Any_Prior=opioid_flag binary_race binary_sex binary_hispanic AGEGRP1 eventyear;
  ods select ModelInfo ConvergenceStatus FitStatistics GlobalTests ModelANOVA ParameterEstimates OddsRatios Association;
run;
