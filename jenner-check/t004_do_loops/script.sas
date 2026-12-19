TITLE "반복문을 실시하는 DO문(반드시 END문과 한 세트를 이뤄야한다. 파이썬의 for문과 동일하다.)";
DATA do1;
/*DROP문을 사용하지 않는 이상, 지표변수(DO문에 선언된 변수)도 당연히 데이터베이스 셋에 나타난다.*/
DO x = 1, 3, 4, 7, 8, 9;
x2 = x*x;
OUTPUT;
END;
RUN;
PROC PRINT;
RUN;

TITLE "지표변수를 활용하여 반복문을 실시하는 DO(파이썬의 range와 동일)";
DATA do2;
/*DROP문을 사용하지 않는 이상, 지표변수도 다연히 데이터베이스 셋에 나타난다.*/
DO x = 1 TO 9;
x2 = x*x;
OUTPUT;
END;
RUN;
PROC PRINT;
RUN;

TITLE "지표변수를 활용하여(TO와 BY 둘다 활용) 반복누을 실시하는 DO";
DATA do3;
/*DROP문을 사용하지 않는 이상, 지표변수도 다연히 데이터베이스 셋에 나타난다.*/
DO x = 1 TO 15 BY 3;
x2 = x**3;
OUTPUT;
END;
RUN;
PROC PRINT;
RUN;

TITLE "DO문 중첩(이중 DO문)";
DATA do4;
/*DROP문을 사용하지 않는 이상, 지표변수도 다연히 데이터베이스 셋에 나타난다.*/
DO x = 3, 6, 9;
DO y = 2 TO 6 BY 2;
xy = x*y;
OUTPUT;
END;
END;
RUN;
PROC PRINT;
RUN;

TITLE "DO WHILE 문의 예제";
DATA do5;
x = 1;
DO WHILE(x <= 10);
x2 = x*x;
OUTPUT;
x = x+2;
END;
RUN;
PROC PRINT;
RUN;


