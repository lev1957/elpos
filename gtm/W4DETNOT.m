W4DETNOT(HZM) ; [ 17.11.26 11:08 ] [ 15.02.25 13:09 ] [ 02.08.20 11:23 ] 
 N (JB,%ARG,HZM)
 I $L(HZM)<1 Q
 W $$OPNDIV,!
  W $$KOT(HZM),"<br><br>",!
  ;
  S DETNOT=$$FIRSTNOT(HZM)
  W "<table>",!
  W "<tr>"
    W "<td>"
     W "<textarea id=""editor"" "
     W ">"
      I DETNOT="" W $$KOT(HZM),"<br><br>"
      W "<div dir="""_$$^%W1DIR_""">"
       W $$DETNOT(HZM)
      W "</div>",!
     W "</textarea>",!
    W "</td>",!
  W "</tr>",!
   ;
  W "</table>",!
  ;
  W "<br><br>",!
  ; 
  D DIVBUT(HZM)
  ;
  W "</div>",!
END Q
  ;
  ;
  ;
VW(TX,PR) ;
 N ST
 S ST="<span style=""font-weight:bold"">"
 D
 .I $G(PR)="H" S TX=$$H2U^%L1FRM(TX) Q
 .I $G(PR)="N" S TX=$J(TX,2,2) Q
 S ST=ST_TX_"</span>"
 Q ST 
 ;
 ;
SPACE(ZN)
 I '$G(ZN) S ZN=5
 Q $$NBSP^%L1FRM(ZN)
 ;
SAVE(PRM) ; 
 N (JB,%ARG,PRM) 
 S ORD=$$SPA^%L1FRM($P(PRM,"~"))
 I $L(ORD)<1 Q 0
 S DETNOTES=$P(PRM,"~",2)
 S IND=$O(@$$GL(ORD)@(99999),-1)+1
 S ST=DETNOTES
 S @$$GL(ORD)@(IND)=ST
 Q 1
 ;
 ;
DETNOT(HZM) ;
 N N,A,B,C,I,J,K,TAG,LTX,LN,MC
 S A="",B="",C="",I=0,J=0,K=0,TAG=0
 ;
 S N="" F  S N=$O(@$$GL(HZM)@(N)) Q:N=""  I N D
 .S LN=$G(^(N))
 .I $L(A)>4000 Q
 .S A=A_LN
DETNOT1 S J=J+1 I J>$L(A) G DETNOT2
 I $E(A,J)="<" S TAG=TAG+1 D CONVC S B=B_$E(A,J) G DETNOT1
 I $E(A,J)=">" S TAG=TAG-1 S B=B_$E(A,J) G DETNOT1
 I TAG S B=B_$E(A,J) G DETNOT1
 S C=C_$E(A,J) G DETNOT1
 ;
DETNOT2 D CONVC
 I $$CORR(HZM)!$$CORHB(HZM)!$$CORHM(HZM)!$$CORWR(HZM) D
 .N KAV S KAV=$TR($J("",30)," ","-")
 .S B=B_"<br><br> "_KAV_$$NBSP^%L1FRM(5)_$ZD($H,"DD.MM.YY 24:60")_$$NBSP^%L1FRM(5)_KAV_" <br><br>"
 Q B
 ;
 ;
CONVC ;
 S LTX=0
 I '$L(C) Q
 D
 .D TSS^%L1TS
 .S TS=$C(95,127)_TSS_TS1
 S C=$TR(C,TS,"")
 I $L(C) S LTX=1
 S C=$$RPL^%L1FRM(C,"&nbsp;",$C(9))
 S C=$$H2U^%L1FRM($$INVH^%L1FRM(C))
 S C=$$RPL^%L1FRM(C,$C(9),"&nbsp;")
 S B=B_C 
 S I=I+1 S MC(I)=C
 S C=""
 Q
 ;
 ;
KOT(HZM) ; 
 N NMB,ST
 S ST=""
 I $$CORHM(HZM) S HZM=$E(HZM,2,20)
 ;
 I '$$CORR(HZM),'$$CORHB(HZM),'$$CORWR(HZM) D
 .S NMB=$$NMB^W4HZMST(HZM)
 .;
 .N SP S SP=10
 .S ST=$$OPNDIV
 .S ST=ST_$$^%W1DICT("ORDER")_" "_$$VW(HZM)
 .S ST=ST_$$SPACE(SP)
 .N DAT S DAT=$$TRH^W4HZMST(HZM)
 .S DAT=DAT_" "_$$H2U^%L1FRM($$^%L1DC(DAT,9))_"`"
 .S ST=ST_$$^%W1DICT("TODATE")_" "_$$VW(DAT)
 .S ST=ST_$$SPACE(SP)
 .S ST=ST_$$VW($$SHAA^W4HZMST(HZM))_$$SPACE(SP)
 .;
 .S ST=ST_$$^%W1DICT("CUSTOMER")_" "_$$VW(NMB)
 .S ST=ST_$$SPACE(2)_$$VW($$LKH^W4L(NMB),"H")
 .S ST=ST_$$SPACE(SP)
 .;
 .S ST=ST_$$^%W1DICT("MAZMIN")_" "_$$VW($$MAZMIN^W4HZMST(HZM),"H")
 .S ST=ST_$$SPACE(SP)
 .S ST=ST_$$^%W1DICT("PELE")_" "_$$VW($$PELE^W4HZMST(HZM))
 .S ST=ST_"</div>"
 ;
 I $$CORR(HZM) D
 .N LK S LK=$$LKH(HZM)
 .S ST=$$^%W1DICT("CUSTOMER")_" "_LK
 .S ST=ST_$$SPACE(2)_$$VW($$LKH^W4L(LK),"H")
 ;
 I $$CORWR(HZM) D
 .N OV S OV=$$LKH(HZM)
 .S ST=OV
 .S ST=ST_$$SPACE(2)_$$VW($$^W4NAME(OV),"H")
 ;
 I $$CORHB(HZM) D
 .N LK S LK=$$LKHB(HZM)
 .S ST=$$^%W1DICT("CUSTOMER")_" "_LK
 .S ST=ST_$$SPACE(2)_$$VW($$LKH^W4L(LK),"H")
 .S ST=ST_$$SPACE(5)_$$^%W1DICT("INVOICE")_" "_$$HB(HZM)
 Q ST
 ;
 ;
DIVBUT(ORD) ;
 D ^W4BTN("SUBMIT","Submit('"_ORD_"')","green")
 W $$NBSP^%L1FRM(10)
 D ^W4BTN("DELDOC","Delete('"_ORD_"')","brown")
 W $$NBSP^%L1FRM(10)
 D ^W4BTN("BACK","Back()","red")
 Q
 ;
SHOW(ORD) ; 
 W "<div "
 W " dir="""_$$^%W1DIR_""" style="""_$$FONTFM^W4CSS1_""" >"
  D SHOWBUT(ORD)
  W $$DETNOT(ORD)
  W "<br>",!
  ;
  D SHOWBUT(ORD)
 W "</div>",! 
 Q 
 ;
OPNDIV(ID) ; 
 N ST
 S ST="<div "
 I $G(ID)'="" S ST=ST_" id="""_ID_""" "
 S ST=ST_" dir="""_$$^%W1DIR_""" align=""center"" style="""_$$FONTFM^W4CSS1_""" >"
 Q ST
 ;
SHOWBUT(ORD) ; 
  W $$OPNDIV("divbut")
   D ^W4BTN("PRINT","Print()","blue")
   W $$NBSP^%L1FRM(10)
   D ^W4BTN("CLOSE","Close()","brown")
  W "</div>",!
 Q
 ;
CORR(STAM) ; 
 Q $E(HZM)="L"
 ;
FIRSTNOT(HZM) ; 
 Q $G(@$$GL(HZM)@(1))
 ;
GL(HZM) ; 
 I $$CORR(HZM) Q $$^W4GL("LKH")_"("""_$$LKH(HZM)_""",""WR"")"
 I $$CORHB(HZM) Q $$^W4GL("W4CORHB")_"("""_$$LKHB(HZM)_""","""_$$HB(HZM)_""")"
 I $$CORHM(HZM) Q $$^W4GL("W4CORHM")_"("""_+$E(HZM,2,20)_""")"
 I $$CORWR(HZM) Q $$^W4GL("W4CORWR")_"("""_$$LKH(HZM)_""")"
 Q $$^W4ORD_"("""_HZM_""",""DETNOTES"")"
 ;
LKH(HZM) ; 
 Q $E(HZM,2,20) 
 ;
LKHB(NOM) ; 
 N KLIN S KLIN=$$^W4GL("KLIN")
 I '$$CORHB(NOM) Q NOM
 N LK0,LK,N
 S N=$E(NOM,2,10)
 I $E(N)="[" S N=$TR(N,"[] ","") ; -- H-I
 S LK0=$G(@KLIN@("H",+N)) Q:LK0="IN"
 S LK=$$LK^W4LHB(LK0)
 Q LK 
 ;
HB(NOM) ; 
 I '$$CORHB(NOM) Q NOM
 Q $E(NOM,2,10)
 ;
CORHB(NOM) ;
 Q $E(NOM)="H" 
 ;
CORHM(NOM) ;
 Q $E(NOM)="M" 
 ;
CORWR(NOM) ;
 Q $E(NOM)="W" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

