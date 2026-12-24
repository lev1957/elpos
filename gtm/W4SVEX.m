W4SVEX(COD) ; [ 21.05.26 08:43 ] [ 04.02.19 16:26 ] [ 29.03.18 15:14 ] 
 N $ZT S $ZT="G ER"
 I $G(DLM)="" S DLM=","
 D ^%L1TS S FMT=0
 S FL=$$FL^%W1FREPX(COD,FMT)
 S FLCSV=FL_"."_$$FMT^%W1PCEX(FMT)
 ;
 D TMPREP
 ;
 N A,B,I,J,RZD
 C FLCSV:(DELETE)
 O FLCSV:(REWIND:NEWVERSION:WRITE)
 ;
 F I=1:1 Q:'$D(@TMPREP@("HD0",I))  D
 .N B S B=$G(^(I)),B1=B
 .I I=1 S B1="" N J F J=$L(B," "):-1:1 S B1=$P(B," ",J)_" "_B1
 .D SVEX1(B1," ")
 ;
 D SVEX1(" "," ")
 ;
 S B=$G(@TMPREP@("HD"))
 S B=$$SPA^%L1FRM(B)
 I $E(B,$L(B))=DLM S B=$E(B,1,$L(B)-1)
 ;
 D SVEX1(B,DLM)
 ;
 F BG=1:1 Q:'$D(@TMPREP@(BG))  S A=$G(^(BG)) D SVEX1(A,DLM)
 ;
 C FLCSV
 ;
END ;
 Q
 ;
 ;
DIVEXC(COD) ; 
 N FLCSV,FLTXT,DIR,FL
 S DIR=$$DIRWEB^%W1PCEX
 N IND S IND=COD_$$^W4MYDVN
 S FL=COD_$$^W4MYDVN_"_"_$O(@$$^W4MAIN("TMPCSV")@(IND,"csv",9999999),-1)
 S FLCSV=DIR_FL_".csv"
 S FLTXT=DIR_FL_".txt"
  ;
 W "<div id=""excel"" dir="""_$$^%W1DIR_""">",!
 W "<table>"
  W "<tr>"
   W "<td>",!
    W "<a href="""_FLCSV_"""><img src=""w3excel.png"" > "_FL_".csv</a>",!
   W "</td>"
   I $$GETP^%W1PRM("MANYREPS")&'$G(%ARG("NOMNREP")) D
   .W "<td>" 
   . D ^W4MNREP
   .W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "</div>",!
 Q
 ;
 ;
TMPREP ;
 S TMPREP=$$^W4MAIN("TMPREP")
 Q
 ;
SVEX1(A,RZD)
 N B S B=""
 N J,F,ZN S J=0,F=0
 F F=1:1:$L(A,RZD)  D
 .S ZN=$P(A,RZD,F)
 .S B=$$RKV^%W1PCEX(ZN,0)_B
 S B=$E(B,1,$L(B)-1)
 U FLCSV W B,!
 Q
 ;
ER ;
 D SVER^%L1X
 G END
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
