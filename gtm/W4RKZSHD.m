W4RKZSHD(DAT1,DAT2) ; [ 18.06.26 11:16 ] [ 16.09.25 13:43 ] [ 06.08.25 07:44 ] 
 N (JB,%ARG,%REM,DAT1,DAT2,MBC)
 ;
 K @$$^W4MAIN("TMPREPB")
 ;
 W "<br>",!
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 ;;I '$$NOSND^W4SNDEMV D CREX(DAT1,DAT2); -- 06/08/25
 I '$$EMV4^W4SNDEMV!$$OLDSND4^W4SNDEMV D CREX(DAT1,DAT2)
 ;
 D DIVEXC^%W1PC1("W4RKZSHD","%W1FREPX")
 ;
 D DIVBUT
 ;
 S TXT=" mixeciy fekix "
 D KOT(TXT)
 D KOT(DAT2_" jix`z cr "_DAT1_" jix`zn")
 W "<br><br>",!
 ;
 D DT
 ;
 D OPTBL
 ;
 D STTH; --> ST
 D ST2TH(ST)
 ;
 S (SSIHB,SSVHB,SSDHB,SSAHB,SSJHB,SSLHB,SSFHB,SSKHB)=0
 S (SSIHK,SSVHK,SSDHK,SSAHK,SSJHK,SSLHK,SSFHK,SSKHK)=0
 S (SSIZB,SSVZB,SSDZB,SSAZB,SSJZB,SSLZB,SSFZB,SSKZB)=0
 S (SSIZK,SSVZK,SSDZK,SSAZK,SSJZK,SSLZK,SSHFZK,SSKZK)=0
 S (SSHHB,SSHZB)=0
 ;
 I $$EMV4^W4SNDEMV,'$$OLDSND4^W4SNDEMV D  G TOT ; -- 06/08/25 
 .N GL S GL=$$^W4GL("DUMP")
 .N GL1 S GL1=$$^W4GL("DUMP1")
 .N DT1,DT2
 .S DT1=$$^%L1DC(DAT1,3)
 .S DT2=$$^%L1DC(DAT2,3)
 .N N,N1,ND S N1=DT1_"000000"
 .S N=N1  F  S N=$O(@GL1@(N)) Q:N=""  Q:$E(N,1,5)>DT2  D
 ..S ND=$G(^(N)) Q:'ND
 ..N ST0 S ST0=$G(@GL@(ND)) Q:ST0=""
 ..N ASM,DAT,TIME
 ..S ASM=$P(ST0,"|",5) Q:'ASM
 ..S DAT=$P(ST0,"|",7)
 ..S TIME=$P(ST0,"|",6)
 ..S DTM=$$^%L1DC(DAT,3)_","_(TIME*3600+($P(TIME,":",2)*60))
 ..D GETDET(ST0)
 ..D FRMST(ASM)
 ;
 S GL=$$^W4GL("TRANL")
 ;
 D
 .S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D
 ..S A=$G(^(N))
 ..S DTM=$P(A,"^")
 ..I DTM<DT1!(DTM>DT2) Q
 ..S ASM=$P(A,"^",10) Q:ASM=""
 ..
 ..D SIN
 ..
 ..N W4RKZSHD S W4RKZSHD=""
 ..D CRTMP^W4REPSHV(GL_"("_N_")")
 ..
 ..D FRMST(ASM)
 ;
TOT ;
 S ST="\\\\\\\\\\\" D ST2TOT(ST)
 ;
 S ST="\\\"_$$H2U^%L1FRM("daeg")
 S ST=ST_"\"_$J(SSIHB,2,2)_"\"_$J(SSVHB,2,2)_"\"_$J(SSDHB,2,2)
 S ST=ST_"\"_$J(SSAHB,2,2)_"\"_$J(SSLHB,2,2)
 S ST=ST_"\"_$J(SSKHB,2,2)_"\"_$J(SSFHB,2,2)
 S ST=ST_"\"_$J(SSHHB,2,2)
 ;
 D ST2TOT(ST)
 ;
 D
 .N TDCOLOR S TDCOLOR="red"
 .S ST="\\\"_$$H2U^%L1FRM("zekf")
 .S ST=ST_"\"_$J(SSIZB,2,2)_"\"_$J(SSVZB,2,2)_"\"_$J(SSDZB,2,2)
 .S ST=ST_"\"_$J(SSAZB,2,2)_"\"_$J(SSLZB,2,2)
 .S ST=ST_"\"_$J(SSKZB,2,2)_"\"_$J(SSFZB,2,2)
 .S ST=ST_"\"_$J(SSHZB,2,2)
 .D ST2TOT(ST)
 ;
 S ST="\\\"_$$H2U^%L1FRM("kdq")
 S ST=ST_"\"_$J(SSIHB-SSIZB,2,2)_"\"_$J(SSVHB-SSVZB,2,2)_"\"_$J(SSDHB-SSDZB,2,2)
 S ST=ST_"\"_$J(SSAHB-SSAZB,2,2)_"\"_$J(SSLHB-SSLZB,2,2)
 S ST=ST_"\"_$J(SSKHB-SSKZB,2,2)_"\"_$J(SSFHB-SSFZB,2,2)
 S ST=ST_"\"_$J(SSHHB-SSHZB,2,2)
 D ST2TOT(ST)
 ;
 W "</table>",!
 W "</div>",!
 ;
 K @$$^W4MAIN("TMPREP")
 K @$$^W4MAIN("TMPREPB")
 Q
 ;
 ;
OPTBL W "<table id=""tbshd"" border=""1"" cellspacing=""0"" cellpadding=""3"" "
 W "width=""98%"" style=""font-size:"_$$^W3FSZ(10)_""" >",!
 Q
 ;
STTH ;
 S ST=": `""k kdq :"_$$ST^W4VT_":beq: dzknq` : dry :  jix`z :"
 Q
 ;
STHV ;
 S ST=$ZD(DTM,"DD.MM.YY")_"\"_$ZD(DTM,"24:60")_"\"_ASM_"\daeg"
 S ST=ST_"\"_$J(SIHB,2,2)_"\"_$J(SVHB,2,2)_"\"_$J(SDHB,2,2)
 S ST=ST_"\"_$J(SAHB,2,2)_"\"_$J(SLHB,2,2)
 S ST=ST_"\"_$J(SKHB,2,2)_"\"_$J(SFHB,2,2)
 S ST=ST_"\"_$J(SHHB,2,2)
 Q
 ;
STZC ;
 S ST="\\\zekf"
 S ST=ST_"\"_$J(SIZB,2,2)_"\"_$J(SVZB,2,2)_"\"_$J(SDZB,2,2)
 S ST=ST_"\"_$J(SAZB,2,2)_"\"_$J(SLZB,2,2)
 S ST=ST_"\"_$J(SKZB,2,2)_"\"_$J(SFZB,2,2)
 S ST=ST_"\"_$J(SHZB,2,2)
 Q
 ;
STIT ;
 S ST="\\\kdq"
 S ST=ST_"\"_$J(SIHB-SIZB,2,2)_"\"_$J(SVHB-SVZB,2,2)_"\"_$J(SDHB-SDZB,2,2)
 S ST=ST_"\"_$J(SAHB-SAZB,2,2)_"\"_$J(SLHB-SLZB,2,2)
 S ST=ST_"\"_$J(SKHB-SKZB,2,2)_"\"_$J(SFHB-SFZB,2,2)
 S ST=ST_"\"_$J(SHHB-SHZB,2,2)
 Q
 ;
ST2TH(ST) ;
 N GL
 W "<tr>" N FLD1
 F J=$L(ST,":")-1:-1:2 D
 .S FLD=$P(ST,":",J)
 .I FLD="" S FLD1="&nbsp;"
 .E  S FLD1=$$H2U^%L1FRM(FLD)
 .W "<th "
 .W ">"_FLD1_"</th>"
 W "</tr>",!
 Q
 ;
ST2TD(ST,STP,ASM) ;
 N J,OK,FLD,GL S OK=0
 F J=1:1:$L(ST,"\")-1 D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .I FLD S OK=1
 Q:'OK
 ;
 I $G(ASM) D
 .W "<tr style=""cursor:pointer"" "
 . W " onClick=""ShowDetails(this,'"_ASM_"')"" ",!
 .W ">"
 ;
 F J=1:1:$L(ST,"\") D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .W "<td "
 .W " style="""
 .I $P(STP,"\",J)["B" W "font-weight:bold;"
 .I $P(STP,"\",J)["C" W "text-align:center;"
 .I $P(STP,"\",J)["Z" W "cursor:pointer;"
 .I $L($G(TDCOLOR)) W "color:"_TDCOLOR
 .W """"
 .W ">"_$$SHOW(FLD,$S(J>3:"N",1:""))_"</td>"
 W "</tr>",!
 Q
 ;
 ;
ST2T(ST,ASM) ;
 N GL
 W "<tr style=""cursor:pointer"" "
  W " onClick=""ShowDetails(this,'"_ASM_"')"" ",!
 W ">"
 ;
 N J,FLD F J=1:1:$L(ST,"\") D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .W "<td "
 .W " style=""font-weight:bold"
 .I J=$L(ST,"\") W ";text-align:center"
 .W """ "
 .W ">"_$$SHOW(FLD,"N")_"</td>"
 W "</tr>",!
 Q
 ;
 ;
ST2TOT(ST) ;
 N GL
 W "<tr>"
 F J=1:1:$L(ST,"\") D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .W "<td "
 .W " style=""background-color:yellow;font-weight:bold;border:solid 1px brown"
 .I $L($G(TDCOLOR)) W ";color:"_TDCOLOR
 .I J=$L(ST,"\") W ";text-align:center"
 .W """ "
 .W ">"_$$SHOW(FLD,"N")_"</td>"
 W "</tr>",!
 Q
 ;
KOT(TXT) ;
 W "<span "
 W " style=""font-size:"_$$^W3FSZ(14)_""""
 W ">"
 I TXT'="",TXT'="&nbsp;" W $$H2U^%L1FRM(TXT)
 W "</span>",!
 Q
 ;
DIVBUT ;
 W " <div id=""divbut"" "_$$INV^%W1ALIGN_" >",!
 W "  <table dir="""_$$^%W1DIR_""" >"
 W "   <tr>",!
 W "    <td>"
    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,60")
 W "    </td>",!
 W "    <td>&nbsp;</td>",!
 W "    <td>"
    D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red",",,,60")
 W "    </td>",!
 W "   </tr>",!
 W "  </table>",!
 W " </div>",!
 Q
 ;
SHOW(FLD,PR) ;
 I $$SPA^%L1FRM(FLD)="" Q "&nbsp;"
 I PR="N",$G(FLD),$$NUM(FLD) S FLD=$J(FLD,2,2)
 I '$$NUM(FLD),FLD'="",FLD'="&nbsp;" Q $$H2U^%L1FRM(FLD)
 I FLD<0 Q "<span style=""color:red;text-align:right"" dir=""LTR"" >"_FLD_"</span>"
 Q FLD
 ;
NUM(FLD) ;
 I FLD?."-"1N.N.".".N Q 1
 Q 0
 ;
CREX(DAT1,DAT2) ; --> ^TMPREP("G") ( FOR EXCEL )
 N (JB,%ARG,%REM,DAT1,DAT2)
 D DT S SH=0
 S GL=$$^W4GL("TRANL")
 S (SHHB,SHZB)=0
 ;
 D TMPREP^%W1FREP
 K @TMPREP
 ;
 D PCPRM^W4DMANY("W4RKZSHD")
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D
 .S A=$G(^(N))
 .S DTM=$P(A,"^")
 .I DTM<DT1!(DTM>DT2) Q
 .S ASM=$P(A,"^",10)
 .D SIN
 .N W4RKZSHD S W4RKZSHD=""
 .D CRTMP^W4REPSHV(GL_"("_N_")")
 .
 .D STHV
 .S SH=SH+1,@TMPREP@("G",SH)=ST
 .D STZC
 .S SH=SH+1,@TMPREP@("G",SH)=ST
 .D STIT
 .S SH=SH+1,@TMPREP@("G",SH)=ST
 ;
 Q
 ;
SIN ;
 S (SHHB,SIHB,SVHB,SDHB,SAHB,SJHB,SLHB,SKHB,SFHB)=0
 S (SHHK,SIHK,SVHK,SDHK,SAHK,SJHK,SLHK,SKHK,SFHK)=0
 S (SHZB,SIZB,SVZB,SDZB,SAZB,SJZB,SLZB,SKZB,SFZB)=0
 S (SHZK,SIZK,SVZK,SDZK,SAZK,SJZK,SLZK,SKZK,SFZK)=0
 Q
 ;
DT ;
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 Q
 ;
FRMST(ASM) ;
 S STP="BC\C\C\\\\\"
 ;
 S SSIHB=SSIHB+SIHB
 S SSVHB=SSVHB+SVHB
 S SSDHB=SSDHB+SDHB
 S SSAHB=SSAHB+SAHB
 S SSJHB=SSJHB+SJHB
 S SSLHB=SSLHB+SLHB
 S SSFHB=SSFHB+$G(SFHB)
 S SSKHB=SSKHB+$G(SKHB)
 S SSIZB=SSIZB+SIZB
 S SSVZB=SSVZB+SVZB
 S SSDZB=SSDZB+SDZB
 S SSAZB=SSAZB+SAZB
 S SSJZB=SSJZB+SJZB
 S SSLZB=SSLZB+SLZB
 S SSFZB=SSFZB+$G(SFZB)
 S SSKZB=SSKZB+$G(SKZB)
 S SSHHB=SSHHB+SHHB
 S SSHZB=SSHZB+SHZB
 
 D STHV; --> ST
 D ST2TD(ST,STP,ASM)
 ;
 D STZC
 D
 .N TDCOLOR S TDCOLOR="red"
 .D ST2TD(ST,STP,ASM)
 
 D STIT
 D ST2T(ST,ASM)
 Q
 ;
 ;
GETDET(ST0) ;
 S SIHB=$P(ST0,"|",8)
 S SIZB=$P(ST0,"|",9)
 S SVHB=$P(ST0,"|",10)
 S SVZB=$P(ST0,"|",11)
 S SDHB=$P(ST0,"|",12)
 S SDZB=$P(ST0,"|",13)
 S SAHB=$P(ST0,"|",14)
 S SAZB=$P(ST0,"|",15)
 S SJHB=$P(ST0,"|",16)
 S SJZB=$P(ST0,"|",17)
 S SLHB=$P(ST0,"|",18)
 S SLZB=$P(ST0,"|",19)
 S SHHB=$P(ST0,"|",3)
 S SHZB=$P(ST0,"|",2)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
