W3SET ; [ 05.08.23 12:30 ] [ 04.09.18 08:15 ] [ 21.06.18 15:14 ] 
 N (JB,%ARG)
 I '$D(JB) W " JB number is not defined ! " Q
 S SRCH="" I $D(%ARG("SRCH")) S SRCH=$$CNWEB^%L1FRM(%ARG("SRCH"))
 S SRCH=$$SPA^%L1FRM(SRCH)
 ;;W "%ARG(SRCH)="_$G(%ARG("SRCH"))_"  SRCH="_SRCH
 D PUT^%W3DEB("W3SET","%ARG=[%ARG & SRCH=SRCH")
 D ^W3CRSET
 W "<div align=""center"" >",!
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$^%W1DICT("SETSTABLE")_"</span>",!
 W "<table id=""TblSet"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""15%"">"_$$^%W1DICT("SETCODE")_"</th>"
 W "<th width=""55%"">"_$$^%W1DICT("SETNAME")_"</th>"
 W "<th width=""20%"">"_$$^%W1DICT("SHOWSET")_"</th>"
 W "<th width=""10%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 N N,I
 S N="",I=0 F  S N=$O(@$$^W4GL("P1SETA")@(N)) Q:N=""  D
 .I $G(%ARG("PARENT")),$D(^[$$^W3MAIN]TMPEZ($$^%W1JB,%ARG("PARENT"),"A"_N)) Q
 .I SRCH?1N.N,N'=SRCH Q
 .I SRCH'?1N.N,$L($G(SRCH)),'$$SRCH(SRCH,N) Q
 .W "<tr id=""trset"_N_""" >" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$NMSET(N))_"&nbsp;</td>"
 .
 .W "<td align=""center""><input type=""button"" value="""_$S($$CUR(N):$$^%W1DICT("CLOSESET"),1:$$^%W1DICT("SHOWSET"))_""" onClick=""ShowSet('"_N_"',"_(1-$$CUR(N))_")""/></td>"
 .
 .N ID,PROC S ID="chset"_N
 .S PROC="OnClickTbl('"_N_"','TblSet','trset','chset')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .W "</tr>",!
 .
 .I $$CUR(N) D DET(N)
 W "</table>",!
 W "</div>",!
 Q
 ;
NMSET(NN) ;
 I $E(NN)="A" S NN=$E(NN,2,10)
 Q $P($G(@$$^W4GL("P1SETA")@(NN)),"\")
QNMAX(NN) ;
 I $E(NN)="A" S NN=$E(NN,2,10)
 I NN="" Q ""
 Q $P($G(@$$^W4GL("P1SETA")@(NN)),"\",2)
 ;
QNMAXN(NN) ;
 N A S A=$$QNMAX(NN)
 Q $$QNMAXNA(A)
 ;
QNMAXNA(A) ;
 Q $TR(A,"!=^<> ","")
 ;
EQ(NN) N QNMAX S QNMAX=$$QNMAX(NN)
 Q $$EQA(QNMAX)
 ;
EQA(QNMAX)
 Q $S(QNMAX["!"!(QNMAX["="):1,QNMAX["^"!(QNMAX[">"):2,1:"")
 ;
SRCH(SRCH,SET) ;
 I '$L($G(SRCH)) Q 1
 N SRCOK S SRCOK=0
 I SRCH?1N.N,SET=SRCH S SRCOK=1 G ES
 I $$^%W1DIR="LTR" S SRCH=$$FUNC^%LCASE(SRCH)
 N NM
 I $$^%W1DIR="RTL" S NM=$$INVH^%L1FRM($$NMSET(SET))
 I $$^%W1DIR="LTR" S NM=$$FUNC^%LCASE($$NMSET(SET))
 D PUT^%W3DEB("W3SET-SRCH","NM=NM & SRCH=SRCH")
 I $E(NM,1,$L(SRCH))=SRCH S SRCOK=1 G ES
 I (" "_NM_" ")[(" "_SRCH_" ") S SRCOK=1 G ES
 N J,OK,MF S OK=1
 F J=1:1:$L(SRCH," ") D  Q:'OK
 .N FND,FND1 S FND=$F(" "_NM," "_$P(SRCH," ",J)) I FND<1 S OK=0 Q
 .S FND1=FND-$L($P(SRCH," ",J))
 .I $D(MF(FND1)) S FND=$F(" "_NM," "_$P(SRCH," ",J),MF(FND1)) I FND<1 S OK=0 Q
 .S MF(FND1)=FND
 I SRCH=SET S OK=1
 S SRCOK=OK
ES Q SRCOK
 ;
GETCODES(SET) ;
 N N,CD S CD=""
 S N="" F  S N=$O(@$$^W4GL("P1SETA")@(SET,N)) Q:N=""  D
 .S CD=CD_N_";"
 S CD=$P(CD,";",1,$L(CD,";")-1)
 S:CD="" CD=" "
 Q CD
 ;
GETST(CD) ;
 N ST I $G(CD)="" Q " "
 S ST=CD_";"_$$H2U^%L1FRM($$SHEM^W4P(CD))_";"_$G(@$$^W4GL("QNSET")@(CD))_";"_$G(@$$^W4GL("MHSET")@(CD))
 S:ST="" ST=" "
 Q ST
DET(SET) ;
 D DET^W3TREIDK(SET)
 Q
 N N
 W "<tr><td>&nbsp;</td>",!
      W "<td><table border=""1"" style=""color:green"">",!
      S CD="" F  S CD=$O(@$$^W4GL("P1SETA")@(SET,CD)) Q:CD=""  D
        .W "<tr>",!
        .W "<td>"_CD_"</td><td>"_$$H2U^%L1FRM($$SHEM^W4P(CD))_"</td>",!
        .W "<td dir=""LTR"">"_$$QNSET(CD)_"</td>"
        .W "<td dir=""LTR"">"_$$MHSET(CD)_"</td>"
        .W "</tr>",!
      W "</table></td>",!
 W "</tr>",!
 Q
CUR(SET) ;
 I '$G(%ARG("CUR")) Q 0
 I $G(%ARG("CUR"))=SET Q 1
 Q 0
QNSET(CD) ;
 S QN=$G(@$$^W4GL("QNSET")@(CD))
 I QN="" Q "&nbsp;"
 Q QN
MHSET(CD) ;
 S MH=$G(@$$^W4GL("MHSET")@(CD))
 I MH="" Q "&nbsp;"
 Q $J(MH,2,2)
 
 
 
 
 
 
 
