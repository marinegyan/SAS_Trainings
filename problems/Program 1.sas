libname MyLib "/home/u64495074/MyLib";

data school;
    input Age Quiz : $1. Midterm Final;

    if Age = 12 then Grade = 6;
    else if Age = 13 then Grade = 8;

    if Quiz = "A" then QuizNum = 95;
    else if Quiz = "B" then QuizNum = 85;
    else if Quiz = "C" then QuizNum = 75;
    else if Quiz = "D" then QuizNum = 70;
    else if Quiz = "F" then QuizNum = 65;

    Course = 0.2 * QuizNum + 0.3 * Midterm + 0.5 * Final;

datalines;
12 A 92 95
12 B 88 88
13 C 78 75
13 A 92 93
12 F 55 62
13 B 88 82
;

* I also thought about checking the case when no matching IDs exist, but kept the solution simple as required;

data Way1;
    set MyLib.sales;
    if Employee_ID = 121067 or Employee_ID = 121102;
run;

data Way2;
	set MyLib.sales;
	if Employee_ID in(121067, 121102);
run;


data TmpSet;
	set MyLib.sales(keep = Country Salary Gender);
    select (Gender);
        when ("M") GenderNum = 1.5;
        when ("F") GenderNum = 1.7;
        otherwise GenderNum = .;
    end;
run;


data list;
	set MyLib.sales;
	if Country = "US" and Salary < 30000;
run;


data Temp;
	set MyLib.sales;
	length SalaryGroup $7;
	if Salary = . then SalaryGroup = "Missing";
	else if Salary <= 25000 then SalaryGroup = "Low";
	else if Salary <= 30000 then SalaryGroup = "Medium";
	else SalaryGroup = "High";
run;


data Grouping;
	set MyLib.sales;
	if (Country = "US" and Salary > 28000) or
       (Country ^=  "US" and Salary < 30000);
run;



