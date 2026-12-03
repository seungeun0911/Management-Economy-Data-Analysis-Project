/* 데이터셋 만들기 */
DATA PROJECT.DATA1;
	SET WORK.IMPORT;
RUN;

/* 데이터를 시도별로 정렬 */
PROC SORT DATA=PROJECT.data1 OUT=PROJECT;
BY area;
RUN;

/* OLS 추정 회귀분석 - 전체 */
PROC REG DATA=project;
	MODEL cancer= drinking smoking aerobic muscle sleeping stress/p clm cli dw vif collin r stb;
	plot residual. * (predicted. drinking smoking aerobic muscle sleeping stress);
	test drinking=0, smoking=0, aerobic=0, muscle=0, sleeping=0, stress=0;
	output out = work.outlier P=predict R=residual rstudent =rstudent;
RUN;
QUIT;

/* 회귀계수 B1에 대한 유의성 검정(유의수준 0.05), residual*x는 독립변수에 대한 잔차의 산점도, 
rstudent*predict 오차항의 등분산성이 성립하는지 보기 위한 산점도 (0을 중심으로 랜덤하게 나타나나, 어느 한쪽으로 쏠려서 나타나지 않는가) */
PROC PLOT DATA=outlier HPERCENT=30 VPERCENT=30;
	PLOT residual*(drinking smoking aerobic muscle sleeping stress) rstudent*predict;
RUN;

/* 정규성의 검정: 샤피로-윌크 통계량 W는 p값을 나타냄. p값이 유의수준보다 작으면 h0를 기각함. 즉, 오차항은 정규분포를 따른다. */
PROC univariate DATA=outlier NORMAL PLOT;
	VAR residual;
RUN;




/* Mallow CP를 이용한 독립변수 선택 */
PROC REG DATA=project;
	MODEL cancer= drinking smoking aerobic muscle sleeping stress/selection=cp;
RUN;
QUIT;




/* muscle, sleeping 변수 제거 후 재분석 */
PROC REG DATA=project;
	MODEL cancer= drinking smoking aerobic stress/p clm cli dw r vif stb;
	plot residual. * (predicted. drinking smoking aerobic stress);
	test drinking=0, smoking=0, aerobic=0, stress=0;
	output out = work.outlier P=predict R=residual rstudent =rstudent;
RUN;
QUIT;

/* 회귀계수 B1에 대한 유의성 검정(유의수준 0.05), residual*x는 독립변수에 대한 잔차의 산점도, 
rstudent*predict 오차항의 등분산성이 성립하는지 보기 위한 산점도 (0을 중심으로 랜덤하게 나타나나, 어느 한쪽으로 쏠려서 나타나지 않는가) */
PROC PLOT DATA=outlier HPERCENT=30 VPERCENT=30;
	PLOT residual*(drinking smoking aerobic stress) rstudent*predict;
RUN;

/* 정규성의 검정: 샤피로-윌크 통계량 W는 p값을 나타냄. p값이 유의수준보다 작으면 h0를 기각함. 즉, 오차항은 정규분포를 따른다. */
PROC univariate DATA=outlier NORMAL PLOT;
	VAR residual;
RUN;





