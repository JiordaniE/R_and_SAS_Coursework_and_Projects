**********************************;
*Jiordani Etienne;
*Homework 3 - Questions 2-5;
/* Adapted for Jenner: the xlsx source behind Jretienn.beans is
   swapped for an inline DATALINES block matching the same Dry Bean
   Dataset schema (the runner uploads only script text, no data
   files). The DATA step, PROC FREQ, PROC MEANS, and PROC CORR are
   unchanged. */
***********************************;

Data beans;
	Input Area Perimeter MajorAxisLength MinorAxisLength AspectRatio
		Eccentricity ConvexArea EquivDiameter Extent Solidity Roundness Class $;
	Datalines;
28395 610.291 208.178 173.888 1.197 0.549 28715 190.141 0.763 0.9887 0.9580 SEKER
28734 638.018 200.525 182.734 1.097 0.412 29172 191.273 0.784 0.9850 0.8870 SEKER
29380 624.110 212.826 175.931 1.210 0.563 29564 193.411 0.778 0.9938 0.9470 SEKER
30140 678.221 238.278 161.472 1.476 0.735 30693 195.939 0.735 0.9820 0.8230 DERMASON
30279 682.181 239.583 161.756 1.481 0.738 30987 196.348 0.740 0.9772 0.8155 DERMASON
29988 671.548 224.671 171.048 1.313 0.649 30435 195.415 0.741 0.9853 0.8375 DERMASON
50259 829.187 326.147 197.006 1.656 0.797 51083 253.086 0.612 0.9839 0.9200 BOMBAY
49653 830.481 325.171 196.264 1.657 0.798 50464 251.480 0.588 0.9839 0.9052 BOMBAY
48853 809.581 313.253 199.145 1.573 0.772 49561 249.478 0.632 0.9857 0.9370 BOMBAY
33089 687.264 247.424 171.335 1.444 0.721 33440 205.309 0.789 0.9895 0.8790 HOROZ
33513 693.203 251.076 170.727 1.471 0.732 33962 206.628 0.769 0.9868 0.8760 HOROZ
33078 690.328 251.923 168.640 1.494 0.745 33470 205.281 0.708 0.9883 0.8700 HOROZ
39463 730.412 258.401 195.598 1.321 0.653 39802 224.135 0.775 0.9915 0.9300 SIRA
39560 731.815 258.891 195.842 1.322 0.654 39914 224.373 0.766 0.9911 0.9280 SIRA
39130 725.348 255.663 195.612 1.307 0.644 39498 223.204 0.780 0.9907 0.9350 SIRA
31895 672.847 246.373 166.291 1.481 0.737 32306 201.586 0.696 0.9873 0.8850 HOROZ
40103 738.121 262.520 196.079 1.339 0.665 40497 226.109 0.740 0.9903 0.9260 SIRA
27995 604.318 207.302 172.664 1.200 0.552 28230 188.782 0.751 0.9917 0.9640 SEKER
30670 682.984 251.499 157.410 1.598 0.780 31051 197.688 0.729 0.9877 0.8280 DERMASON
50900 835.909 330.108 197.664 1.670 0.801 51720 254.635 0.601 0.9841 0.9160 BOMBAY
;
Run;

*Question 2;
*Return Question 3 Homework 2;
Data Beans1;
	Set beans;
	Drop EquivDiameter Extent;
	Rename MajorAxisLength=LengthMaj
	MinorAxisLength=LengthMin;
	Label Solidity = 'Ratio Of Pixels In The Convex Shell To Beans' Area =
	'Area Of Bean Zone And Pixels Within Boundaries'
	Eccentricity = 'Eccentricity Of The Ellipse';
	Where Class IN ('DERMASON', 'BOMBAY', 'HOROZ', 'SIRA', 'SEKER');
	Average = Mean(MajorAxisLength, MinorAxisLength);
	Length Round $7;
	If (Roundness >.9086091) Then Round = "Large";
	Else If (Roundness>.8713247 And Roundness<=.9086091) Then Round = "Middle";
	Else Round = "Small";
Run;

*Question 3;
*Create a two-way contingency table;
Proc freq Data = Beans1;
Where  LengthMaj < 390.7171;
Table Class*Round / Expected NoCol NoRow;
Run;

*Question 4;
*Make summary statistics for Area and Perimeter Variables for all classes of beans;
Proc Means Data = beans1 StdDev P5 Var Median;
Class Class;
Var Area Perimeter;
Run;

*Question 5;
*Make a spearman correlation;
Proc Corr Data = Beans1 Spearman;
Var Area Perimeter AspectRatio Eccentricity ConvexArea;
Run;
