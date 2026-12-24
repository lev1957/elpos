%L1SC ;      [ 06.09.21 11:02 ] [ 15.03.19 12:52 ] [ 18.01.14 13:44 ] 
 ; PARAMETRIM:
 ;        %SCVA -
 ;        %SCVG -
 ;        %SCNC -
 ;        %SC("OUT"),%SCO
 ;        %SC("NOUT"),%SCN
 ;        %SC("A") - ^%L1SC+VIEW
 ;        %SCREF
 N %FNAME,%FNAMEOLD,NPG,PG,%FLINS ;;N $ZT S ZT=$ZT S $ZT="S zr=$R X ^ZT ZG "_$ZL_":ZT^%L1SC" S %L1SCBEG=1,%BS=0
 S %FNAME="" S:'$D(FRST) FRST=1 S %FNAMEOLD=%FNAME
 N %MBG,%MSC S %MBG("OU")="" D SC2MBG
 ;
 N %HBRY S %HBRY=""
 N %L1SC S %L1SC=$G(^SCR(%SCRN))
 I '$D(%SC("A")) S (%SCVA,%SCVG)=1 D A K %SCVA,%SCVG G F
 D A
F K %SC("A") S %FNAME=%FNAMEOLD
GF ;N %SCO,%SCN I $D(%SC("OUT")) S %SCO=%SC("OUT")
 ;I $D(%SC("NOUT")) S %SCN=%SC("NOUT")
 D GETF G:%BS!'$G(FRST) END
 ;
 ;I $D(%SCO) S %SC("OUT")=%SCO
 ;I $D(%SCN) S %SC("NOUT")=%SCN
 D GETFG S %TO="" G:%BS END ;GF
END K %MSC,%MBG,%SC Q
 ;
A Q:'$D(%SCRN)  D
 .N N,N1 S N="" F  S N=$O(^SCR(%SCRN,"P","NAME",N)) S N1=$TR(N,"""","") Q:N=""  I $L(N1),$E(N1)?1A!($E(N1)="%"),$D(@N1)#2 S %L1SCA(N1)=@N1
 N (%L1SCA,%SCRN,%SCNC,%SCVA,%SCVG,%SC,%L1SCBEG,%L1SCRG,%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,PG,NPG) D ^%L1C
 S HB=($G(^SCR(%SCRN))="H")
 N %L1SC S %L1SC=$G(^SCR(%SCRN))
 S N="" F  S N=$O(%L1SCA(N)) Q:N=""  S @N=%L1SCA(N)
 ;;I %TYPCRT["VT" W $C(27,91),"1U"
 S %AI=$S(%TYPCRT["PC":"A",1:"AV")
 U $P:(NOECHO:NOWRAP) W *27,"[1;24r" W %vverxe
 ;;I $D(%SCNC),%TYPCRT["VT" W #
 D CLEAR
 I $D(%SCNC) N %L1RBCL S %L1RBCL="" D RBG K %L1RBCL
 W %vverxe
 X:'$D(%SCNC) %chista S %HBRY="" W %HBR
 F %I=1:1 Q:'$D(^SCR(%SCRN,%AI,%I))  D W
 ;;F %I=1:1 Q:'$D(^SCR(%SCRN,%I))  D W
 D:'$D(%SCVA) VA  D RB
 I $D(^SCR(%SCRN,"G"))>9,'$D(%SCVG) D VG
 K %L1SCBEG,%L1SCA
 I $G(%SCRN)="P1HZ",$$^P1DELIS S %SAY="oiipa++3,13,HH" X %XMSG
 Q
W I ^(%I)?." " W:'$D(%SCNC) %chists Q
 W $G(^(%I))
 Q
VG N %NMOLD,YOLD,SH,SHOLD,SCH,SCHOLD
  N Y1,X1,Y2,X2,XX0,RZD,COLG,VGR0,VGR2,RSCR,STEP,COLS,%S,%REFH1
  S %L3MBG="" D GETFG K %L3MBG Q
CLEAR N %PAR,N,%XX,%YY S %PAR="P"
 S N="" F  S N=$O(^SCR(%SCRN,%PAR,"RB",N)) Q:N=""  D
 .N Y1,Y2,X1,X2,I,J,I1
 .S J=0 F I="Y1","X1","Y2","X2" S J=J+1 S @I=$P(^(N),",",J) ;I %TYPCRT="VT220",I["Y" S @I=@I-1
 .I $D(%SCNC) F I1=Y1:1:Y2 S %YY=I1-1,%XX=X1 X %POSIC W $J("",X2-X1-1)
 .Q
 Q
RB N %PAR,N S %PAR="P" ;
 S N="" F  S N=$O(^SCR(%SCRN,%PAR,"RB",N)) Q:N=""  D
 .N Y1,Y2,X1,X2,I,J
 .S J=0 F I="Y1","X1","Y2","X2" S J=J+1 S @I=$P(^(N),",",J) ;I %TYPCRT="VT220",I["Y" S @I=@I-1
 .D RBUA
 .Q
RBG I $D(^SCR(%SCRN,"G"))'>9 Q
 N %PAR S %PAR="G" ;
 N Y1,Y2,X1,X2,I,J
 S J=0 F I="Y1","X1","Y2","X2" S J=J+1 S @I=$P(^SCR(%SCRN,%PAR,"RB"),",",J) ;I %TYPCRT="VT220",I["Y" S @I=@I-1
 D RBUA
 Q
VA N %NN S %NN="" F  S %NN=$O(^SCR(%SCRN,"P","NM",%NN)) Q:%NN=""  D SAY
 Q
V Q:$G(%FNAME)=""  N %NN S %NN=$G(^SCR(%SCRN,"P","NAME",%FNAME)) D:%NN'="" SAY F  S %NN=$O(^SCR(%SCRN,"P","NM",%NN)) Q:%NN=""  D SAY
 Q
V1 Q:$G(%FNAME)=""  N %NN S %NN=$G(^SCR(%SCRN,"P","NAME",%FNAME)) D:%NN'="" SAY
 Q
VP Q:%FNAME=""  N %FNAME1,%I F %I=1:1:$L(%FNAME,",") S %FNAME1=$P(%FNAME,",",%I) I %FNAME1?."%"1U.E D
 .N %FNAME S %FNAME=%FNAME1 D V1
 Q
CA N %NN S %NN="" F  S %NN=$O(^SCR(%SCRN,"P","NM",%NN)) Q:%NN=""  D C1,SAY
 Q
C Q:$G(%FNAME)=""  N %NN S %NN=$G(^SCR(%SCRN,"P","NAME",%FNAME)) F  S %NN=$O(^SCR(%SCRN,"P","NM",%NN)) Q:%NN=""  D C1,SAY Q:%NN=""
 Q
C1 ;
 N %FNAME S %FNAME=^SCR(%SCRN,"P","NM",%NN) S @%FNAME="" I $D(%SCREF) D REF1^%L1SCR
 Q
CANV N %NN S %NN="" F  S %NN=$O(^SCR(%SCRN,"P","NM",%NN)) Q:%NN=""  D C1 Q:%NN=""
 Q
CNV Q:$G(%FNAME)=""  N %NN S %NN=$G(^SCR(%SCRN,"P","NAME",%FNAME)) F  S %NN=$O(^SCR(%SCRN,"P","NM",%NN)) Q:%NN=""  D C1 ;S @(^(%NN))=""
 Q
KA N %NN S %NN="" F  S %NN=$O(^SCR(%SCRN,"P","NM",%NN)) Q:%NN=""  K @(^(%NN))
 Q
K Q:$G(%FNAME)=""  N %NN S %NN=$G(^SCR(%SCRN,"P","NAME",%FNAME)) K:%NN'="" @(^SCR(%SCRN,"P","NM",%NN)) F  S %NN=$O(^SCR(%SCRN,"P","NM",%NN)) Q:%NN=""  K @(^(%NN))
 Q
NA N %NN S %NN="" F  S %NN=$O(^SCR(%SCRN,"P","NM",%NN)) Q:%NN=""  N @(^(%NN))
 Q
N Q:$G(%FNAME)=""  N %NN S %NN=$G(^SCR(%SCRN,"P","NAME",%FNAME)) N:%NN'="" @(^SCR(%SCRN,"P","NM",%NN)) F  S %NN=$O(^SCR(%SCRN,"P","NM",%NN)) Q:%NN=""  N @(^(%NN))
 Q
GETF ;
 N END,NNN,NNN1,ISCR,OUT,%NM,%SCO,%SCN,%MOUSE S %TO=""
 I $D(%SC("OUT")) S %SCO=%SC("OUT")
 I $D(%SC("NOUT")) S %SCN=%SC("NOUT")
 S %BS=0,%ZMSF="" X %XCL
 I '$G(FRST),%FNAME'["," D ^%L1SCR S:$G(%TO)="END"!($G(%TO)="UP")!(%TO="HOME") %BS=1 K %L1GET Q
 U $P:(NOECHO:NOWRAP)
 I %FNAME["," N %FN S %FN=%FNAME N %FNAME D  Q
 .F ISCR=1:1:$L(%FN,",") X %XCL K %TO S %FNAME=$P(%FN,",",ISCR),%FNAMEL=%FNAME,%ZMSF="" D ^%L1SCR D  K %L1GET Q:%BS
 ..I $G(%TO)="HOME",ISCR'>1 S %TO="END"
 ..I $G(%TO)="HOME" S ISCR=0 Q
 ..I $G(%TO)="END"!($G(%TO)="UP") X "F ISCR=ISCR-1:-1:0  I ISCR>0 S %FNAME=$P(%FN,"","",ISCR),%FNAMEL=%FNAME D OUT Q:'OUT"  S:ISCR'>0 %BS=1 Q:%BS  S ISCR=ISCR-1 Q
 N %FNAMEND S:$D(%FNAME("END")) %FNAMEND=%FNAME("END")
 S NNN=$G(%FNAME),NNN1=0
 I NNN'="" S NNN=^SCR(%SCRN,"P","NAME",NNN) S NNN1=NNN I NNN'="" S NNN=$O(^SCR(%SCRN,"P","NM",NNN),-1)
 N %FNAME F  S NNN=$O(^SCR(%SCRN,"P","NM",NNN)) Q:NNN=""  X %XCL S %FNAME=^(NNN),%FNAMEL=%FNAME,%ZMSF="" D ^%L1SCR D  K %SC,%L1GET Q:%BS  I $D(%FNAMEND) Q:%FNAME=%FNAMEND
 .I $G(%TO)="HOME",NNN=NNN1 S %TO="END"
 .I $G(%TO)="END"!($G(%TO)="UP") X "F  S NNN=$O(^SCR(%SCRN,""P"",""NM"",NNN),-1) Q:NNN<NNN1  Q:NNN=""""  S %FNAME=$G(^(NNN)),%FNAMEL=%FNAME D OUT Q:'OUT" S:NNN<NNN1!(NNN="") %BS=1 Q:%BS  S NNN=$O(^SCR(%SCRN,"P","NM",NNN),-1) Q
 .I $G(%TO)="HOME" S NNN=$O(^SCR(%SCRN,"P","NM",NNN1),-1)
 X %XCL Q
OUT Q:%FNAME=""
 S OUT=0 I (","_$G(%SCN)_",")[(","_%FNAME_",") Q
 I (","_$G(%SCO)_",")[(","_%FNAME_",") S OUT=1 Q
 S %NM=^SCR(%SCRN,"P","NAME",%FNAME)
 I $D(^SCR(%SCRN,"P",%NM,"OUTPUT")) S OUT=1
 Q
GETFG ;
 S %BS=0 S %TO=""
 Q:$D(^SCR(%SCRN,"G"))<10  ;I $D(%MBG)>9 S %MBG("GWUL")=^SCR(%SCRN,"G","MAX"),%MBG("NOZAPR")=$G(^SCR(%SCRN,"G","NOZAPR")) G MBG
 S %MBG("=")="" I $D(%SC("NOEQ")) K %MBG("=")
 D SC2MBG
 S %MBG("STEP")=^SCR(%SCRN,"G","STEP")
 S %MBG("GWUL")=^SCR(%SCRN,"G","MAX")
 S %MBG("REF")=^SCR(%SCRN,"G","REF")
 S %MBG("RZD")=$G(^SCR(%SCRN,"G","RZD"),"\")
 S %MBG("VGR0")=$P(^SCR(%SCRN,"G","RB"),",")
 S %MBG("NGR")=$P(^SCR(%SCRN,"G","RB"),",",3)
 S %MBG("VGR")=^SCR(%SCRN,"G","VG")
 S %MBG("NOZAPR")=$G(^SCR(%SCRN,"G","NOZAPR"))
 I $D(^SCR(%SCRN,"G","RB")) D
 .N Y1,Y2,X1,X2,I,J
 .S J=0 F I="Y1","X1","Y2","X2" S J=J+1 S @I=$P(^("RB"),",",J)
 .S %MBG("LL")=X1,%MBG("LR")=X2-1
 .Q
 N II F II="GLOB","NLN","TOPB","VRB","CREAT","CHECK","NEW","DO","NS","RZDF","FNC" S %MBG(II)=""
 S %MBG("DELAS")="" I $D(^SCR(%SCRN,"G","DEL")) K %MBG("DELAS")
 N N F N=1:1 Q:'$D(^SCR(%SCRN,"G",N))  D
 .S %MBG("PAR",N)=^SCR(%SCRN,"G","NM",N)_" ;"_^SCR(%SCRN,"G",N,"SHEM")_";"
 .S $P(%MBG("O"),"\",N)=^SCR(%SCRN,"G","NM",N)
 .S CRD=^SCR(%SCRN,"G",N,"CRD"),TYP=^("TYP")
 .S %MBG("PAR",N)=%MBG("PAR",N)_$P(CRD,",",2)_";"_$S(+$P(CRD,",",5):$P(CRD,",",4,5),1:$P(CRD,",",4))_";"_$S(TYP["N":"E",1:TYP)_";"_$S(TYP="N":"0123456789.-+",1:"")
 .S %MBG("PAR",N)=%MBG("PAR",N)_"#@"_^SCR(%SCRN,"G",N,"MUMPS1")_"#"_^("MUMPS2")_"#"_$G(^("HELP"))
 .I $D(^SCR(%SCRN,"G",N,"OUTPUT")) S $P(%MBG("OU"),"\",N)="IN"
 .I $D(^SCR(%SCRN,"G",N,"MUST")) S $P(%MBG("NEW"),"\",N)="Y"
 .S:$G(^SCR(%SCRN,"G",N,"FNC"))?1U.E $P(%MBG("FNC"),"\",N)=^("FNC")
 .I $G(^SCR(%SCRN,"G",N,"GLOB"))'?.P S $P(%MBG("GLOB"),"\",N)=^("GLOB") D
 ..S:$G(^("NLN"))?1N.N $P(%MBG("NLN"),"\",N)=^("NLN")
 ..S:$G(^("TOPB"))?1N.N $P(%MBG("TOPB"),"\",N)=^("TOPB")
 ..S:$G(^("VRB"))?1U.E $P(%MBG("VRB"),"\",N)=^("VRB")
 ..S:$D(^("CREAT")) $P(%MBG("CREAT"),"\",N)="Y"
 ..S:$D(^("CHECK")) $P(%MBG("CHECK"),"\",N)=^("CHECK")
 ..S:$G(^("NS"))?1A.E $P(%MBG("NS"),"\",N)=^("NS")
 ..S:$D(^("RZD")) $P(%MBG("RZDF"),"\/",N)=^("RZD")
 .Q
MBG ;
 S %MBG("LINE")=""
 K:$D(%SC("NOLINE")) %MBG("LINE")
 ;;S:$D(%SC("LINE")) %MBG("LINE")=""
 I $D(%L1SCBEG) D ^%L3MBG G MBG1
 I '$D(%L1SCBEG) D BEG^%L3MBG
MBG1 I $G(%TO)="END"!($G(%TO)="UP") S %BS=1
 Q
SAY D ^%L1SCSAY
 Q
ZT D ^%ET
 K  D ^%L1C Q
RBUA ; INPUT X1,X2,Y1,Y2
 ;;I %CVET W %LIGHT1,%CV("CF")
 D ^%L1RBUA X %XCL
 Q
DELAY I %TYPCRT="PC1" F %II=1:1:%DELAY
 Q
SC2MBG ;
 I $D(%SC("UPDOWN")) S %MBG("UPDOWN")=""
 I $D(%SC("MOVE")) S %MBG("MOVE")=""
 I $D(%SC("DEL")) S %MBG("DEL")=%SC("DEL")
 I $D(%SC("LINE")) S %MBG("LINE")=""
 I $D(%SC("MIUN")) S %MBG("MIUN")=""
 I $D(%SC("OUG")) F II=1:1:$L(%SC("OUG"),",") I $P(%SC("OUG"),",",II)'="" S $P(%MBG("OU"),"\",^SCR(%SCRN,"G","NAME",$P(%SC("OUG"),",",II)))="IN"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
