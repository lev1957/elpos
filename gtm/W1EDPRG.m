W1EDPRG(PRG) ; [ 16.02.25 04:28 ] [ 15.02.25 15:31 ] [ 14.02.25 13:03 ] 
 N (JB,%ARG,PRG)
 I $L(PRG)<1 Q
 S GL=$$GL
 K @GL
 ;
 W $$OPNDIV,!
  S FL=$$FL(PRG)
  ;
  I '$$EXIST^%L1ZOS(FL) G BG
  O FL:(REWIND:READONLY)
  S I=0
  F  U FL R A Q:$ZEOF  D
  .S I=I+1,@GL@(I)=A
  C FL
  ;
  K ^S222($J)
  M ^S222($J)=@GL
  ;
BG ;
  W "Programm Name : "
  W "<input type=""text"" id=""prog"" size=""10"" "
  W "value="""_$G(%ARG("PRG"))_""" onFocus=""this.select()"" >"
  W $$NBSP^%L1FRM(2)
  W "<button style=""font-size:"_$$^W3FSZ(11)_""" onClick=""Edit()"">"
   W "&nbsp; Edit &nbsp;"
  W "</button>",! 
  W "<p></p>",!
  W "<table>",! 
  W "<tr>"
    W "<td>"
     W "<div dir=""LTR"">"
     W "<textarea id=""editor"" cols=200 rows=40"
      W " style=""font-size:"_$$^W3FSZ(11)_""" " 
     W ">"
      D EDPRG
     W "</textarea>",!
     W "</div>",!
    W "</td>",!
  W "</tr>",!
   ;
  W "</table>",!
  ;
  W "<br>",!
  W "<div id=""msg""></div>",! 
  W "<br>",! 
  ; 
  D DIVBUT(PRG)
  ;
  W "</div>",!
END Q
  ;
  ;
EDPRG ;
 N N,A,B,C,I,J,K,TAG,LTX,LN,MC
 S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D
 .S LN=$G(^(N))
 .W LN,!
 Q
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
SAVE(ST) ; 
 N (JB,%ARG,ST) 
 S IND=$O(@$$GL@(99999),-1)+1
 ;
 I IND=1 D
 .N ST1,%CMM,%DFR,%DTOLD
 .S ST1=ST
 .S %CMM=$P(ST1," ;",2,90)
 .S %DFR=0 S %DTOLD=$P($P(%CMM,"[ ",2)," ",1)
 .I $$^%L1DC($H,1)=%DTOLD S %DFR=1
 .S %CMM=$P(%CMM," [ ")_" [ "_$ZD($H,"DD.MM.YY 24:60")_" ] [ "_$P(%CMM,"[ ",2+%DFR,3+%DFR) S @$$GL@(1)=$P(ST1," ;")_" ;"_%CMM
 .S ST=$$SPA^%L1FRM($P(ST1,";"))_" ; "_%CMM
 ;
 S @$$GL@(IND)=ST
 Q 1
 ;
 ;
WRITE() 
 N GL S GL=$$GL
 S PRG=$G(@GL) I PRG="" Q "NOTPROGNAME"
 S FL=$$FL(PRG)
 C FL:(DELETE)
 O FL:(WRITE:NEWVERSION:REWIND)
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D 
 .S A=$G(^(N))
 .U FL W A,!
 C FL
 D ERGS(PRG)
 Q $ZSY
 ;
 ;
DIVBUT(PRG) ;
 D ^W4BTN("SUBMIT","Submit('"_PRG_"')","green")
 Q
 ;
 ;
OPNDIV(ID) ; 
 N ST
 S ST="<div "
 I $G(ID)'="" S ST=ST_" id="""_ID_""" "
 S ST=ST_" dir=""LTR"" align=""center"" style="""_$$FONTFM^W4CSS1_""" >"
 Q ST
 ;
GL(STAM) ;
 Q $$^W4MAIN("S000")
 ;
DIR() ;
 Q "/home/gtmuser/app/mumps/"
 ;  
FL(PRG) ;
 N FL
 S PRG=$TR(PRG,"%","_")
 S FL=$$DIR_PRG_".m"
 Q FL
 ;
ERGS(%PROG) ;
 K ^UTILITY($J),^TMPS111($J)
 M ^UTILITY($J,1,"[ NEW ]")=@$$GL
 M ^UTILITY($J,2,"[ OLD ]")=^S222($J)
 S ^UTILITY($J,1)="[ NEW ]"
 S ^UTILITY($J,2)="[ OLD ]" D ^%L2RCMP
 ;
 S DIR=$ZGBLDIR
 M ^[DIR]%ERGS(+$H,%PROG,$P($H,",",2))=^TMPS111($J)
 S ^[DIR]%ERGS(+$H,%PROG)=$$^%L1ZU(0)
 S ^[DIR]%ERGS(+$H,%PROG)=$ZROU
Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
