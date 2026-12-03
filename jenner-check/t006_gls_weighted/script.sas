/* 데이터셋 만들기 */
DATA PROJECT.DATA1;
	SET WORK.IMPORT;
RUN;

/* 데이터를 시도별로 정렬 */
PROC SORT DATA=PROJECT.data1 OUT=PROJECT;
BY area;
RUN;

/* GLS 추정 */
PROC REG DATA = project;
MODEL CANCER = DRINKING SMOKING AEROBIC MUSCLE SLEEPING STRESS;
OUTPUT OUT=GLS1 P=YHAT;
RUN;

DATA GLS2;
   SET GLS1;
   W=1/YHAT**2;
RUN;

PROC REG DATA=GLS2;
   WEIGHT W;
   MODEL CANCER= DRINKING SMOKING AEROBIC MUSCLE SLEEPING STRESS/p clm cli dw vif collin r stb;
   output out = work.outlier P=predict R=residual rstudent =rstudent;
   RUN;
 
/* 정규성의 검정: 샤피로-윌크 통계량 W는 p값을 나타냄. p값이 유의수준보다 작으면 h0를 기각함. 즉, 오차항은 정규분포를 따른다. */
PROC univariate DATA=outlier NORMAL PLOT;
	VAR residual;
RUN;
 


/* muscle, sleeping 제거 후 재분석 */
PROC REG DATA=GLS2;
   WEIGHT W;
   MODEL CANCER= DRINKING SMOKING AEROBIC STRESS/p clm cli dw vif collin r stb;
   output out = work.outlier P=predict R=residual rstudent =rstudent;
   RUN; 

PROC univariate DATA=outlier NORMAL PLOT;
	VAR residual;
RUN;
