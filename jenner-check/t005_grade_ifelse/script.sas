TITLE "기초통계학 과목 점수표";
DATA STATISTIC_SCORE;
INPUT id mid final assignment;
CARDS
;
11 35 59 14
12 65 78 20
13 71 88 20
14 56 40 16
15 75 80 20
16 49 45 16
17 60 40 14
18 80 90 20
19 75 95 20
20 90 95 20
;
RUN;
PROC PRINT;
RUN;

TITLE "기초통계학 학점";
DATA STATISTIC_GRADE;
SET STATISTIC_SCORE;
IF mid + final + assignment >= 190 THEN grade = "A";
ELSE IF mid + final + assignment >= 170 THEN grade = "B";
ELSE grade = "C";
OUTPUT;
KEEP grade;
RUN;
PROC PRINT;
RUN;


