/* sql.kbl1 */
LIBNAME sql '.';

DATA sql.kbl1;
    LENGTH team $ 8 name $ 12;
	INPUT team $ name $ posi $ backn score freeth freetry reb assist foul time@@;
	CARDS;
대우 김훈       F  7 24 1  2  1 4 3 38
대우 우지원     F 10 22 7  8  8 2 2 36
기아 강동희     G  5 14 5  6  2 7 0 32
기아 리드       C 22 27 5  9 19 1 4 35
삼성 문경은     F 14 37 9 11  2 3 2 40
삼성 스트릭랜  C 55 45 5  9 14 1 4 40
나래 정인교     G  5 28 8 10  2 2 2 36
나래 주희정     G 15 11 1  1  2 2 5 38
나산 조던       G  9 23 7  9  2 4 0 34
나산 이민형     F 14 14 2  3  3 3 0 36
동양 그레이     G  9 33 1  3 14 1 2 40
동양 전희철     F 13 16 3  6  8 1 2 32
;
RUN;

/* sql.kbl2 */
DATA sql.kbl2;
    LENGTH  name $ 12;
	INPUT name $ backn suc2p try2p suc3p try3p @@;
	CARDS;
김훈        7 10 11 1  4
우지원     10  6 10 1  4
강동희      5  3  6 1  3
리드       22 11 15 0  1
문경은     14  5 11 6 11
스트릭랜   55 20 31 0  0
정인교      5  4  7 4 12
주희정     15  5 6 0 0
조던        9  5  8 2  8
이민형     14  3  6 2  5
그레이      9  14 18 1 3
전희철     13  2  7 3  6
;
RUN;

/* sql.kbl3 */
DATA sql.kbl3;
    LENGTH team $ 8 name $ 12;
	INPUT team $ name $ posi $ backnum score freeth freetry reb assist foul time;
	CARDS;
대우 데이비스   F 44 21 1  2  7 2 1 35
대우 우지원     F 10 22 3  4  3 2 4 37
기아 허재       G  9 24 4  4  7 2 3 38
기아 김영만     F 11 18 4  4  3 3 2 36
삼성 문경은    F 14 16 9 11  5 4 2 40
삼성 스트릭랜   C 55 27 5  5 12 0 1 34
나래 장윤섭     F 13 18 3  3  6 1 3 27
나래 윌리포드   C 22 22 1  4 16 1 3 38
나산 조던       G  9 28 5 13  3 3 0 40
나산 이민형     F 14 21 1  1  5 0 3 38
동양 그레이     G  9 21 2  4  3 2 4 38
동양 김병철     G 10 23 5  6  8 6 3 40
;
RUN;

/* ex 5.20 */
DATA so2;
	INPUT city $ so2;
	CARDS;
서울    0.013
부산    0.022
;
RUN;

DATA co;
	INPUT city $ co;
	CARDS;
부산    1.2
대구    1.0
인천    1.3
;
RUN;

PROC SQL;
	SELECT * FROM so2, co;
RUN;

/* p. 150 */
PROC SQL;
	SELECT * FROM so2, co 
	WHERE so2.city=co.city;
RUN;

/* ex 5.21 */
PROC SQL;
	SELECT k1.name, k1.posi, k1.reb as reb1, k3.reb as reb2 FROM sql.kbl1 AS k1 
	LEFT JOIN sql.kbl3 as k3 ON k1.name=k3.name;
RUN;	
	

PROC SQL;
	SELECT k1.name, k1.posi, k1.reb as reb1, k3.reb as reb2 FROM sql.kbl1 AS k1 
	LEFT JOIN sql.kbl3 as k3 ON k1.name=k3.name AND k3.posi='G';
RUN;	

/* ex 5.22 */
PROC SQL;
	SELECT k1.name, k1.posi, k1.reb as reb1, k3.reb as reb2 FROM sql.kbl1 AS k1 
	RIGHT JOIN sql.kbl3 as k3 ON k1.name=k3.name;
RUN;

/* ex 5.23 */
PROC SQL;
	SELECT k1.name, k1.posi, k1.reb AS reb1, k3.reb AS reb2 FROM sql.kbl1 AS k1 
	FULL JOIN sql.kbl3 AS k3 ON k1.name=k3.name;
RUN;

/* ex 5.24 */
PROC SQL;
	SELECT k1.posi, k1.name, COALESCE(k3.score, k1.score) LABEL='최근 득점' 
	FROM sql.kbl1 AS k1 
	LEFT JOIN sql.kbl3 AS k3 ON k1.name=k3.name;
QUIT;