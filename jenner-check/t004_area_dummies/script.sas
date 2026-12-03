/* 데이터셋 만들기 */
DATA PROJECT.DATA1;
	SET WORK.IMPORT;
RUN;

/* 시도별 더미변수 */
DATA dummy;
	set project.data1;
	if area in ('경기도', '서울특별시', '인천광역시') then do; D1=1; D2=0; D3=0; D4=0; D5=0; end;
	  else if area='강원도' then do; D1=0; D2=1; D3=0; D4=0; D5=0; end;
		 else if area in ('대구광역시', '부산광역시', '울산광역시', '경상남도', '경상북도') then do; D1=0; D2=0; D3=1; D4=0; D5=0; end;
		    else if area in ('전라남도', '전라북도', '광주광역시', '제주특별자치도') then do; D1=0; D2=0; D3=0; D4=1; D5=0; end;
			   else if area in ('세종특별자치시', '대전광역시', '충청남도', '충청북도') then do; D1=0; D2=0; D3=0; D4=0; D5=1; end;	
run;

proc reg data=dummy;
	model cancer= drinking smoking aerobic muscle sleeping stress D1 D2 D3 D4/p clm cli dw vif collin r stb; 
	plot residual. * (predicted. drinking smoking aerobic muscle sleeping stress);
	test drinking=0, smoking=0, aerobic=0, muscle=0, sleeping=0, stress=0;
	output out = work.outlier R=residual rstudent =rstudent;
run;

/* 정규성의 검정: 샤피로-윌크 통계량 W는 p값을 나타냄. p값이 유의수준보다 작으면 h0를 기각함. 즉, 오차항은 정규분포를 따른다. */
PROC univariate DATA=outlier NORMAL PLOT;
	VAR residual;
RUN;





