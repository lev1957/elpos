W1PCZQRY(%REPN) ; [ 05.08.26 20:32 ] [ 29.05.26 10:17 ] [ 22.05.26 05:24 ] 
 N (JB,%ARG,%REPN)
 I $G(%REPN)="" Q
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D GREP
 ;
 S MAC=GREPBG_"%REPN,""QUERY"")"
 W "<select id=""qry"" onChange=""ShowQuery()"" ",!
 W ">",! 
 W "<option value=""0"">"_$$H2U^%L1FRM("ycg g""ec xevil")_"</option>",!
 S N="" F  S N=$O(@MAC@(N)) Q:N=""  D
 .S N1=$$RPL^%L1FRM(N,"""","&quot;")
 .W "<option value="""_N1_""" "
 .I N=$G(%ARG("QUERY")) W " selected=""selected"" "
 .W ">"_$$H2U^%L1FRM(N)_"</option>",!
 W "</select>",!
 W "<p></p>",!
 ;
 S QUERY=$G(%ARG("QUERY"))
 D PUT^%W1PRM("W1PCZ",1)
 D PUT^%W1PRM("W1PCZQRY",QUERY)
 D ^%W1HD("!"_$$REPNAME^%W1PCS)
 D SETPRMQ^%W1PC(QUERY)
 ;
 I $G(%ARG("FLDLIST")) D  G END
 .W "<p></p>",!
 .D QRYNAME^%W1PCS
 .D FLDLIST(%REPN,QUERY)
 ;
 D V0^%W1PC
 ;
END ;
 Q
 ;
 ;
FLDLIST(%REPN,QUERY) ;
 N IJK,COD,NM,FLDS
 S FLDS=$$FIELDS(%REPN)
 D GREP^W1PCZ
 W "<table id=""fldlist"" width=""20%"" >",!
 F IJK=1:1:$L(FLDS,"*") S COD=$P(FLDS,"*",IJK)  I COD'="" D
 .W "<tr>"
 .S NM=$P($G(@GREP@(%REPN,0,COD)),";")
 . W "<td>"_$$H2U^%L1FRM(NM)_"</td>"
 . W "<td><input type=""checkbox"" id=""ind"_IJK_""" "_$$CHECKED(%REPN,QUERY,IJK)_" /></td>"
 .W "</tr>",!
 ;
 N ST S ST=$G(@GREP@(%REPN,"FLD"))
 F IJK1=IJK+1:1:$L(ST,"*") S COD=$P(ST,"*",IJK1)  I COD'="" D
 .W "<tr>"
 .S NM=$P($G(@GREP@(%REPN,0,COD)),";")
 . W "<td>"_$$H2U^%L1FRM(NM)_"</td>"
 . W "<td><input type=""checkbox"" id=""ind"_IJK1_""" "_$$CHECKED(%REPN,QUERY,IJK1)_" /></td>"
 .W "</tr>",!
 ;
 W "</table>",!
 W "</p>&nbsp;</p>"
 D ^W4SBMBCK
 Q
 ;
 ;
CHECKED(%REPN,QUERY,I)
 I $G(QUERY)="" Q " checked=""checked"" " 
 I $G(I)="" Q ""
 N FLDS
 S FLDS=$G(@GREP@(%REPN,"QUERY",QUERY,"FLD0"))
 I $P(FLDS,"*",I)="-" Q ""
 Q " checked=""checked"" " 
 ;
 ;
GREP ;
 D GREP^W1PCZ
 Q
 ;
FIELDS(%REPN) ;
 I $G(%REPN)="" Q ""
 N GREP,FLDS,SIGN
 D GREP
 N ST S ST=$G(@GREP@(%REPN,"FLD"))
 Q $P(ST,"*x")
 ;
SVFLDLST(PRM) ;
 N ST,QRY,REPN S ST=""
 S REPN=$$GETP^%W1PRM("W1PCZREPN") I REPN="" Q "NOTREPN"
 S QRY=$P(PRM,"<>") I $L(QRY)<3 Q "NOTQRY"
 S QRY=$$INVH^%L1FRM(QRY)
 S PRM=$P(PRM,"<>",2)
 ;;S ^AA("W1PCZQRY-SVFLDLST","REPN")=REPN
 ;;S ^AA("W1PCZQRY-SVFLDLST","QRY")=QRY
 ;;S ^AA("W1PCZQRY-SVFLDLST","PRM")=PRM
 D GREP
 S @GREP@(REPN,"QUERY",QRY,"FLD0")=PRM
 Q 1
 ;
 ;
DELQUERY()
 N REPN,QRY
 S REPN=$$GETP^%W1PRM("W1PCZREPN") I REPN="" Q "NOTREPN"
 S QRY=$$GETP^%W1PRM("W1PCZQRY")
 I QRY="" Q "NOTQRY"
 D GREP
 K @GREP@(REPN,"QUERY",QRY)
 K @$$^%W1GLPRM@("QUERY")
 Q 1
 ;
 ;
SAVE(PRM) ;
 N (JB,%ARG,PRM)
 S REPN=$$GETP^%W1PRM("W1PCZREPN") I REPN="" Q "NOTREPN"
 D GREP
 S QUERY=$P(PRM,"<>") I QUERY="" Q "NOTQRY"
 S QUERY=$$INVH^%L1FRM(QUERY)
 ;
 S FLD0=$G(@GREP@(REPN,"QUERY",QUERY,"FLD0"))
 ;;S ^AA("W1PCZQRY-SAVE","QUERY")=QUERY
 ;;S ^AA("W1PCZQRY-SAVE","FLD0")=FLD0
 ;
 S PRM=$P(PRM,"<>",2)
 S MSORT=$P(PRM,"^")
 S MSIK=$P(PRM,"^",2)
 S MCT=$P(PRM,"^",3)
 ;
 S I=0,J=0,MSORT1=""
 ;;S ^AA("W1PCZQRY-SAVE","MSORT")=MSORT
CYC1 ; 
 S I=I+1,J=J+1
 I I>$L(MSORT,"*") D  G CYC20
 .;;S ^AA("W1PCZQRY-SAVE","MSORT1")=MSORT1
 I $P(FLD0,"*",J)="-" S J=J+1 
 S $P(MSORT1,"*",J)=$P(MSORT,"*",I) 
 G CYC1
 ;
CYC20 ;
 ;;S ^AA("W1PCZQRY-SAVE","MSIK")=MSIK
 S I=0,J=0,MSIK1=""
CYC2 ; 
 S I=I+1,J=J+1
 I I>$L(MSIK,"*") D  G CYC30
 .;;S ^AA("W1PCZQRY-SAVE","MSIK1")=MSIK1
 I $P(FLD0,"*",J)="-" S J=J+1 
 S $P(MSIK1,"*",J)=$P(MSIK,"*",I) 
 ;;S ^AA("W1PCZQRY-SAVE","MSIK")=MSIK
 ;;S ^AA("W1PCZQRY-SAVE","MSIK1")=MSIK1
 G CYC2
 ;
CYC30;
 ;;S ^AA("W1PCZQRY-SAVE","MCT")=MCT
 S I=0,J=0,MCT1=""
CYC3 ; 
 S I=I+1,J=J+1
 I I>$L(MCT,"*") D  G CYCE
 .;;S ^AA("W1PCZQRY-SAVE","MCT1")=MCT1
 I $P(FLD0,"*",J)="-" S J=J+1 
 S $P(MCT1,"*",J)=$P(MCT,"*",I) 
 G CYC3
 ;
CYCE ;
 N SORT,OKSORT S OKSORT=1
 F J=1:1:$L(MSORT1,"*") D  Q:'OKSORT
 .I $P(FLD0,"*",J)="-" Q
 .S SORT=+$P(MSORT1,"*",J)
 .I $G(MS(SORT)),MS(SORT)'=J S OKSORT=0 Q
 .I SORT S MS(SORT)=J
 ;
 I 'OKSORT Q "SAMESORT"
 ;
 S @GREP@(REPN,"QUERY",QUERY,"MIUN")=MSORT1
 S @GREP@(REPN,"QUERY",QUERY,"SIK0")=MSIK1
 S @GREP@(REPN,"QUERY",QUERY,"CT")=MCT1
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
