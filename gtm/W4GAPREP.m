W4GAPREP ; [ 29.09.23 06:54 ] [ 08.12.21 11:03 ] [ 30.09.21 20:21 ] 
 N (JB,%ARG,%REM,DISP) ;
 S DAT1=$G(%ARG("MEDATE")) I DAT1="" S DAT1=$ZD($$^W4DZ,"DD.MM.YY")
 S DAT2=$G(%ARG("ADDATE")) I DAT2="" S DAT2=DAT1
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 S LNG=$$^%W1LNG
 ;
 K @$$^W4MAIN("TMPS111")
 ;
 D SCOMP^W4TOT(DT1,DT2)
 ;
 S MHIROT=0
 F DT=DT1:1:DT2 D
 .S MHIROT=MHIROT+$$MHIROT^W4GAPNET(DT)
 ;
 S SDLV=MHIROT-SREST
 ;
 S TKF=$ZD(DT,"YYYYMMDD")
 S ST=TKF ; -- 1
 I DT2'=DT1 S TKF=DAT1_" - "_DAT2
 I DT2=DT1 S TKF=DAT1
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  D S1(TKF,"SHORTMANYPERIOD")
  D S2("DATABEFORETAX")
  D PCKAV
  W "<span style=""font-size:"_$$^W3FSZ(16)_""">"
   W $$^%W1DICT("SHORTMANYPERIOD",TKF)
  W "</span>"
  W "<br>",!
  W "<span style=""font-size:"_$$^W3FSZ(12)_""">"
   W $$^%W1DICT("DATABEFORETAX")
  W "</span>"
  ;
  W "<br><br>"
  W "<table >",!
   ;;S MHIROT=SREST+SDLV
   D TR($$LMAM(MHIROT),"SALESNETTO",1)
   D TR($$LMAM(SDLV-STAW),"DLVNETTO",1)    
   D TR($$LMAM(STAW),"TAWNETTO",1)    
   D TR($$LMAM(SREST),"RESTNETTO",1)    
   D TR("","")
   D TR(DLVQ+RESTQ,"ORDQN")
   D TR(DLVQ-TAWQ,"DLVQN")
   D TR(TAWQ,"TAWQN")
   D TR(RESTQ,"RESQN")
  W "</table>",! 
  D PCKAV 
  I $G(DISP) D
  .W "<br><br>",!
  .S W4BCK("SZ")=12 
  .D ^W4BCK
 W "</div>",!
 ;
 ;
 N TMPS111 S TMPS111=$$^W4MAIN("TMPS111")
 ;
 I '$G(DISP) D
 .D ^W4MDPPC Q:$G(PRINT)=""
 .N SM1 S SM1=2
 .N N S N="" F  S N=$O(@TMPS111@(N)) Q:N=""  I N S TXT=$G(^(N)) D S1^W4PCST
 .D ^W4CUT(PRINT,$G(%MDP("CUT")))
 ;
 K @TMPS111
 Q
 ;
 ;
TR(VL,NM,DR) ;
 S VL=$S($G(DR):$J(VL,2,2),1:VL)
 W "<tr>"
  W "<td>"_$$^%W1DICT(NM)_"</td>"
  W "<td>"_VL_"</td>"
 W "</tr>",!
 ;
 D S1(VL,NM)
 Q
 ;
S1(VL,NM) ;
 N NM1 S NM1=$$TV^%W1DICT(LNG,NM)
 N ST S ST=$J(VL,10)_" : "_$$HBR^%L1FRM(NM1,19)
 N SH S SH=$O(@$$^W4MAIN("TMPS111")@(99999),-1)+1
 S @$$^W4MAIN("TMPS111")@(SH)=ST
 Q
 ;
S2(NM) ;
 N NM1 S NM1=$$TV^%W1DICT(LNG,NM)
 N SM S SM=(40-$L(NM1))\2
 N ST S ST=$J("",SM)_NM1
 N SH S SH=$O(@$$^W4MAIN("TMPS111")@(99999),-1)+1
 S @$$^W4MAIN("TMPS111")@(SH)=ST
 Q
 ;
PCKAV ; 
 N SM,DL
 S SM=1
 S DL=34
 N ST S ST=$J("",SM)_$TR($J("",DL)," ","-")
 N SH S SH=$O(@$$^W4MAIN("TMPS111")@(99999),-1)+1
 S @$$^W4MAIN("TMPS111")@(SH)=ST
 Q
 ;
LMAM(VL) ;
 N MAMAH S MAMAH=$$MAMD^W4L(DT1)
 Q $J(VL*100/(100+MAMAH),2,2)
 
 
 
 
 
 
 
 
 
 
