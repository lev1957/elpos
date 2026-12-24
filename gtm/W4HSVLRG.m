W4HSVLRG(RG) ;  [ 03.02.25 15:17 ] [ 29.01.25 12:09 ] [ 24.02.17 16:36 ] 
 ;---------------------- HAZAGAT MANA ------------------
 ;
 N (JB,%ARG,%REM,RG)
 N DT,DAT1,DAT
 D ^%L1TS
 ;
 S IND=$$IND
 S DATDOING=$ZD($H,"DD.MM.YY  24:60")
 S DT2=+$H
 ;
 D DIVBUT
 ; 
 I IND D
 .N HSVGLA S HSVGLA=$$^W4GL("W4HSVL")
 .S A=$G(@HSVGLA@(IND))
 .K @$$^W4MAIN("S222")
 .M @$$^W4MAIN("S222")=@HSVGLA@(IND)
 .S DT2=$E(IND,1,5)_","_+$E(IND,6,10)
 .S DATDOING=$ZD(DT2,"DD.MM.YY  24:60")
 ;
 I 'IND,$G(%ARG("NEW")) D
 .D GL^W4HSVLK(RG) Q:$G(GL)=""
 .D CREATES2^W4HSVLK(GL)
 ;
 I '$D(@$$^W4MAIN("S222")) G END
 ;
 ;
 W "<br>",!
 ;
 I IND D
 .N FLHSV S FLHSV=$$FL($$DIRWEB^%W1FREPX,DT2,RG)
 .W "<a href="""_FLHSV_".zip"">"_FLHSV_".zip</a>",!
 .D
 ..N FLHSVPRM S FLHSVPRM=$P(FLHSV,"/",1,$L(FLHSV,"/")-1)_"/HESHINPRM"
 ..W "<a href="""_FLHSVPRM_".zip"">"_FLHSVPRM_".zip</a>",!
 .W "<br>",!
 ;
 W "<br>",!
 ;
 W "<span class=""hd"">"_$$^%W1DICT("RECORDSLISTFORHSVL",DATDOING)_"</span>",!
 W "<br>",!
 W ""
 W "<br>",!
 ;
 W "<table id=""TblHsv"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""0"">",!
 W "<tr>"
  W " <th>"_$$H2U^%L1FRM("dxey")_"</th>"
  W " <th>"_$$H2U^%L1FRM("oeayg gztn")_"</th>"
  W " <th>"_$$H2U^%L1FRM("oeayg my")_"</th>"
  W " <th>"_$$H2U^%L1FRM("oetlh")_"</th>"
  W " <th>"_$$H2U^%L1FRM("zaezk")_"</th>"
  W " <th>"_$$H2U^%L1FRM("xir")_"</th>"
  W " <th>"_$$H2U^%L1FRM("cewin")_"</th>"
  W " <th>"_$$H2U^%L1FRM("dyxen wqer")_"</th>"
  W " <th>"_$$H2U^%L1FRM("l""`ec")_"</th>"
 W "</tr>",!
 ;
 N I F I=1:1 Q:'$D(@$$^W4MAIN("S222")@(I))  D
 .S A=$TR($G(^(I)),TSS,TS0)
 .S ACC=$E(A,1,15),ACC=$$SPA^%L1FRM(ACC)
 .S NAME=$E(A,16,65),NAME=$$SPA^%L1FRM(NAME)
 .S TEL=$E(A,80,109),TEL=$$SPA^%L1FRM(TEL)
 .S ADR=$E(A,110,159),ADR=$$SPA^%L1FRM(ADR)
 .S CITY=$E(A,175,194),CITY=$$SPA^%L1FRM(CITY)
 .S MIKUD=$TR($E(A,195,199)," ","")
 .S ESEK=$TR($E(A,441,449)," ","")
 .S EMAIL=$TR($E(A,505,554)," ","")
 .
 .S ST=I_"\"_ACC_"\"_NAME_"\"_TEL_"\"_ADR_"\"_CITY_"\"
 .S ST=ST_MIKUD_"\"_ESEK_"\"_EMAIL
 .
 .W "<tr>"
 .F J=1:1:$L(ST,"\") D
 ..S B=$P(ST,"\",J)
 ..I $TR(B," ","")="" S B="&nbsp;"
 ..E  I B'?."-"1N.N.".".N S B=$$H2U^%L1FRM(B)
 ..W "<td "
 .. I J=1 W "style=""background-color:lightyellow"" "
 .. W ">&nbsp;"_B_"&nbsp;</td>"
 .W "</tr>",!
 ;
 W "</table>",!
 ;
 W "<br><br>",!
 ;
 D DIVBUT
 ;
END Q
 ;
 ;
DIVBUT ;
 W "<div id=""divbut"">"
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
    D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("PRINT"),"Print()","color:black",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   ;
   I '$$IND D
   .W "<td>"
   . D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,160")
   .W "</td>"
   .W "<td>&nbsp;</td>"
   ;
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
REG(STAM) ;
 Q $G(RG)
 ;
IND(STAM) ;
 Q $G(%ARG("IND"))
 ;
FL(DIR,DT,REG) ;
 N COD ;;S COD="HL"_REG_"-"_$ZD(DT,"YYMMDD")
 S COD="HESHINDAT"
 N FILE S FILE=DIR_COD
 Q FILE
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
