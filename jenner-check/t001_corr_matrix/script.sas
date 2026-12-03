/* 데이터셋 만들기 */
DATA PROJECT.DATA1;
	SET WORK.IMPORT;
RUN;

/* 상관계수를 활용한 다중공선성 진단 */
proc corr data=PROJECT.DATA1 nosimple;
    var drinking smoking aerobic muscle sleeping stress cancer;
run;

proc corr data=PROJECT.DATA1 nosimple plots(only)=scatter;
    var drinking smoking aerobic muscle sleeping stress cancer;
	with cancer;
run;

proc corr data=PROJECT.DATA1 nosimple plots(only)=matrix(nvar=all histogram);
    var drinking smoking aerobic muscle sleeping stress cancer;
run;




