/* 데이터셋 만들기 */
DATA PROJECT.DATA1;
	SET WORK.IMPORT;
RUN;

/* 각 변수의 평균, 표준편차 계산 */
proc means data=PROJECT.DATA1 mean std;
    var drinking smoking aerobic muscle sleeping stress cancer;
    by year;
run;


