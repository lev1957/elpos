W3CUST ; [ 25.09.08 12:37 ] [ 24.09.08 10:15 ] [ 23.09.08 17:15 ]
 N (JB,%ARG)
 D PUT^%W3DEB("W3CUST","%ARG=[%ARG")
 S LKH=$G(%ARG("LKH"))
 S MSD=$$GET^%W1PRM("MSD")
 I $G(LKH)="" S LKH=$$GET^%W1PRM("LKH")
 S GL="^[$$^W3MAIN]TMPLK(JB)"
 I $G(LKH)="" Q
 ;
 I $L($G(LKH))<2,$G(%ARG("MSDR")) D MSDRSET^W3ORDLKH("LKHN^W3CUST") G VIEW
 ;
 I $L($G(LKH))<2,$G(MSD) D
 .K @GL
 .N N S N="" F  S N=$O(^[$$^W3MAIN]W3LINKR(MSD,N)) Q:N=""  D LKHN(N)
 ;
VIEW ;
 W "<table id=""TblLkh"" width=""100%"" >",!
 S I=0
 N N S N="" F  S N=$O(@GL@(N))  Q:N=""  D
 .Q:'$$SRCH(LKH,N,GL)
 .S I=I+1
 .W "  <tr><td>"_N_"</td><td id=""tdid"_N_""" align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" ><a href=""#"" onClick=""ClickCust('"_N_"')"" >"_$$H2U^%L1FRM(@GL@(N))_"</a></td></tr>",!
 W "</table>",!
 Q
SRCH(SRCH,LKH,GL) ;
 I '$L($G(SRCH)) Q 1
 I $G(LKH)="" Q 1
 N LKHN1 S LKHN1=$G(@GL@(LKH))
 N SRCOK S SRCOK=0
 I SRCH?1N.N,LKHN1=SRCH S SRCOK=1 G ES
 I $$^%W1DIR="LTR" S SRCH=$$FUNC^%LCASE(SRCH)
 N NM
 I $$^%W1DIR="RTL" S NM=$$INVH^%L1FRM(LKHN1)
 I $$^%W1DIR="LTR" S NM=$$FUNC^%LCASE(LKHN1)
 D PUT^%W3DEB("W3CUST-"_LKH,"NM=NM & SRCH=SRCH")
 I $E(NM,1,$L(SRCH))=SRCH S SRCOK=1 G ES
 I (" "_NM_" ")[(" "_SRCH_" ") S SRCOK=1 G ES
 N J,OK,MF S OK=1
 F J=1:1:$L(SRCH," ") D  Q:'OK
 .N FND,FND1 S FND=$F(" "_NM," "_$P(SRCH," ",J)) I FND<1 S OK=0 Q
 .S FND1=FND-$L($P(SRCH," ",J))
 .I $D(MF(FND1)) S FND=$F(" "_NM," "_$P(SRCH," ",J),MF(FND1)) I FND<1 S OK=0 Q
 .S MF(FND1)=FND
 D PUT^%W3DEB("W3CUST","MF=[MF")
 S SRCOK=OK
ES D PUT^%W3DEB("W3CUST-"_LKH,"SRCOK=SRCOK")
 Q SRCOK
 ;
LKHN(N) ;
 S LKHN=$$CODE^W3HZMST(N,$$^W3ORD)
 S LKHN=$TR(LKHN,"!-","") Q:LKHN=""
 S LKHN1=$$NAME^W3HZMST(N,$$^W3ORD) Q:LKHN1=""
 S @GL@(LKHN)=LKHN1
 Q
