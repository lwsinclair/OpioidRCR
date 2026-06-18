/* Adapted from AdHocQueries/Zip code assignment.sas. The goal is to assign
   each provider their most common facility_location (zip): count encounters
   per provider / zip, then keep the top zip per provider with a
   FIRST.providerid BY-group step after sorting by the descending count.
   The PROC SQL aggregation (count ... group by ... order by ... desc) and
   the FIRST. selection are kept as written upstream; the per-year split is
   omitted so the assignment runs on the bundled sample, and the libname is
   pointed at the bundled data. */

proc sql;
  create table want as
    select count(facility_location) as comzip, facility_location, providerid
    from indata.encounter
    group by providerid, facility_location
    order by providerid, comzip desc
    ;
quit;

data want1;
  set want;
  by providerid descending comzip;
  if first.providerid;
run;

title "Most common facility zip per provider";
proc print data=want1 noobs;
run;
