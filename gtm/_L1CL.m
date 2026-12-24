%L1CL ; MY CALCULATOR [ 11.04.05 15:39 ] [ 06.04.05 21:52 ] [ 31.07.00  9:32 AM ]
   N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%L1CL) D ^%L1C
BG ;S LG=8,RG=72,VG=3,NG=21 W %ENG
   S LG=8,RG=72,VG=3,NG=19 W %ENG
   S X1=LG,X2=RG,Y1=VG,Y2=NG+2
   S %SH=0
   X %chista K ^L1CL(%L3MYDVN,"NG"),^L1CL(%L3MYDVN,"SH")
   X %LIGHT S %SAY=" dlert   :         xtqn      :  d`vez  :++"_(VG-2)_",69,HH" X %XMSG X %XCL
   W %ENG,*27,"["_VG_";"_(NG+1)_"r",%HBR S %YY=VG-2,%XX=0 X %POSIC
   ;C KPDV O KPDV:(FN1) N ST5 F  U KPDV R ST5 Q:$ZC=-1  U @KPTT W !,ST5 D NST
   S %SUM=0,%SGN="+" D NST
NX S %S=0,%TO="" U 0 S %YY=YY+2,%XX=60 X %POSIC S $Y=%YY W ! D NST
ZM S %ZMSL="=+-:/\" W %ENG
   S %GET="++"_YY_",39,E#++12,E,I",%ZMSF="" D ^%L1GET I %TO="" S %TO="+"
   I %TO="F1"!(%TO="F2")!(%TO="F3")!(%TO="F4"),%S W *7 G ZM
   S %SH=%SH+1
   I %TO="F1"!(%TO="F2")!(%TO="F3")!(%TO="F4"),'%S D VSV(%S,"=",%SUM+%S,YY) S %L1CL("TO")=%TO G END
   I %TO="END"!(%TO="="),'%S D VSV(%S,"=",%SUM+%S,YY) G END
   I %TO="END"!(%TO="="),%S S %S="",%TO="+" G ZM
   S %ER=0 I $L(%SGN)=1,"+-/\"[%SGN D  G:"=+-/\"[%TO&(%TO'="") NX
   .S ^L1CL(%L3MYDVN,"SH",%SH)=$S(%SGN="-":"-",1:"")_%S
   .S %MSP=%S
   .I %S["*",$E(%S)="*" S %S=%SUM*$P(%S,"*",2) S @("%SUM="_%S) G V
   .I $E(%S)="/"!($E(%S)=":"),$E(%S,2,25) S %S=%SUM/$E(%S,2,25) S @("%SUM="_%S) G V
   .I %S["*",$E(%S)'="*" S %S=$P(%S,"*")*$P(%S,"*",2) S %MSP=%MSP_"="_$J(%S,2,2)
   .I %S["/",$P(%S,"/",2) S %S=$P(%S,"/")/$P(%S,"/",2) S %MSP=%MSP_"="_$J(%S,2,2)
   .I %MSP?1N.N S %MSP=$J(%MSP,2,2)
   .I %MSP?1N.N1"%" S %S=%SUM*%MSP*.01,%MSP=%MSP_"="_$J(%S,2,2)
   .I %S!(%SGN="*") S @("%SUM="_%SUM_%SGN_+%S)
   .S %SGN=%TO Q:"=+-*/\"'[%TO
V  .D VSV(%MSP,%SGN,%SUM,YY)
   S %TO="" G ZM
NST ;
 S ^L1CL(%L3MYDVN,"NG")=$S($G(^L1CL(%L3MYDVN,"NG"))+1>(NG-2):NG-2,1:$G(^L1CL(%L3MYDVN,"NG"),VG-2)+1)
 S YY=^L1CL(%L3MYDVN,"NG")
 Q
VSV(%MSP,%SGN,%SUM,YY) ;
  S %SAY=$J(%MSP,14)_"++"_YY_",39,E" X %XMSG
   S %SAY=%SGN_" ++"_(YY+1)_",34,E" X %XMSG
   S %SAY=$J(%SUM,8,2)_"++"_YY_",60,E" X %XMSG
   I $D(%L1CL("PC")) D
   .S %GL=%L1CL("PC") S %IND=$O(@%GL@(99999),-1)+1
   .S @%GL@(%IND)=" "_%SGN_" "_$J(%MSP,14)_"  = "_%SUM
   .I %SGN="=" S @%GL@(%IND+1)=$C(10,10,10,10,10)_$G(%L1CL("CUT"))_$C(10,10,10,10)
   Q
END S %L1CL("SUM")=%SUM Q
