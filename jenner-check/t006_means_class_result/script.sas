DATA Work.RESULT;
	/*	변수를 선언할 때 변수명 뒤에 붙는 '$'는 해당 변수의 type이 문자열이라는 것을 나타내는 것이다.*/
	INPUT CLASS$ NAME$ SCORE;
	CARDS;
	A반 홍길동 100
	A반 김도치 99
	B반 고영순 70
	B반 신길자 80
	;
	RUN;

PROC PRINT DATA=WORK.RESULT;
RUN;

PROC MEANS DATA=WORK.RESULT;
	VAR SCORE;
	CLASS CLASS;
RUN;


