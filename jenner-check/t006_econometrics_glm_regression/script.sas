************************************;
*Jiordani Etienne;
*Simple Regression Project;
/* Adapted for Jenner: the xlsx source behind Regpro.SimplReg is
   swapped for an inline DATALINES block built to the script's own
   column names (the runner uploads only script text, no data
   files). The SGPLOT and GLM regression calls are unchanged. */
************************************;

Data SimplReg;
	Length State $14;
	Input State $ Income Education Poverty Governor EmpRt;
	Datalines;
Alabama 50536 85.3 15.5 1 55.8
Alaska 77790 92.6 10.7 0 62.9
Arizona 58945 87.0 13.0 1 58.6
Arkansas 47597 86.5 16.0 1 56.4
California 75235 83.4 12.3 0 61.3
Colorado 72331 91.6 9.6 0 66.5
Connecticut 78833 90.5 10.0 0 62.9
Delaware 68287 89.9 11.6 0 60.3
Florida 55660 88.3 12.7 1 58.6
Georgia 58700 87.6 13.4 1 61.5
Hawaii 83102 91.9 9.3 0 60.9
Idaho 60999 90.7 11.4 1 63.5
Illinois 69187 88.6 11.5 0 63.2
Indiana 57603 88.6 12.2 1 62.4
Iowa 61691 92.8 11.1 1 66.2
Kansas 64124 90.5 11.6 1 64.7
Kentucky 52295 86.4 16.3 1 57.4
Louisiana 49469 84.6 18.9 1 57.0
Maine 59489 92.8 10.9 0 59.6
Maryland 86738 90.6 9.0 0 63.6
Massachusetts 85843 90.7 9.4 0 63.8
Michigan 59584 90.6 13.9 1 59.5
Minnesota 74593 93.5 9.0 0 68.4
Mississippi 45792 84.2 19.6 1 53.6
Missouri 57409 89.0 12.9 1 60.4
;
Run;

*Make a histogram of median income;
Proc SGPlot data = SimplReg;
Histogram Income/ Binwidth= 10000;
Run;

*Make a regression of education of individuals with a high school diploma or
higher and poverty;
Proc SGPlot data = SimplReg;
Reg x = Education y = Poverty;
Run;

*Make a regression analysis of education of individuals with a high school diploma
or higher and poverty;
Proc GLM data = SimplReg plots = all;
Model Poverty = Education;
Run;

*Make a multiple linear regression of median income, education, governor political
affiliation, employment rate, and poverty;
Proc GLM data = SimplReg plots = all;
Model Poverty = Income Education Governor EmpRt /clparm cli;
Run;
