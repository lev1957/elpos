W4LHBG ; [ 28.06.22 08:37 ] [ 11.05.22 12:59 ] [ 11.12.17 18:31 ] 
 D KILL^%W1PRM("PRINT")
 D KILL^%W1PRM("MKRYD")
 ;
 W "<div align=""center"">",!
 W "<br><br><br>",!
 W "<table border=""0"" style=""padding:15px;border:ridge;2px"" dir="""_$$^%W1DIR_""">",!
  D LINE
  W "<tr>"
  W "   <td "_$$INV^%W1ALIGN_" style=""width:50%;font-weight:bold;text-align:center"">"_$$^%W1DICT("TODATE")_" : </td>",!
  W "   <td id=""todate"" dir=""LTR"" "_$$^%W1ALIGN_">" D ^%W1DAT("DAT") W "</td>",!
  W "</tr>",!
 ;
 W "<tr><td colspan=""2"">&nbsp;</td></tr>",!
 ;
 W "<tr align=""center"">",!
 W " <td><select id=""selopt"">",!
 W "      <option>"_$$^%W1DICT("NEWINVOICESISSUE")_"</option>",!
 W "      <option>"_$$^%W1DICT("PRINTINVOICESCOPY")_"</option>",!
 W "     </select>",!
 W " </td>",!
 W " <td "_$$INV^%W1ALIGN_" ><select id=""selprn"">",!
 W "      <option value=""1"">"_$$^%W1DICT("PRINT2BIG")_"</option>",!
 W "      <option value=""2"">"_$$^%W1DICT("CSRPRINT")_"</option>",!
 W "     </select>",!
 W " </td>",!
 W "</tr>"
 ;
 W "<tr><td>&nbsp;</td></tr>",!
 ;
 W "<tr><td colspan=""2"">"
  W "<table width=""100%"">",!
   W "<tr>"
    W "<td>"
     W $$^%W1DICT("MESUGL")_" "
    W "</td>"
    W "<td>"
     D SELGROUP("mesugl")
    W "</td>"
    W "<td>"
      W $$^%W1DICT("ADSUGL")_" "
    W "</td>"
    W "<td>"
     D SELGROUP("adsugl")
    W "</td>"
  W "</tr>",! 
  ;
  W "<tr><td>"
    W $$^%W1DICT("MELKH")_" "
   W "</td>"
   W "<td>" 
    W "<input type=""text"" id=""melkh"" size=""10"" > "
    D ^W4BUTTON("findf","FIND","FindCust('melkh')","color:blue")
   W "</td>",!
   W "<td>"
    W $$^%W1DICT("ADLKH")_" "
   W "</td>"
   W "<td>"
    W "<input type=""text"" id=""adlkh"" size=""10"" > "
    D ^W4BUTTON("findu","FIND","FindCust('adlkh')","color:blue")
   W "</td>",!
  W "</tr></table></td>",!
 W "</tr>",!
 ;
 W "<tr><td>&nbsp;</td></tr>",!
 ;
 D
 .W "<tr ><td colspan=""2"" style=""border-top:ridge 2px""></td></tr>",!
 ;
 W "<tr>"
 W " <td align=""center"">",!
  D ROUNDBUT^%W1JS("newinvoices",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")
 W "  </td>",!
 W " <td align=""center"" >",!
  D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
 W " </td>",!
 W "</tr>",!
 ;
 D LINE
 W "</table>",!
 W "</div>",!
 ;
TD W "<td width=""30%"">"
 Q
 ;
LINE ;
 W "<tr><td></td><td></td></tr>",!
 Q
 ;
CHKDAT(PRM) ;
 N LKH,DAT D ^W4IN
 S DATF=$P(PRM,";",2)
 S P1LHBS=$P(PRM,";",3)
 S P1LHBM=$P(PRM,";",4)
 S DF=$$^%L1DC(DATF,3)
 ;
 I DF>P1DZ Q "INVOICEISSUENOTLATER;"_$ZD(P1DZ,"DD.MM.YY")
 ;
 I DF=P1DZ,'$D(^Z(P1DZ)),'$G(P1LHBS),'$G(P1LHBM) Q "AFTERZONLY;"_DATF
 ;
 Q 1
 ;
CRTMP(DAT) ;
 N N,DF,LK,HZ
 S DF=$$^%L1DC(DAT,3)
 K @$$^W4MAIN("TMPHSB")
 ;
 S LK="" F  S LK=$O(@$$^W4GL("P1HL2")@(LK)) Q:LK=""  D
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1HL2")@(LK,HZ)) Q:HZ=""  D  Q:$D(@$$^W4MAIN("TMPHSB")@(LK))
 ..I $G(^(HZ))'>DF D SETTMP(LK)
 ;
 S LK="" F  S LK=$O(@$$^W4GL("P1HL3")@(LK)) Q:LK=""  D
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1HL3")@(LK,HZ)) Q:HZ=""  D  Q:$D(@$$^W4MAIN("TMPHSB")@(LK))
 ..I $G(^(HZ))'>DF,'$D(@$$^W4GL("P1HL1")@(LK,HZ,1,"HSB")) D SETTMP(LK)
 ;
 N FIRST
 S FIRST=$O(@$$^W4MAIN("TMPHSB")@(""))
 I FIRST="" S FIRST=" "
 Q FIRST
 ;
 ;
SETTMP(LK) ;
 N LLK S LLK=LK
 I $G(@$$^W4GL("P1EZL")@(LK)) S LLK=$G(^(LK))
 I '$$RNG(LLK) Q
 S @$$^W4MAIN("TMPHSB")@(LLK)=""
 Q
 ;
CRTMPC(DAT) ;
 N N,DF,LK,HZ
 S DF=$$^%L1DC(DAT,3)
 K @$$^W4MAIN("TMPHSB")
 S LK="" F  S LK=$O(@$$^W4GL("P1LHB")@(LK)) Q:LK=""  D
 .I '$$RNG(LK) Q
 .S HB="" F  S HB=$O(@$$^W4GL("P1LHB")@(LK,HB)) Q:HB=""  D
 ..I $P($G(^(HB)),"\",8)=DF D
 ...S @$$^W4MAIN("TMPHSB")@(HB)=LK_";"_DF
 ;
 ;
 N FIRST
 S FIRST=$O(@$$^W4MAIN("TMPHSB")@(""))
 I FIRST="" S FIRST=" "
 E  S FIRST=FIRST_";"_LK_";"_DF
 Q FIRST
 ;
 ;
GETNEXT(LK) ;--- NEXT INVOICE
 N A,DAT,GR S DAT="",GR=""
 ;
 I LK[";" D
 .S DAT=$P(LK,";",2)
 .S GR=$P(LK,";",3)
 .S LK=$P(LK,";")
 ;
 S A=""
 ;
 I $$HBNOW^W4L(LK)=1,DAT D  I A'="" Q A
 .N N,P1HL2,P1HL3,DF,OK
 .S DF=$$^%L1DC(DAT,3)
 .S OK=0
 .
 .I GR=1.5 D  Q  ; --- HADPASAT HESHBONIT BODEDET LE COL AZMANA
 ..S N="" F  S N=$O(@$$^W4MAIN("VRM")@(N)) Q:N=""  D  Q:OK
 ...I $G(^(N))'>DF S OK=1,A=LK_";1;1" K ^(N)
 .
 .S P1HL2=$$^W4GL("P1HL2")
 .S P1HL3=$$^W4GL("P1HL3")
 .
 .S N="" F  S N=$O(@P1HL2@(LK,N)) Q:N=""  D  Q:OK
 ..I GR,$D(@P1HL2@(LK,N,"WAS")) Q
 ..I $G(@P1HL2@(LK,N))'>DF D
 ...I $$ITRA^W4HZMST(N)>.05!($$ITRA^W4HZMST(N)<-.05),'$$^W4CLOSE(N) Q
 ...I '$$^W4CLOSE(N) D SETCLOSE^W4HZMST(N)
 ...S OK=1,@P1HL2@(LK,N,"WAS")=$H
 .
 .I 'OK S N="" F  S N=$O(@P1HL3@(LK,N)) Q:N=""  D  Q:OK
 ..I GR,$D(@P1HL3@(LK,N,"WAS")) Q
 ..I $G(@P1HL3@(LK,N))'>DF S OK=1,@P1HL3@(LK,N,"WAS")=$H
 .
 .I OK S A=LK_";1"
 ;
NXTLK ;
 S A=$O(@$$^W4MAIN("TMPHSB")@(LK))
 I A="" S A="<PUSTO>" Q A
 N LKN S LKN=A
 ;
 N QNORD S QNORD=$$GETP^%W1PRM("QNHBORD")
 I '$$ORDCONT^W4L(LK) S QNORD=0
 Q A_";"_QNORD
 ;
 ;
GETNEXTC(NOM) ;-- NEXT COPY
 N A
 S A=$O(@$$^W4MAIN("TMPHSB")@(NOM))
 N LKH S LKH=$G(^(NOM))
 N QNORD S QNORD=$$QNHBORD(LKH_";"_NOM)
 I '$$ORDCONT^W4L(LKH) S QNORD=0
 I A="" S A=" "
 E  S A=A_";"_LKH_";"_QNORD
 Q A
 ;
QNHBORD(PRM) ;
 Q $$QNHBORD^W4LHBNEW(PRM)
 ;
SELGROUP(ID) ; 
 W "<select id="""_ID_""">",!
  W "<option value=""ALL""> --- "_$$^%W1DICT("ALL")_" --- </option>",! 
  N N S N=0 F  S N=$O(@$$^W4GL("SUGL")@(N)) Q:N=""  D
  .W "<option value="""_N_""">"_N_" "_$$H2U^%L1FRM($G(^(N)))_"</option>",! 
 W "</select>",!
 Q 
 ;
SVPRM(PRM) ; 
 N MESUGL,ADSUGL,MELKH,ADLKH
 S MESUGL=$P(PRM,";")
 S ADSUGL=$P(PRM,";",2)
 S MELKH=$P(PRM,";",3)
 S ADLKH=$P(PRM,";",4)
 D PUT^%W1PRM("LHBGMESUGL",MESUGL)
 D PUT^%W1PRM("LHBGADSUGL",ADSUGL)
 D PUT^%W1PRM("LHBGMELKH",MELKH)
 D PUT^%W1PRM("LHBGADLKH",ADLKH)
 Q 1
 ;
CLEARPRM ; 
 D KILL^%W1PRM("LHBGMESUGL")
 D KILL^%W1PRM("LHBGADSUGL")
 D KILL^%W1PRM("LHBGMELKH")
 D KILL^%W1PRM("LHBGADLKH")
 Q
 ;
RNG(LKN) ; 
 I $$GETP^%W1PRM("LHBGMELKH"),LKN<$$GETP^%W1PRM("LHBGMELKH") Q 0
 I $$GETP^%W1PRM("LHBGADLKH"),LKN>$$GETP^%W1PRM("LHBGADLKH") Q 0
 N SUGLN S SUGLN=$$SUGL^W4L(LKN)
 I $$GETP^%W1PRM("LHBGMESUGL"),SUGLN<$$GETP^%W1PRM("LHBGMESUGL") Q 0
 I $$GETP^%W1PRM("LHBGADSUGL"),SUGLN>$$GETP^%W1PRM("LHBGADSUGL") Q 0
 Q 1 
 ;
VLDDAT(DAT) ; 
 I $$^%L1DC(DAT,3)-$H>31 Q "DATETOOLONG" 
 Q 1 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
