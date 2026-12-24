%L1DC(%L1DC,%N) ; DATA CONVERTION       [ 19.09.21 08:22 ] [ 07.06.18 14:22 ] [ 12.02.18 15:26 ] 
 ;  %N=1 --- YYMMDD   ---> DD.MM.YY
 ;  %N=2 --- DD.MM.YY, DD/MM/YY, DDMMYY ---> YYMMDD
 ;  %N=3 --- DD.MM.YY, DD/MM/YY, DDMMYY ---> $H
 ;  %N=4 --- YYMMDD ---> $H
 ;  %N=5 ----MM/DD/YY ---> YYMMDD
 ;  %N=6 ----MM/DD/YY ---> DD.MM.YY
 ;  %N="." --- DDMMYY  ---> DD.MM.YY
 ;  %N="/" --- DDMMYY  ---> DD/MM/YY
 ;  %N=7 --- DD.MM.YY, DD/MM/YY ---> DDMMYY
 ;  %N=8 --- DD.MM.YY, DD/MM/YY ---> 1,2,3,4,5,6,7
 ;  %N=9 --- $H -> y,e,...,`
 ;  %N=10 --- YYMM -> $H
 N %DS,%DN,%DD,%MM,%YY,N
 S %L1DC=$P($E(%L1DC,1,10)," ")
 I %L1DC?.P Q "?????"
 I %N=1,%L1DC?5N!(%L1DC?5N1","1N.N) S %L1DC=$ZD(%L1DC,"DD/MM/YY")
 I %N=1,$L(%L1DC,"/")>2!($L(%L1DC,".")>2) S %L1DC=$TR(%L1DC,"./",""),%L1DC=$E(%L1DC,1,2)_"."_$E(%L1DC,3,4)_"."_$$GG(%L1DC) Q %L1DC
 I %N=1,%L1DC?8N.N S %L1DC=$$^W4DTL(%L1DC)
 I %N=1 S %L1DC=$$GG(%L1DC)_"."_$E(%L1DC,3,4)_"."_$E(%L1DC,1,2) Q %L1DC
 I %N=2,%L1DC?5N!(%L1DC?5N1","1N.N) S %L1DC=$TR($ZD(%L1DC,"DD/MM/YY"),"./","") S %L1DC=$$GG(%L1DC)_$E(%L1DC,3,4)_$E(%L1DC,1,2) Q %L1DC
 I %N=2 D DOP S %L1DC=$TR(%L1DC,"/.","") S %L1DC=$$GG(%L1DC)_$E(%L1DC,3,4)_$E(%L1DC,1,2) Q %L1DC
 I %N=3 Q:$P(%L1DC,",")?5N %L1DC  D DOP D DI S:$G(%ER) %N=9 Q $G(%DN,"?????")
 I %N=4 Q:$P(%L1DC,",")?5N %L1DC  S:%L1DC?8N %L1DC=$E(%L1DC,3,8) Q:%L1DC'?6N "?????" S %L1DC=$E(%L1DC,5,6)_$E(%L1DC,3,4)_$E(%L1DC,1,2) D DOP D DI S:$G(%ER) %N=9 Q $G(%DN,"?????")
 I %N=5 S %L1DC=$$GG(%L1DC)_$TR($J($P(%L1DC,"/",1),2)," ",0)_$TR($J($P(%L1DC,"/",2),2)," ",0) Q %L1DC
 I %N=6 S %L1DC=$TR($J($P(%L1DC,"/",2),2)," ",0)_"."_$TR($J($P(%L1DC,"/",1),2)," ",0)_"."_$$GG(%L1DC) Q %L1DC
 I %N="." D DOP S %L1DC=$TR(%L1DC,"/.",""),%L1DC=$E(%L1DC,1,2)_"."_$E(%L1DC,3,4)_"."_$$GG(%L1DC) Q %L1DC
 I %N="/" D DOP S %L1DC=$TR(%L1DC,"/.",""),%L1DC=$E(%L1DC,1,2)_"/"_$E(%L1DC,3,4)_"/"_$$GG(%L1DC) Q %L1DC
 I %N=7 S %L1DC=$E(%L1DC,1,2)_$E(%L1DC,4,5)_$E(%L1DC,7,8) Q %L1DC
 I $E(%N,1,2)="1+"!($E(%N,1,2)="2+") D COMP($P(%N,"+"),$P(%N,"+",2),"+") Q %L1DC
 I $E(%N,1,2)="1-"!($E(%N,1,2)="2-") D COMP($P(%N,"-"),$P(%N,"-",2),"-") Q %L1DC
 I %N=8 N %D S %D=$$^%L1DC(%L1DC,3) Q:'%D 0 S %D=(%D-55022#7) S:'%D %D=7 Q %D
 I %N=9 S:%L1DC["."!(%L1DC["/") %L1DC=$$%L1DC(%L1DC,3) S %D=(%L1DC-55022#7) S:'%D %D=7 Q $E("`abcdey",%D)
 I %N=10 Q $$%L1DC(%L1DC_"01",4)
 Q 0
DOP N %DD,%MM,%YY
DOP1 I %L1DC'["."&(%L1DC'["/") S %L1DC=$TR($J(%L1DC,6)," ",0),%DD=$E(%L1DC,1,2),%MM=$E(%L1DC,3,4),%YY=$$GG(%L1DC)
  I %L1DC["." S %DD=$P(%L1DC,"."),%MM=$P(%L1DC,".",2),%YY=$P(%L1DC,".",3)
  I %L1DC["/" S %DD=$P(%L1DC,"/"),%MM=$P(%L1DC,"/",2),%YY=$P(%L1DC,"/",3)
  S %DD=$TR($J(%DD,2)," ",0),%MM=$TR($J(%MM,2)," ",0),%YY=$TR($J(%YY,2)," ",0)
  I $L(%YY)=4 S %YY=$E(%YY,3,4)
EDOP S %L1DC=%DD_%MM_%YY
  S %DS=%MM_"/"_%DD_"/"_$S($L(%YY)=4:%YY,%YY<50:"20"_%YY,1:"19"_%YY)
  Q
 ;
COMP(%N,%N1,%SGN) ;
 N %OLDDC S %OLDDC=%L1DC
 I %N1="M" D DOP1 D  G ECOMP
 .I %SGN="+" D
 ..I %MM=12 S %L1DC=%DD_"/"_"01"_"/"_$$YR(%YY+1) Q
 ..S %L1DC=%DD_"/"_$TR($J(%MM+1,2)," ",0)_"/"_$$YR(%YY)
 .I %SGN="-" D
 ..I +%MM=1 S %YY=$S('%YY:99,1:%YY-1) S %L1DC=%DD_"/"_"12"_"/"_$$YR(%YY) Q
 ..S %L1DC=%DD_"/"_$TR($J(%MM-1,2)," ",0)_"/"_$$YR(%YY)
 I %SGN="-" S %N1=-%N1
 S %L1DC=$$%L1DC(%L1DC,$S($E(%L1DC,1,2)>31!(%OLDDC?6N&(%N=2)&($$GG(%L1DC)<32)):4,1:3))
 I %L1DC S %L1DC=$ZD(%L1DC+%N1,"DD/MM/YY"),%L1DC=$P(%L1DC,"/",1,2)_"/"_$$YR($P(%L1DC,"/",3))
ECOMP I %N=2 S %L1DC=$E(%L1DC,7,8)_$E(%L1DC,4,5)_$E(%L1DC,1,2)
 Q
YR(%Y) Q $TR($J(%Y#100,2)," ",0)
GG(%DC) ;
 I $P(%DC,"/",3)?4N Q $E($P(%DC,"/",3),3,4)
 I $P(%DC,"/",3)?2N Q $P(%DC,"/",3)
 I $P(%DC,".",3)?4N Q $E($P(%DC,".",3),3,4)
 I $P(%DC,".",3)?2N Q $P(%DC,".",3)
 I %DC?5N!(%DC?5N1","1N.N) Q $$GG($ZD(%DC,"DD/MM/YY"))
 I %DC?8N Q $E(%DC,7,8)
 Q $E(%DC,5,6)
YYMM(D) Q $E($$^%L1DC(D,2),1,4)
MM(D) Q $E($$YYMM(D),3,4)
FM(D) ;
 Q $$%L1DC($$YYMM(D)_"01",4)
LM(D) ;
 N DD S DD=31
LM1 ;
 I $$%L1DC($$YYMM(D)_DD,4) Q $$%L1DC($$YYMM(D)_DD,4)
 I DD<28 Q ""
 S DD=DD-1 G LM1
 ;
LMM(D) ;
 N DD S DD=31
LMM1 ;
 I $$%L1DC($$YYMM(D)_DD,4) Q DD
 S DD=DD-1 G LMM1
 ;
DI ;
 N yy,mm,dd
 s mm=$p(%DS,"/")
 s dd=$P(%DS,"/",2)
 s yy=$P(%DS,"/",3)
 i $l(yy)<3 s yy=yy+$S(yy<50:2000,1:1900)
 i dd>$s(+mm'=2:$e(303232332323,mm)+28,yy#4:28,yy#100:29,yy#400:28,1:29) q
 n cc,dat
 s dat=yy-1841,mm=mm-1,cc=1
 i dat<0 s dd=dd-1,cc=-1
 s dat=dat\4*1461+(dat#4-$s(dat'<0:0,1:4)*365)+(mm*30)+$e(10112234455,mm)+dd-(yy-1800\100-(yy-1600\400))
 i yy#4,mm>1 s dat=dat-cc
 i yy#100=0,mm<2,yy#400 s dat=dat+cc
 s %DN=dat
 q
 ;
NEXTM(%L1DC,STEP) ;
 N DAT,DD,MM,YY,DD1,MM1,YY1,I
 S:'$G(STEP) STEP=1
 S I=STEP+1
 S DAT=%L1DC I +DAT?5N S DAT=$$%L1DC(DAT,1)
 S DD=$E(DAT,1,2)
 S MM=$E(DAT,4,5)
 S YY=$E(DAT,7,8)
 S MM1=$S(MM+I-1<13:$TR($J(MM+I-1,2)," ",0),1:$TR($J(MM+I-1.1#12+.1,2)," ",0))
 S YY1=$S(MM+I-1<13:YY,1:YY+((MM+I-1.1)\12))
 S DD1=DD
 I DD=29,+MM1=2 S DD1=28
 N DTPR S DTPR=DD1_"."_MM1_"."_YY1
 Q DTPR
 ;
DECD(NUM) ;
 S NUM=NUM-1344444976117
 N H1 S H1=NUM\(3600*24)
 N H2 S H2=NUM-(H1*3600*24)
 Q H1_","_H2
 ;
EPOH2D(%L1DC) ;
 N (%L1DC)
 S EPTM=%L1DC
 S YYSC=31556926
 S MMSC=2629743
 S DDSC=86400
 S HRSC=3600
 S MNSC=60
 S EPYY=1970
 S MILSEC=1000
 S GMTOFFST=7200   ; JERUSALEM GMT+2HR
 S EPTM=EPTM/1000+GMTOFFST
 S CURYY=EPTM/YYSC\1+EPYY
 S CURMM=EPTM#YYSC\MMSC+1
 S CURDD=EPTM#MMSC\DDSC+1
 S CURHR=EPTM#DDSC\HRSC+1
 S CURMN=EPTM#HRSC\MNSC
 F I="CURDD","CURMM","CURHR","CURMN" S @I=$TR($J(@I,2)," ",0)
 Q CURDD_"/"_CURMM_"/"_CURYY_" "_CURHR_":"_CURMN
 ;
EPOH2T(%L1DC) ;
 N (%L1DC)
 S EP=%L1DC\1000
 S CMD="date -d @"_EP_" +'%d/%m/%Y %R'"
 S EPCNV="epoh2dt"
 S DAT=""
 O EPCNV:(command=CMD:readonly)::"PIPE"
 U EPCNV R DAT
 C EPCNV
 Q DAT
 
 
 
 
 
 
 
