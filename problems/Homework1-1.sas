libname mylib "/home/u64495074/MyLib";

data 
mylib.cars;
    set sashelp.cars;
run;


data studs1;
    infile "/home/u64495074/students.txt";
    input Name $ Age Gender $ Score;
run;


data studs2;
    input Name $ Age Gender $ Score;
    datalines;
Eric 21 M 54321
Emma 19 F 22335
Vardan 28 M 33455
Gohar 34 F 54451
Artur 16 M 23145
Elvis 88 UN 55555
Ella 21 F 33122
;

proc import datafile="/home/u64495074/MyLib/exam.xlsx"
    out=mylib.exam
    dbms=xlsx
    replace;
    getnames=yes;

run;


data ExamScore;
    set mylib.exam;
run;


