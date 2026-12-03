/* 데이터셋 만들기 */
DATA PROJECT.DATA1;
	SET WORK.IMPORT;
RUN;

/* 데이터를 시도별로 정렬 */
PROC SORT DATA=PROJECT.data1 OUT=PROJECT;
BY area;
RUN;

/* white 검정 */
proc model data=project;
	parms b0 b1 b2 b3 b4 b5 b6;
	cancer=b0+b1*drinking+b2*smoking+b3*aerobic+b4*muscle+b5*sleeping+b6*stress;
	fit cancer/white;
run;




