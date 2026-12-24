W4TOTYR(YEAR,MM1,MM2)  ; [ 27.08.25 13:33 ] [ 21.11.24 13:12 ] [ 11.04.24 05:27 ] 
 N (JB,%ARG,%REM,YEAR,MM1,MM2)
 D GLTMP
 S YY=YEAR
 S VRMG=$$^W4MAIN("VRMG") K @VRMG
 S %ARG("TOTYR")=1
 ;
 D PRESEK
 ;
 D TBMAM
 ;
 D SHOW("YEARMONTHREPORT","A")
 ;
 I $$MSL^W4PRM D
 .W "<br><br>",!
 .D SHOW("YEARMONTHRESTREPORT","R")
 .W "<br><br>",!
 .D SHOW("YEARMONTHDLVREPORT","D")
 ;
 W "<br><br>",!
 ;
 D FF
 ;
 ;;S %ARG("DAYS")="1111111"
 ;;D PREP^W4DEPREP($G(%ARG("MM1")),$G(%ARG("MM2")),$G(%ARG("YY")),$G(%ARG("DAYS")),JB)
 K @$$^W4MAIN("VRM")
 M @$$^W4MAIN("VRM")=@$$^W4MAIN("VRMDEP")
 I '$$PRINT D
 .W "<div id=""excel"" dir="""_$$^%W1DIR_""" "_$$^%W1ALIGN_">",!
 . D DIVEXC^W4DEPREP("W4DEPREP")
 .W "</div>",!
 ;
 D PRESEK
 D ^W4DEPREP
 ;;K @$$^W4MAIN("VRMDEP")
 ;;M @$$^W4MAIN("VRMDEP")=@$$^W4MAIN("VRM")
 ;
 D FF
 ;
 ;;S %ARG("DAYS")="1111111"
 ;;D PREP^W4KVZREP($G(%ARG("MM1")),$G(%ARG("MM2")),$G(%ARG("YY")),$G(%ARG("DAYS")),JB) ; ***
 D PRESEK
 I '$$PRINT D
 .W "<div id=""excel"" dir="""_$$^%W1DIR_""" "_$$^%W1ALIGN_">",!
 . D DIVEXC^W4DEPREP("W4KVZREP")
 .W "</div>",!
 ;
 K @$$^W4MAIN("VRM")
 M @$$^W4MAIN("VRM")=@$$^W4MAIN("VRMKVZ")
 D ^W4KVZREP
 K @$$^W4MAIN("VRM")
 ;;M @$$^W4MAIN("VRMKVZ")=@$$^W4MAIN("VRM")
 ;;K @GLTMP 
 Q
 ;
 ;
SHOW(KOT,KIND)
 N I,SUMS,SUMG,SUMQ,VL,AV
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<span style=""font-size:"_$$^W3FSZ(16)_""" >"
   W $$^%W1DICT(KOT,YEAR_"<>"_MM1_"<>"_MM2)
  W "</span>",!
  ;
  D DIVEXC(KOT,KIND,MM1,MM2)
  ;
  W "<table style=""table-layout:fixed"" width=""100%"" border=""1"" cellspacing=""0"" cellpadding=""2"">",!
   W "<tr>"
    I '$$PRINT,$$^W4TABLET'=1 W "<th width=""4%"">"_$$^%W1DICT("GRAPHS")_"</th>"
    W "<th WIDTH=""6%"">&nbsp;</th>"
    F I=MM1:1:MM2 D
    .W "<th width=""7%"" >"_$$^%W1DICT("MM"_I)_"</th>"
    W "<th width=""7%"" >"_$$^%W1DICT("TOTAL")_"</th>"
   W "</tr>",!
   ;
   W "<tr>"
     D TDGRAPH(KIND,"TOT")
     W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
     S SUMS=0
     F I=MM1:1:MM2 D
     .S VL=$$RKV($G(@GLTMP@(I,KIND,"S")),I)
     .W "<td dir=""LTR"" align=""right"">"_$J(VL,1,1)_"</td>"
     .S @VRMG@(KIND,"TOT",I)=VL
     .S SUMS=SUMS+VL
     D TDTOT W $J(SUMS,1,1)_"</td>"
   W "</tr>"
   ;
   W "<tr>"
     D TDGRAPH(KIND,"ORDS")
     W "<td>"_$$^%W1DICT("TOTALORDS")_"</td>"
     S SUMQ=0
     F I=MM1:1:MM2 D
     .S VL=$G(@GLTMP@(I,KIND,"Q"))
     .W "<td>"_VL_"</td>"
     .S @VRMG@(KIND,"ORDS",I)=VL
     .S SUMQ=SUMQ+VL
     D TDTOT W SUMQ_"</td>"
   W "</tr>"
   ;
   W "<tr>"
     D TDGRAPH(KIND,"GUESTS") 
     W "<td>"_$$^%W1DICT("TOTALGUESTS")_"</td>"
     S SUMG=0
     F I=MM1:1:MM2 D
     .S VL=$G(@GLTMP@(I,KIND,"G"))
     .W "<td dir=""LTR"" align=""right"">"_VL_"</td>"
     .S @VRMG@(KIND,"GUESTS",I)=VL
     .S SUMG=SUMG+VL
     D TDTOT W SUMG_"</td>"
   W "</tr>"
   ;
   W "<tr>"
     D TDGRAPH(KIND,"AVG")
     W "<td>"_$$^%W1DICT("AVGUEST")_"</td>"
     S SUM=0
     F I=MM1:1:MM2 D
     .N SOAD S SOAD=$G(@GLTMP@(I,KIND,"G"))
     .I SOAD S VL=$$RKV($J($G(@GLTMP@(I,KIND,"S"))/SOAD,1,1),I)
     .I 'SOAD S VL="-"
     .W "<td align=""center"">"_VL_"</td>"
     .S @VRMG@(KIND,"AVG",I)=VL
     ;
     S AV=$S(SUMG:$J(SUMS/SUMG,1,1),1:"-")
     D TDTOT W AV_"</td>"
   W "</tr>"
  W "</table>",!
 W "</div>",!
 Q
 ;
 ;
GLTMP ;
 S GLTMP=$$^W4MAIN("TMP")
 Q
 ;
 ;
SUM(MM,KIND,A,HZ) ;
 N QN 
 N TS S TS=$P(A,"\",11)
 S QN=$$^W4QNORD(HZ)
 ;
 ;;S ^AA("TOTYR","HZ",MM,HZ)=QN
 S @GLTMP@(MM,KIND,"Q")=$G(@GLTMP@(MM,KIND,"Q"))+QN
 S @GLTMP@(MM,KIND,"S")=$G(@GLTMP@(MM,KIND,"S"))+TS
 N SOAD S SOAD=$$^W4SOAD($G(HZ))
 S @GLTMP@(MM,KIND,"G")=$G(@GLTMP@(MM,KIND,"G"))+SOAD
 Q
 ;
 ;
PREP(JB,YEAR,MM1,MM2,MKRDAT) ;
 I YEAR?4N S YEAR=$E(YEAR,3,4)
 I '$G(MM1) S MM1="01"
 I '$G(MM2) S MM2="12"
 S MM1=$TR($J(MM1,2)," ",0)
 S MM2=$TR($J(MM2,2)," ",0)
 N DT1,DT2,LD
 S DT1=$$^%L1DC("01"_MM1_YEAR,3)
 S LD=$$LMM^%L1DC(MM2_YEAR)
 S DT2=$$^%L1DC(LD_MM2_YEAR,3)
 ;
 D GLTMP K @GLTMP
 N GL S GL=$$^W4REF
 I $G(MKRDAT) S GL=$$^W4GL("W4LINKD")
 ;
 F DT=DT1:1:DT2 D
 .N HZ
 .S HZ="" F  S HZ=$O(@GL@(DT,HZ)) Q:HZ=""  D VIB(DT,HZ)
 ;
 S %ARG("DAYS")="1111111"
 D PREP^W4DEPREP(MM1,MM2,YEAR,$G(%ARG("DAYS")),JB)
 K @$$^W4MAIN("VRMDEP")
 M @$$^W4MAIN("VRMDEP")=@$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRM")
 ;
 S %ARG("DAYS")="1111111"
 D PREP^W4KVZREP(MM1,MM2,YEAR,$G(%ARG("DAYS")),JB) ; ***
 K @$$^W4MAIN("VRMKVZ")
 M @$$^W4MAIN("VRMKVZ")=@$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRM")
 ;
 D PUT^%W1PRM("W4TOTYR",1)
 Q
 ;
 ;
VIB(DT,HZ) ;
 S MM=+$ZD(DT,"MM")
 ;;I $$DEL^W4DEL(HZ) Q
 I $$^W4HZMH(HZ) Q
 I $$I^W4PIZUL(HZ) Q
 ;;I $G(@$$^W4ORD@(HZ,"S"))<2 Q
 S A=$G(@$$^W4ORD@(HZ))
 D SUM(MM,"A",A,HZ)
 I $$HZM^W4MSL(HZ) D SUM(MM,"D",A,HZ)
 I $$HZM^W4MSD(HZ) D SUM(MM,"R",A,HZ)
 Q
 ;
DIVEXC(KOT,KIND,MM1,MM2) ;
 Q:$$PRINT
 W "<div "_$S(KIND="A":"id=""excel""",1:"")_" dir="""_$$^%W1DIR_""" "_$$^%W1ALIGN_">",!
 ;
 D ^W4TOTYRX(KOT,KIND,MM1,MM2)
 ;
 N COD S COD="W4TOTYR"
 N FLCSV,FLTXT,DIR,FL
 S DIR=$$DIRWEB^%W1PCEX
 N IND S IND=COD_$$^W4MYDVN
 ;
 N IND1 S IND1=$O(@$$^W4MAIN("TMPCSV")@(IND,"csv",9999999),-1)
 ;
 S FL=COD_$$^W4MYDVN_"_"_IND1
 S FLCSV=DIR_FL_".csv"
 ;
 W "<table>"
  W "<tr>"
   W "<td>",!
    W "<a href="""_FLCSV_"""><img src=""w3excel.png"" > "_FL_".csv</a>",!
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "</div>",!
 ;
 Q
 ;
 ;
PRINT(STAM) ;
 Q $G(%ARG("PRINT"))
 ;
TDGRAPH(KIND,WHAT) ;
 Q:$$PRINT!($$^W4TABLET=1)
 W "<td align=""center"">"
  D ^W4BUTTON("graphtot","GRAPH","GrGraphWhat('"_KIND_"','"_WHAT_"','"_YY_"','"_MM1_"','"_MM2_"',this)","font-weight:bold;color:green")
 W "</td>"
 Q
 ;
TDTOT ;
 W "<td style=""background-color:yellow;font-weight:bold;font-size:"_$$^W3FSZ(12)_""">"
 Q
 ;
FF ;
 I $$PRINT D
 .S %ARG("PRINT")=1
 .W "<p style=""page-break-before:always"">",!
 Q
 ;
PRESEK ;
 I $$PRINT W $$^W4PRESEK_"<hr>"
 Q
 ;
TBMAM ; 
 D TBMAM^W4YOM ; 
 Q
 ;
RKV(VL,MM) ; 
 N AHMAM
 S MM=$TR($J(MM,2)," ",0)
 N YY S YY=YEAR I $L(YEAR)=4 S YY=$E(YEAR,3,4)
 N DD S DD=$$^%L1DC("01"_MM_YY,3)
 S AHMAM=$$MAMD^W4L(DD)
 I $$LMAM S VL=$J(VL*100/(100+AHMAM),2,2)
 Q VL 
 ;
LMAM(STAM) ; 
 Q $G(%ARG("LMAM")) 
 ;
CLEAR ;
 K @$$^W4MAIN("VRM"),@$$^W4MAIN("VRMDEP"),@$$^W4MAIN("VRMKVZ")
 K @$$^W4MAIN("VRMG")
 K @$$^W4MAIN("TMP")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
