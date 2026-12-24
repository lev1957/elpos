W4JOB ; [ 31.07.25 14:31 ] [ 17.01.24 07:12 ] [ 06.11.23 20:17 ] 
 N (JB,%ARG,%REM)
 D KILL
 I '$G(JB) S JB=$$^%W1SsID("W4JOB")
 J ^W4PCDOS(JB)
 ;
 J RCVGIB^W4GIB(JB)
 J GIB^W4GIB(JB)
 ;
 S MSD=+$G(@$$^W4PRM@("WEB","MSD")) I 'MSD S MSD=1
 I $G(@$$^W4PRM@("REMGIB")),MSD J ^W4REMGIB(MSD,JB)
 I '$D(@$$^W4GL("W4MHRB")) D ^W4MHRB
 ;;I $$MYCHECK^W4PRM J ^WMCRDPY(-100)
 I $$SNDY^W4PRM J ^WQLOOP(+$G(JB))
 F I=-99:1:-1 K @$$^W4PC@(I)
 K @$$^W4PC@(54)
 ;
TV ;
 I $D(@$$^W4PRM@("WEB"))>9 J ^W4WEB
 ;
 S N="" F  S N=$O(@$$PLUK@(N)) Q:N=""  D
 .I $G(@$$PLUK@(N,"LP")) S PORT=^("LP") D JPC(PORT)
 .I $G(@$$PLUK@(N,"DISP")) D
 ..N DISP S DISP=$G(^("DISP"))
 ..D INIT^W4TX2DSP(DISP)
 ;
 I $D(@$$PRM@("MDPMSL")) N I D
 .N MDPMSL S MDPMSL=$$MDPMSL^W4PRM
 .F I=1:1:$L(MDPMSL,",") D
 ..S PORT=$P(MDPMSL,",",I) S:PORT<-1 PORT=-PORT D JPC(PORT)
 ;
 S N="" F  S N=$O(@$$PRM@("MDP",N)) Q:N=""  D
 .S PORT=$P($G(^(N)),"\",3) I PORT D JPC(PORT)
 ;
 I $$DLYPRN^W4PRM J ^W4QUEPRN
 I $$CHKPC^W4PRM J ^W4CHKPC
 Q
 ;
 ;
JPC(PORT) ;
 Q:$D(@$$^W4GL("VIEWONLY"))
 S PORTN=PORT
 Q:PORT<3  Q:PORT=54
 N N,PC S N=+PORTN
 ;;S PC(N,1)=$C(27,51,80) D JPW^W4PCPROG
 J JPC^W4PCPROG(N,JB)
 Q
 ;
PLUK(STAM) Q $$^W4PLUK
 Q
PRM(STAM) Q $$^W4PRM
 ;
CLEARJSP(JB) ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $D(^[$$^W3MAIN]ClearJSP(+$H)) Q
 N N S N=""
 F  S N=$O(^[$$^W3MAIN]CacheTempJSP(N)) Q:N=""  Q:$E(N,1,5)>($H-1)  D
 .I $E(N,1,5)<+$H K ^(N)
 ;
 F  S N=$O(^[$$^W3MAIN]AJ(N)) Q:N=""  Q:N>($H-10)  K ^(N)
 F  S N=$O(^[$$^W3MAIN]A(N)) Q:N=""  Q:N>($H-10)  K ^(N)
 S ^[$$^W3MAIN]ClearJSP(+$H)=$ZD($H,"DD.MM.YY  24:60")
 ;
 Q
 ;
 ;
KILL ;
 D CLEARPOS^W4KLFL
 K @$$^W4GL("KLINC"),@$$^W4GL("HBFL")
 K @$$^W4GL("P1RCVF")
 K @$$^W4PC@(54),@$$^W4PC@(-1)
 K @$$^W4GL("PC"),@$$^W4GL("mlyshl")
 K @$$^W4flag,@$$^W4GL("flagio")
 K @$$^W4GL("STLOOP")
 Q
 ;
TIKITRA(JB) ;
 N (JB,%ARG)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N DT S DT=+$H ;$$^W4DZ
 N N,ITRA,KLOSTP
 S N=999 F  S N=$O(@$$^W4GL("LKH")@(N)) Q:N=""  D
 .S KLOSTP("HZ")=""
 .S ITRA=$$CBH^W4KLOST(N,DT,1)
 .D PUT^W4L(N,ITRA,"ITRA")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
