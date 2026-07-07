
data dates;
    input Date : mmddyy8.;

    if year(Date) <= 6 then
        Date = mdy(month(Date), day(Date), 2000 + year(Date));
    else
        Date = mdy(month(Date), day(Date), 1900 + year(Date));

    format Date mmddyy10.;

datalines;
01/01/11
02/23/05
03/15/15
05/09/06
;


data DateCheck;
    input Date;
    format Date date_new mmddyy10.;
    if mod(month(Date), 2) = 0 then
        date_new = mdy(month(Date), 15, year(Date));
    else
        date_new = Date;

datalines;
20520
21522
22567
25642
;

data LastDay;
    input Year Month Day;
    format date_new mmddyy10.;
    date_new = intnx('month', mdy(Month,1,Year), 0, 'end');

datalines;
2002 1 .
2005 2 .
2010 3 .
2009 4 .
2006 8 .
2010 7 .
1998 11 .
;

