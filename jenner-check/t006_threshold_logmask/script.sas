/* Adapted from Final_rewrite_log.sas. Two pieces of the log-masking program
   are exercised here without any external files:

   1. %createThreshOldCat -- maps the numeric &THRESHOLD into a category
      label using %if / %eval range tests (the symbolic AND operator is
      written with the AND keyword here).
   2. The cell-masking transform -- locate an "observations" count in a log
      line with INDEXW, pull the number with SCAN/COUNTW/SUBSTR, and rewrite
      it with TRANWRD when it falls below the threshold. The same INDEXW /
      SCAN / TRANWRD logic from the program is applied to a few sample log
      lines provided inline (standing in for the captured .log file). */

%let THRESHOLD = 11;

%let THRESHOLDCAT=?;
%macro createThreshOldCat();
	%if %eval(&THRESHOLD.=0) %then %do;
		%let THRESHOLDCAT=0;
	%end;
	%if %eval(0<&THRESHOLD. AND &THRESHOLD.<11) %then %do;
		%let THRESHOLDCAT=1-10;
	%end;
	%if %eval(10<&THRESHOLD. AND &THRESHOLD.<21) %then %do;
		%let THRESHOLDCAT=11-20;
	%end;
	%if %eval(21<&THRESHOLD. AND &THRESHOLD.<50) %then %do;
		%let THRESHOLDCAT=21-50;
	%end;
	%if %eval(51<&THRESHOLD. AND &THRESHOLD.<100) %then %do;
		%let THRESHOLDCAT=51-100;
	%end;
	%if %eval(&THRESHOLD.>100) %then %do;
		%let THRESHOLDCAT=100+;
	%end;
%mend createThreshOldCat;
%createThreshOldCat();

%put NOTE: THRESHOLDCAT resolves to &THRESHOLDCAT.;

data _log;
  length var1 $1000;
  input var1 $char80.;
datalines;
NOTE: There were 7 observations read from the data set WORK.RARE.
NOTE: There were 4523 observations read from the data set WORK.COMMON.
NOTE: The data set WORK.SMALL has 3 observations and 5 variables.
;
run;

data masked;
  set _log;
  format num $10. var2 $1030.;
  pos=indexw(var1,"observations");
  var2=var1;
  if pos>0 then do;
    num=scan(var1,countw(substr(var1,1,pos-1)));
    if missing(num)=1 then num=".";
    if (upcase(num) not in ("NO","SELECT")) then do;
      if 0 < input(num,best.) < &threshold. then do;
        var2=TRANWRD(var1,compress(num),"[number is masked (&thresholdcat.)]");
      end;
    end;
  end;
  keep var1 var2;
run;

title "Low cell-count log masking (threshold = &THRESHOLD, category &THRESHOLDCAT)";
proc print data=masked noobs;
run;
