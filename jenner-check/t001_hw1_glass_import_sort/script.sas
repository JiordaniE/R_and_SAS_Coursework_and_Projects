*****************;
*Jiordani Etienne;
*Homework 1 - Question 2;
/* Adapted for Jenner: PROC IMPORT from a remote URL is swapped for
   an inline DATALINES block matching the same glass-identification
   schema (the runner uploads only script text, no data files). The
   SORT/PRINT logic is unchanged. */
*****************;

Data Glass;
	Input Id RI Na Mg Al Si K Ca Ba Fe Type;
	Datalines;
1 1.52101 13.64 4.49 1.10 71.78 0.06 8.75 0.00 0.00 1
2 1.51761 13.89 3.60 1.36 72.73 0.48 7.83 0.00 0.00 1
3 1.51618 13.53 3.55 1.54 72.99 0.39 7.78 0.00 0.00 1
4 1.51766 13.21 3.69 1.29 72.61 0.57 8.22 0.00 0.00 1
5 1.51742 13.27 3.62 1.24 73.08 0.55 8.07 0.00 0.00 1
6 1.51596 12.79 3.61 1.62 72.97 0.64 8.07 0.00 0.26 1
7 1.51909 13.89 3.53 1.32 71.81 0.51 8.24 0.00 0.00 1
8 1.51779 13.21 3.39 1.33 72.76 0.59 8.59 0.00 0.00 2
9 1.51674 12.79 3.52 1.54 73.36 0.66 7.90 0.00 0.00 2
10 1.51299 14.40 1.74 1.54 74.55 0.00 7.59 0.00 0.00 2
11 1.53125 10.73 0.00 2.10 69.81 0.58 13.30 3.15 0.28 5
12 1.52223 13.21 3.69 1.29 72.95 0.57 8.22 0.00 0.00 6
13 1.51590 13.02 3.63 1.29 72.95 0.57 8.32 0.00 0.00 1
14 1.51968 14.56 0.00 0.56 73.48 0.00 11.22 0.00 0.00 7
15 1.51115 17.38 0.00 0.34 75.41 0.00 6.65 0.00 0.00 7
;
Run;

Proc Sort Data = Glass OUT = sortedGlass;
	By Ba;
Run;

Proc Print Data = sortedGlass;
Run;

*The first value of Ba is 0;
