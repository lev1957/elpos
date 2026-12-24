W4HSVHZG(DT1,DT2) ;  [ 22.12.25 07:38 ] [ 15.12.25 03:45 ] [ 11.02.25 05:09 ] 
 ;---------------------- HAZAGAT MANA ------------------
 ;
 N (JB,%ARG,%REM,DT1,DT2)
 N DT,DAT1,DAT
 D ^%L1TS
 ;
 S (MEDAT,%ARG("MEDAT"))=$$^%L1DC(DT1,1)
 S (ADDAT,%ARG("ADDAT"))=$$^%L1DC(DT2,1)
 ;
 S TMPREP1=$$^W4MAIN("TMPREP1")
 S TMPREP2=$$^W4MAIN("TMPREP2")
 ;
 I $D(@TMPREP1)>9 K @$$^W4MAIN("TMPS111") M @$$^W4MAIN("TMPS111")=@TMPREP1 K @TMPREP1 
 I $D(@TMPREP2)>9 K @$$^W4MAIN("S222") M @$$^W4MAIN("S222")=@TMPREP2 K @TMPREP2
 ;
 I $$SBM D
 .N IND
 .S IND=$G(%ARG("SBM"))
 .N HSVGLA S HSVGLA=$$^W4HSVGLA($$REG)
 .S A=$G(@HSVGLA@(IND))
 .S DT1=$P(A,"\")
 .S DT2=$P(A,"\",2)
 .K @$$^W4MAIN("TMPS111")
 .K @$$^W4MAIN("S222")
 .M @$$^W4MAIN("TMPS111")=@HSVGLA@(IND,"ER")
 .M @$$^W4MAIN("S222")=@HSVGLA@(IND,"OK")
 ;
 S DT=DT2
 S DAT1=$$^%L1DC(DT1,1)
 S DAT2=$$^%L1DC(DT2,1)
 ;
 I $D(@$$^W4MAIN("TMPS111")) D ERRPROT
 ;
 I '$D(@$$^W4MAIN("S222"))  K @$$^W4MAIN("TMPS111") G END
 ;
 D MNREP(MEDAT,ADDAT)
 ;
 W "<br>",!
 I $$SBM D
 .N FLHSV S FLHSV=$$FL^W4HSVHV($$DIRWEB^%W1FREPX,DT2,$$REG)
 .W "<a href="""_FLHSV_".zip"">"_FLHSV_".zip</a>",!
 .
 .I $$REG=2&$$NEWHSV^W4PRM D
 ..N FLHSVPRM S FLHSVPRM=$P(FLHSV,"/",1,$L(FLHSV,"/")-1)_"/MOVEINPRM"
 ..W "<a href="""_FLHSVPRM_".zip"">"_FLHSVPRM_".zip</a>",!
 .
 .I $$REG=3 D
 ..N FLHSVPRM S FLHSVPRM=$P(FLHSV,"/",1,$L(FLHSV,"/")-1)_"/IMOVEINPRM"
 ..W "<a href="""_FLHSVPRM_".zip"">"_FLHSVPRM_".zip</a>",!
 .
 .W "<br>",!
 W "<br>",!
 ;
 W "<span class=""hd"">"_$$^%W1DICT("RECORDSLISTFORHASHAVSHEVET",DAT1_"<>"_DAT2)_"</span>",!
 W "<br>",!
 W ""
 W "<br>",!
 ;
 I $$REG=3 D ^W4HSVPZG(DT1,DT2) G END ; --- ITEMS
 ;
 I $$^W4HSV90 D ^W4HSVHZ9 G TOT
 D DIVEX
 ;
 I $$SBM D CHKOPT
 ;
 W "<table id=""TblHsv"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""0"">",!
 W "<tr>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("dxey")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("drepz beq")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("dpey`x `zknq`")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("dzknq` jix`z")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("oerxtl jix`z")_"&nbsp;</th>"
  W " <th width=""15%"">&nbsp;"_$$H2U^%L1FRM("mihxt")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("1 daeg oeayg")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("2 daeg oeayg")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("1 zekf oeayg")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("2 zekf oeayg")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("1 daeg mekq")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("2 daeg mekq")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("1 zekf mekq")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("2 zekf mekq")_"&nbsp;</th>"
  I $$NEWHSV^W4PRM D
  .W " <th>&nbsp;"_$$H2U^%L1FRM("d`vwd xtqn")_"&nbsp;</th>"
 W "</tr>",!
 ;
 N I F I=1:1 Q:'$D(@$$^W4MAIN("S222")@(I))  D
 .D FRMST(I)
 .N NOM,HR S NOM=$$SPA^%L1FRM($P(ST,"\",3))
 .S HR=$P(ST,"\",6) 
 .
 .I $$HR(HR)="",$G(%ARG("CHKOPT"))'="",$G(%ARG("CHKOPT"))'[1 Q
 .I $$HR(HR)="HB",$G(%ARG("CHKOPT"))'="",$G(%ARG("CHKOPT"))'[2 Q
 .I $$HR(HR)="TZ",$G(%ARG("CHKOPT"))'="",$G(%ARG("CHKOPT"))'[3 Q
 .I $$HR(HR)="CB",$G(%ARG("CHKOPT"))'="",$G(%ARG("CHKOPT"))'[4 Q
 .
 .I SH1,HH1'?.P S SUM(HH1,"H")=$G(SUM(HH1,"H"))+SH1
 .I SH2,HH2'?.P S SUM(HH2,"H")=$G(SUM(HH2,"H"))+SH2
 .I SZ1,HZ1'?.P S SUM(HZ1,"Z")=$G(SUM(HZ1,"Z"))+SZ1
 .I SZ2,HZ2'?.P S SUM(HZ2,"Z")=$G(SUM(HZ2,"Z"))+SZ2
 .
 .W "<tr "
 .D 
 .. I $$HR(HR)="CB" D  Q
 ... N LK S LK=$G(@$$^W4GL("KLIN")@("CB",+NOM)) Q:LK=""
 ... W $$POINTER(I)_";ShowReceipt('"_+NOM_"','"_LK_"','ifr')"" "
 .. 
 .. I $$HR(HR)="HB" D  Q
 ... N LK S LK=$G(@$$^W4GL("KLIN")@("H",+NOM)) Q:LK=""
 ... W $$POINTER(I)
 ... I LK["+" W "ShowInvoice('"_+NOM_"','"_$P(LK,"+")_"','ifr',this)"" " Q
 ... W "ShowArmInvoice('"_NOM_"','"_LK_"','ifr','',0,this)"" "
 ..
 .. I $$HR(HR)="TZ" D  Q
 ... N LK S LK=$G(@$$^W4GL("KLIN")@("TZ",+NOM)) Q:LK=""
 ... W $$POINTER(I)
 ... I LK["+" W "ShowInvoice('"_+NOM_"','"_$P(LK,"+")_"','ifr',this)"" " Q
 ... W "ShowArmInvoice('"_+NOM_"','"_LK_"','ifr','1',0,this)"" "
 .W ">"
 .F J=1:1:$L(ST,"\") D
 ..S B=$P(ST,"\",J)
 ..I $TR(B," ","")="" S B="&nbsp;"
 ..E  I B'?."-"1N.N.".".N S B=$$H2U^%L1FRM(B)
 ..W "<td>&nbsp;"_B_"&nbsp;</td>"
 .W "</tr>",!
 W "</table>",!
 ;
TOT ;
 W "<br>",!
 ;
 W "<table id=""TblTot"" dir="""_$$^%W1DIR_""" style=""width:50%"" border=""0"" cellspacing=""0"" cellpadding=""0"">",!
 S SUMH=0,SUMZ=0
 S N="" F  S N=$O(SUM(N)) Q:N=""  D
 .W "<tr>"
 .W " <td>&nbsp;"_$$H2U^%L1FRM("daeg k""dq")_"&nbsp;</td>"
 .W " <td>&nbsp;"_$J($$H2U^%L1FRM(N),8)_"&nbsp;</td>"
 .W " <td>&nbsp;"_$J($G(SUM(N,"H")),9,2)_"&nbsp;</td>"
 .W " <td style=""width:15%"">&nbsp;</td>",!
 .W " <td>&nbsp;"_$$H2U^%L1FRM("zekf k""dq ")_"&nbsp;</td>"
 .W " <td>&nbsp;"_$J($$H2U^%L1FRM(N),8)_"&nbsp;</td>"
 .W " <td>&nbsp;"_$J($G(SUM(N,"Z")),9,2)_"&nbsp;</td>"
 .W "</tr>",!
 .S SUMH=SUMH+$G(SUM(N,"H"))
 .S SUMZ=SUMZ+$G(SUM(N,"Z"))
 ;
 W " <tr style=""font-weight:bold"">"
 W "  <td>&nbsp;"_$$H2U^%L1FRM("daeg k""dq")_"&nbsp;</td>"
 W "  <td>&nbsp;</td>"
 W "  <td>&nbsp;"_$J(SUMH,9,2)_"&nbsp;</td>"
 W "  <td>&nbsp;</td>",!
 W "  <td>&nbsp;"_$$H2U^%L1FRM("zekf k""dq")_"&nbsp;</td>"
 W "  <td>&nbsp;</td>"
 W "  <td>&nbsp;"_$J(SUMZ,9,2)_"&nbsp;</td>"
 W " </tr>",!
 W "</table>",!
 W "<br><br>",!
 ;
 D DIVBUT
 ;
END Q
 ;
 ;
FRMST(I) ;
 N A I '$D(TSS) D ^%L1TS
 S A=$TR($G(^(I)),TSS,TS0)
 ;
 I '$$NEWHSV^W4PRM D
 .S HH1=$E(A,51,58) S:HH1="" HH1="&nbsp;"
 .S HH2=$E(A,59,66) S:HH2="" HH2="&nbsp;"
 .S HZ1=$E(A,67,74) S:HZ1="" HZ1="&nbsp;"
 .S HZ2=$E(A,75,82) S:HZ2="" HZ2="&nbsp;"
 .S SH1=$TR($E(A,83,94)," ","")
 .S SH2=$TR($E(A,95,106)," ","")
 .S SZ1=$TR($E(A,107,118)," ","")
 .S SZ2=$TR($E(A,119,130)," ","")
 .S ST=I_"\"_$E(A,1,3)_"\"_$E(A,4,8)_"\"_$E(A,9,14)_"\"_$E(A,20,25)_"\"
 .S ST=ST_$E(A,29,50)_"\"_HH1_"\"_HH2_"\"_HZ1_"\"_HZ2_"\"
 .S ST=ST_$J(SH1,8,2)_"\"_$J(SH2,8,2)_"\"_$J(SZ1,8,2)_"\"_$J(SZ2,8,2)
 ;
 I $$NEWHSV^W4PRM D
 .S HH1=$E(A,97,111) S:HH1="" HH1="&nbsp;"
 .S HH2=$E(A,112,126) S:HH2="" HH2="&nbsp;"
 .S HZ1=$E(A,127,141) S:HZ1="" HZ1="&nbsp;"
 .S HZ2=$E(A,142,156) S:HZ2="" HZ2="&nbsp;"
 .S SH1=$$RKV(A,157,168)
 .S SH2=$$RKV(A,169,180)
 .S SZ1=$$RKV(A,181,192)
 .S SZ2=$$RKV(A,193,204)
 .S HBMAS=$$RKV(A,234,242)
 .I 'HBMAS S HBMAS=""
 .S ST=I_"\"_$E(A,1,3)_"\"_$$RKV(A,4,12)_"\"_$$RKV(A,22,31)_"\"_$$RKV(A,32,41)
 .S ST=ST_"\"_$$RKV(A,47,96)_"\"_HH1_"\"_HH2_"\"_HZ1_"\"_HZ2
 .S ST=ST_"\"_$J(SH1,8,2)_"\"_$J(SH2,8,2)_"\"_$J(SZ1,8,2)_"\"_$J(SZ2,8,2)
 .S ST=ST_"\"_HBMAS
 ;
 Q  ;
 ;
 ;
SBM(STAM) ;
 I $G(%ARG("SBM")) Q 1
 Q 0
 ;
ERRPROT ;
 N A
 W "<span class=""hd"">"_$$^%W1DICT("ERRORSPROTOCOL")_"</span>",!
 W "<br>"
 W "<table dir="""_$$^%W1DIR_""">",!
 N I F I=1:1 Q:'$D(@$$^W4MAIN("TMPS111")@(I))  D
 .S A=$G(^(I))
 .W "<tr>"
 .W " <td>"
 . W $$H2U^%L1FRM(A)
 .W " </td>"
 .W "</tr>",!
 W "</table>",!
 Q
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
   I '$$SBM D
   .W "<td>"
   . D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
   .W "</td>"
   .W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
REG(STAM) ;
 Q $$^W4HSVREG
 ;
HR(HR) ;
 S HR=$TR(HR,TSS,TS0)
 S HR=$TR(HR,TS1,TS0)
 I HR["dlaw" Q "CB"
 I HR["iekif" Q "TZ"
 I HR["zipeayg" Q "HB"
 Q ""
 ;
POINTER(I) ;
 Q "style=""cursor:pointer"" onClick=""Border('"_I_"');"
 ;
 ;
DIVEX ;
 N HD S HD="dxey*drepz beq*dpey`x `zknq`*dzknq` jix`z*oerxtl jix`z*mihxt*"
 S HD=HD_"1 daeg oeayg*2 daeg oeayg*1 zekf oeayg*2 zekf oeayg*"
 S HD=HD_"1 daeg mekq*2 daeg mekq*1 zekf mekq*2 zekf mekq"
 ;;S HD=$$INVD^%L1FRM(HD,"*","*")
 
 N TMPOUT S TMPOUT=$$^%W1GLPRM K @TMPOUT@("GLOUT")
 S @TMPOUT@("GLOUT",1)=HD
 
 N I F I=1:1 Q:'$D(@$$^W4MAIN("S222")@(I))  D
 .D FRMST(I)
 .S @TMPOUT@("GLOUT",I+1)=$TR(ST,"\","*")
 
 S %W1PCEX("NOHD")=""
 S %W1PCEX("NOHD1")=""
 W "<table>",!
  W "<tr>",!
   W "<td>"
   D DIVEXC^%W1PC1("W4HSVHZG","%W1PCEX")
   W "</td>"
   W "<td width=""10%"">&nbsp;</td>"
   W "<td>"
    W "<img id=""findid"" src=""w4find.png"" alt=""Find"" onClick=""BOSearch('','','1')"" style=""cursor:pointer"" />",!
   W "</td>"
 W "</tr>",!
 W "</table>",! 
 Q
 ;
 ;
CHKOPT ;
 W "<table dir="""_$$^%W1DIR_""">",!
  W "<tr>",! 
   W "<td>"
    W $$^%W1DICT("TNKUP")_$$NBSP^%L1FRM(3)
    D CHKINP(1)
   W "</td>"
   W "<td>"
    W $$^%W1DICT("TNHB")_$$NBSP^%L1FRM(3)
    D CHKINP(2)
   W "</td>"
   W "<td>"
    W $$^%W1DICT("TNHBZ")_$$NBSP^%L1FRM(3)
    D CHKINP(3)
   W "</td>"
   W "<td>"
    W $$^%W1DICT("TNCB")_$$NBSP^%L1FRM(3)
    D CHKINP(4)
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
CHKINP(I) ;
 W "<input type=""checkbox"" name=""chkopt"" "_$$CHECKED(I)_" onClick=""ClickOpt('"_I_"')"" />"
 Q
 ;
CHECKED(OPT);
 I $G(%ARG("CHKOPT"))[OPT!($G(%ARG("CHKOPT"))="") Q "checked=""checked"""
 Q ""
 ;
RKV(VL,BG,END) ; 
 S VL=$E(VL,BG,END)
 S VL=$$SPA^%L1FRM(VL)
 Q VL 
 ;
MNREP(MEDAT,ADDAT) ; 
 N TMPREP1,TMPREP2
 S TMPREP1=$$^W4MAIN("TMPREP1") K @TMPREP1
 S TMPREP2=$$^W4MAIN("TMPREP2") K @TMPREP2
 M @TMPREP1=@$$^W4MAIN("TMPS111")
 M @TMPREP2=@$$^W4MAIN("S222")
 
 W "<div id=""manyreps"" align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<table>",!
   W "<tr>",!
    ;
    D
    .N MEDAT1 S MEDAT1=MEDAT
    .I MEDAT=ADDAT,ADDAT S MEDAT1="01."_$P(ADDAT,".",2,3)
    .W "<td "_$$^W4TOUCH_"=""MonthZ('"_MEDAT1_"','"_ADDAT_"')"" style=""border:double 3px brown;cursor:pointer"">"
    . W $$^%W1DICT("MONTHZ")
    .W "</td>"
    ;
    W "<td "_$$^W4TOUCH_"=""DetailReport('"_MEDAT_"','"_ADDAT_"')"" style=""border:double 3px brown;cursor:pointer"">"
     W $$^%W1DICT("DETAILREPORT")
    W "</td>"
   ;
    W "<td "_$$^W4TOUCH_"=""Maazan('"_MEDAT_"','"_ADDAT_"')"" style=""border:double 3px brown;cursor:pointer"">"
     W $$^%W1DICT("INCOMEREPORT")
    W "</td>"
   ;
   W "</tr>",!
  W "</table>",! 
 W "</div>",! 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
