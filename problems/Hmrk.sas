libname MyLib "/home/u64495074/MyLib";

data task1;
    input ORRES $10.;
    datalines;
>=3
>10
<=2.5
>10.5
<125.25
>=0.8
<11
>9
<10
>=5.55
>10
;

data task1Res;
    set task1;

    sign = compress(ORRES, '0123456789.');
    number = compress(ORRES, '<>=');
    num = input(number, best12.);
    newNum = num * 2;

    StandartResult = cats(sign, newNum);
run;

proc print data=task1Res;
run;


data task2;
    set MyLib.ex2;

    day_new = compress(day, 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ');
    year_new = tranwrd(year, 'o', '0');
    year_new = tranwrd(year_new, 'O', '0');
    month_new = upcase(month);

    Date = cats(day_new, month_new, year_new);
run;
proc print data = task2;
run;


data task3;
    set mylib.ex3;

    length USUBJID $20 SPEC $10 TEST_NEW $20 ORRESU_NEW $10;

    USUBJID = cats(study, '-', subj);
    TEST_NEW = propcase(lowcase(TEST));
    ORRES_NEW = round(ORRES, 0.1);

    if ORRESU = '10.12/L~' then ORRESU_NEW = '10^12/L';
    else if ORRESU = '10.9/L?' then ORRESU_NEW = '10^9/L';
    else ORRESU_NEW = ORRESU;

    if SPECS = 2 then SPEC = 'BLOOD';
    else if SPECS = 1 then SPEC = 'PLASMA';
run;



data task3_1;
    input a;
    datalines;
2
4
6
8
;

data task3_1res;
    set task4;
    b + a;
run;

proc print data=task3_1res;
run;


data task4;
    text = "i am a SAS programmer.";
    new_text = cats(upcase(substr(text,1,1)), substr(text,2));
run;


