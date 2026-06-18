/* Adapted from table_profiling.sas: the %dxprofiling macro builds a
   "top diagnosis codes" frequency table for a sub-population by joining
   the flat file to the diagnosis table on PATID, counting DX within
   DX_TYPE, and then masking any cell whose frequency falls below the
   low-cell-count threshold. Macro body kept verbatim; the DRNOC output
   library is redirected to WORK so it runs standalone. The macro is
   invoked once for the "ALL" sub-population, exactly as upstream. */

%macro dxprofiling(flatfile,proftable);
proc sql noprint outobs=1000;
  create table &proftable as
  select distinct dx, dx_type, count(dx) as freq
  from dmlocal.&flatfile as O, indata.diagnosis as D
  where O.patid=D.patid
  group by dx
  order by freq desc;
quit;
data &proftable;
  set &proftable;
  if 0 < freq < &threshold then freq = .t;
run;
%mend;

/*Profiling TABLE - ALL*/
%dxprofiling(opioid_flat_file,profiling_dx_all);

title "Top diagnosis codes - ALL sub-population (low cells masked)";
proc print data=profiling_dx_all noobs;
run;
