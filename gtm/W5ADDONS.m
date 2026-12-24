W5ADDONS ; [ 08.11.09 17:24 ] [ 07.11.09 10:46 ] [ 06.11.09 19:13 ] [
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 I '$G(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 I '$G(%ARG("ITEM")) W " Item code is not defined ! " Q
 ;
 S PRT=$G(%ARG("ITEM"))
 Q:PRT=""
 S MSD=%ARG("MSD")
 ;
 D CRTMP^W3HZTSF(PRT,$$^W3TMPTF)
 D TMPTF3
 D VIEW
 Q
 ;
VIEW ;
 S CDF=$$FIRST Q:CDF=""
 ;
 W "<div align=""center"" >",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"">",!
 ;
 I $G(%ARG("SET"))="",$G(%ARG("CDCMNT"))="" D  G ET
 .I $$CDA(CDF) D SETS Q
 .I '$$CDA(CDF) D ADDONS
 ;
 I $G(%ARG("SET"))'="" D ADDSET(%ARG("SET")) G ET
 ;
 I $G(%ARG("CDCMNT"))'="" D CMNT(%ARG("CDCMNT")) G ET
 ;
ET W "</table>",!
 W "</div>",!
 Q
TMPTF3 S TMPTF3="^[$$^W3MAIN]TMPTF($$^%W1JB,3)"
 Q
 ;
SETS ;
 N N
 S N="" F  S N=$O(@TMPTF3@(N)) Q:N=""  D SHOWADD(N,1)
 Q
 ;
ADDONS ;
 N N
 S N="" F  S N=$O(@TMPTF3@(N)) Q:N=""  D SHOWADD(N,0)
 Q
 ;
ADDSET(CDA) ;
 N N,N1
 S N="" F  S N=$O(@TMPTF3@(N)) Q:N=""  Q:$$CD(^(N))=CDA
 Q:N=""
 S N1=N F  S N1=$O(@TMPTF3@(N1)) Q:N1=""  Q:$$CDA(^(N1))  D SHOWADD(N1,0)
 Q
 ;
CMNT(CDCMNT) ;
 N N,N1
 S N="" F  S N=$O(@TMPTF3@(N)) Q:N=""  Q:$$CD(^(N))=CDCMNT
 Q:N=""
 S N1=N F  S N1=$O(@TMPTF3@(N1)) Q:N1=""  Q:'$$CDC(^(N1))  D SHOWADD(N1,"C")
 Q
 ;
SHOWADD(N,PRA)
 D TMPTF3
 N A,FLCMN,CD,NM,PRC,MAX,NEXT
 S FLCMN=0,NEXT=""
 S A=$G(@TMPTF3@(N))
 I 'PRA Q:$E(A)="A"
 I PRA="0" S NEXT=$O(^(N)) I NEXT'="",$$CDC($G(@TMPTF3@(NEXT))) S FLCMN="C"
 I PRA Q:'$$CDA(A)
 ;
 S CD=$$CD(A)
 I PRA'="C" Q:$$CDC(A)
 I PRA="C" Q:'$$CDC(A)
 ;
 S NM=$$NM(A)
 S PRC=$$PRC(A)
 S MAX=$$MAX(A)
 ;
 W "<tr>"
  W "<td dir=""LTR"">"
   W CD
  W "</td>"
  W "<td>"
   W $$H2U^%L1FRM(NM)
  W "</td>"
  W "<td dir=""LTR"">"
   W $J(PRC,2,2)
  W "</td>"
  W "<td dir=""LTR"">"
   I 'PRA W FLCMN
   I PRA W MAX
  W "</td>"
 W "</tr>",!
 Q
 ;
CD(A) ;
 Q $P(A,"~")
CDA(A) ;
 I $$CD(A)?1"A"1N.N Q 1
 Q 0
CDC(A) ;
 I $$CD(A)["-C" Q 1
 Q 0
NM(A) ;
 Q $P(A,"~",2)
PRC(A) ;
 Q $P(A,"~",3)
MAX(A) ;
 Q $P(A,"~",4)
 ;
FIRST(STAM) ;
 N N S N="" F  S N=$O(@TMPTF3@(N)) Q:N=""  Q:'$$CDC(N)
 I N="" Q N
 Q $$CD($G(@TMPTF3@(N)))
