options obs=100;

/* Bundle setup: stand in for the project DMLocal and INDATA libraries.
   In the pipeline dmlocal.opioid_flat_file is a sub-population patient
   table and indata.diagnosis is the PCORnet-CDM diagnosis table. Here
   both are small self-contained samples with the columns %dxprofiling
   reads (PATID join key; DX and DX_TYPE for the frequency count). */
libname dmlocal '.';
libname indata  '.';

%let threshold = 11;   /* low-cell-count masking threshold, as in master.sas */

data dmlocal.opioid_flat_file;
  input patid;
datalines;
1001
1002
1003
1004
1005
1006
1007
1008
1009
1010
1011
1012
1013
1014
1015
1016
1017
1018
1019
1020
1021
1022
1023
1024
1025
1026
1027
1028
1029
1030
;
run;

data indata.diagnosis;
  length dx $8 DX_TYPE $2;
  input patid dx $ DX_TYPE $;
datalines;
1011 E11.9 09
1006 M54.5 09
1029 I10 10
1021 F11.20 10
1026 F41.9 09
1029 F32.9 09
1023 I10 09
1016 F32.9 10
1024 F41.9 10
1009 F32.9 10
1015 F17.210 10
1006 E11.9 09
1010 R52 10
1012 F17.210 09
1022 F32.9 09
1009 R52 09
1015 E11.9 09
1018 F11.20 10
1025 E11.9 09
1020 F17.210 10
1005 F41.9 09
1030 I10 09
1019 I10 09
1001 G89.4 09
1005 F17.210 10
1019 G89.4 09
1022 M54.5 09
1020 I10 10
1028 I10 10
1001 R52 10
1012 E11.9 10
1028 F41.9 10
1007 Z79.891 10
1008 E11.9 10
1022 F17.210 09
1016 E11.9 10
1007 F41.9 09
1005 F41.9 09
1003 E11.9 10
1006 F11.20 09
1017 M54.5 09
1009 F32.9 10
1016 Z79.891 09
1030 F17.210 10
1030 M54.5 09
1027 F41.9 10
1013 F11.20 09
1024 F32.9 09
1025 F17.210 09
1008 M54.5 10
1008 G89.4 09
1017 E11.9 09
1002 R52 10
1029 I10 09
1004 R52 09
1003 F41.9 09
1014 F11.20 10
1003 F32.9 09
1020 F17.210 09
;
run;
