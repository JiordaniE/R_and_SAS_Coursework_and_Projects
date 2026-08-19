*************************************************;
*Jiordani Etienne;
*Homework 4 - Questions 3-7;
/* Adapted for Jenner: the remote CSV import behind jretienn.garment
   is swapped for an inline DATALINES block matching the same
   Garment Employee Productivity schema (the runner uploads only
   script text, no data files). The SORT, MEANS, DATA-step cleanup,
   CORR, and GLM regression are unchanged. */
*************************************************;

Data garment;
	Length day $10 department $10;
	Input day $ department $ team smv wip actual_productivity;
	Datalines;
Sunday sweing 8 26.16 1108 0.807671
Sunday finishing 1 3.94 . 0.886500
Sunday sweing 11 11.41 968 0.800570
Sunday sweing 12 11.41 968 0.800570
Sunday sweing 6 25.90 1170 0.755167
Monday sweing 7 25.90 984 0.757333
Monday finishing 8 3.94 . 0.700083
Monday sweing 3 20.79 795 0.628840
Monday sweing 2 20.79 795 0.716667
Tuesday sweing 5 15.26 730 0.700889
Tuesday finishing 9 3.94 . 0.821467
Tuesday sweing 1 30.10 1417 0.585957
Wednesday sweing 4 22.52 1417 0.732833
Wednesday finishing 10 3.94 . 0.750500
Wednesday sweing 9 18.79 795 0.809614
Thursday sweing 10 29.40 1417 0.750160
Thursday finishing 2 3.94 . 0.706667
Thursday sweing 5 18.79 780 0.808036
Saturday sweing 6 25.90 1170 0.800400
Saturday finishing 3 3.94 . 0.706250
;
Run;

*Question 3;
*Sort by day;
Proc sort data = garment;
by day;
run;

*Find mean and SD of wip;
Proc means data = garment mean std;
by day;
var wip;
run;

*Question 4;
*rename observations;
data garm;
set garment;
if (Department = 'sweing') then Department = "sewing";
if (wip = .) and (day = 'Sunday') then wip = 1009.9;
else if (wip = .) and (day = 'Monday') then wip = 1917.74;
else if (wip = .) and (day = 'Tuesday') then wip = 994.1428571;
else if (wip = .) and (day = 'Wednesday') then wip = 951.3333333;
else if (wip = .) and (day = 'Thursday') then wip = 364.7211968;
else if (wip = .) and (day = 'Saturday') then wip = 305.3159010;
run;

*Question 5;
*Find correlation;
proc corr data = garm;
var team smv actual_productivity;
run;

*Question 6;
Proc sgplot data = garm;
scatter x = team y = actual_productivity/Group = day;
run;

*Question 7;
*Make a simple linear regression with diagnostic plots;
Proc glm data = garm plots = all;
model actual_productivity = team;
run;
