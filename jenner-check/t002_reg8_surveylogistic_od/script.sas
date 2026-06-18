/* Adapted from regression.sas, "Regression 8: Adjusted risk of overdose."
   The CLASS / CLUSTER / MODEL specification is kept as written upstream
   (binary covariates with reference levels, PATID as the survey cluster,
   EXPB and LINK=LOGIT). The ODS PDF / PROC PRINTTO log plumbing and the
   ODS OUTPUT to the DRNOC library (both site-specific output paths) are
   omitted so the survey model runs standalone against the bundled sample. */

title "Regression 8: Adjusted risk of overdose.";
proc surveylogistic data=opioid_sort;
  class Opioid_Prescription(ref='0') binary_race(ref='0') binary_sex(ref='0') binary_hispanic(ref='0')
        eventyear(ref='2017') OD_PRE_Prior_NotInc_CY(ref='0') PATID;
  cluster PATID;
  model od_pre(event='1') = Opioid_Prescription binary_race binary_sex binary_hispanic AgeAsOfJuly1 eventyear
                            OD_PRE_Prior_NotInc_CY / expb link=logit;
  ods select ModelInfo ConvergenceStatus FitStatistics ParameterEstimates;
run;
quit;
