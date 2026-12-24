W4HD ; [ 25.08.26 23:06 ] [ 23.07.26 17:18 ] [ 17.06.26 09:55 ] 
 N FIRSTSUG S FIRSTSUG=""
 ;
 I $$HZM^W4MSL(HZM) D
 .I $G(@$$^W4ORD@(HZM,"MKBN"))'="" S MLZR1=$G(^("MKBN")) Q
 .I $G(MLZR1)="" D
 ..N MLZR S MLZR=$$MKBL^W4HZMST(HZM) Q:'MLZR
 ..S MLZR1=$$^W4NAME(MLZR)
 ;
 N STYLE S STYLE="style=""padding-left:10px;padding-right:10px"
 ;
 I '$$DLVORD D
 .N BRDCLR S BRDCLR=$$BRDCLR^W4BGBODY
 .I BRDCLR="" S BRDCLR="#b54800"
 .S STYLE=STYLE_";border-bottom:1px ridge "_BRDCLR
 ;
 I $$CCWEBR^W4PRM!$$MMCC^W4PRM D
 .S STYLE=STYLE_";"_$$BGHD^W3MSD($$GETP^%W1PRM("MSDR"))
 ;
 S HRAED=$$HRAED(HZM)
 ;
 I $$HZM^W4MSL(HZM) D
 .I $$DELORD^W4DLVORD(HZM) D  Q
 ..S STYLE=STYLE_";color:red"" "
 .I $$NIGHT^W4DLVORD(HZM),'$$TAKEAWAY^W4HZMST(HZM),'$$^W4HZMH(HZM) D  Q
 ..S STYLE=STYLE_";color:orange"" "
 .
 .I $D(FGCOLOR) D  Q
 ..S STYLE=STYLE_";color:"_FGCOLOR_""" "
 ;
 S STYLE=STYLE_""""
 ;
 N WD S WD=100
 ;
 I $$FASTGR,$$FULLHD D
 .W "<table border=""0"" dir="""_$$^%W1DIR_""" width="""_WD_"%"" height=""100%"" "
 .W " cellpadding=""0px"" cellspacing=""0px"" "
 .W ">"
 .W "<tr><td width=""95%"">"
 ;
  W "<table border=""0"" dir="""_$$^%W1DIR_""" width="""_WD_"%"" height=""100%"" "
   W "cellpadding=""0"" cellspacing=""0"" class=""hdord"" "
   W STYLE
  W ">",! 
   D SHOWHEAD
END I '$D(W4ORDVHD) D
 .W "</table>",!
 .
 .I $$FASTGR,$$FULLHD D
 ..W "</td>"
 ..W "<td>"
 .. D ^W4BUTTON("showhd","SHOWFASTGR","ShowHd('0')","height:90%;font-size:"_$$^W3FSZ(12)_";font-weight:bold;background-color:red;color:white;border:ridge 3px white")
 ..W "</td></tr></table>",!
 ;
 Q
 ;
SHOWHEAD ;
 I $$DLVORD D DLVORDHD Q  ;  - FROM ^W4DLVORD
 D SHOWHD
 Q
 ;
SHOWRKV(RKV,PRM,FSZ,ID) ;
 N OU,ST
 I $G(RKV)'="" S OU=$S($G(PRM)="H":$$H2U^%L1FRM(RKV),1:RKV)
 I $G(RKV)="" S OU="&nbsp;"
 ;
 I '$$DLVORD D  Q ST
 .S ST="<span class=""hdordrkv"" "_$S($G(PRM)="E":"dir=""LTR""",1:"")
 .S ST=ST_" style="""
 .I $G(FSZ) S ST=ST_"font-size:"_$$^W3FSZ(FSZ)_";"
 .I $G(SHOWRKVCOLOR)'="" S ST=ST_"color:"_SHOWRKVCOLOR_";"
 .S ST=ST_""" "
 .I $L($G(ID)) S ST=ST_" id="""_ID_""" "
 .S ST=ST_" >"_OU_"</span>"
 ;
 I $$DLVORD D  Q ST
 .S ST="<span style=""font-weight:bold"
 .I $G(FSZ) S ST=ST_";font-size:"_$$^W3FSZ(FSZ)
 .I $G(SHOWRKVCOLOR)'="" S ST=ST_";color:"_SHOWRKVCOLOR
 .S ST=ST_""" "_$S($L($G(ID)):" id="""_ID_""" ",1:"")
 .S ST=ST_" >"_OU_"</span>"
 Q ""
 ;
 ;
DLVCSR(STAM) ;
 I $G(HZM)>0,$$HZM^W4MSL(HZM) Q 1
 I $G(NMB) Q $$^W4MSL(NMB)
 Q $$DLV^W4DLVCSR
 ;
DLVORD(STAM) ;
 I $D(W4ORDHD) Q 1
 Q +$G(%ARG("W4DLVORD"))
 ;
 ;
DLVORDHD ; -- FROM ^W4DLVORD ( ORDERS LIST )
  N FSZ S FSZ=12 I $G(SHORTSHOW) S FSZ=16
  W "<tr "
  W ">" 
   W "<td colspan=""2"">"
    W $$TBLST_"<tr>"
    W "<td width=""35%"">"
     I $G(SHORTSHOW) D
     .I $$COMP^W3PRM D
     ..N COMP S COMP=$$COMP^W4HZMST(HZM)
     ..S NAME=COMP
     ..I $$TAKEAWAY^W4HZMST(HZM)!(COMP?.P) S NAME=$$NAME^W4HZMST(HZM) Q
     W "&nbsp;"_$$SHOWRKV(NMB)_" "
     D
     .N SHOWRKVCOLOR S SHOWRKVCOLOR="brown"
     .W $$SHOWRKV($$H2U^%L1FRM($G(NAME)),"",16)
    W "</td>",!
    ;
    W "<td width="""_$S($$WOLT^W4HZMST(HZM):15,1:38)_"%"">"
     W $$SHOWRKV($$H2U^%L1FRM(ADDRESS),"",FSZ)
    ;
    W "</td>",!
    ;
    I $$WOLT^W4HZMST(HZM) D
    . W " <td width=""27%"" "_$$^%W1ALIGN_" >"
    . W "&nbsp;"_$$^%W1DICT("AUTHNO")_" "
    . D
    .  .N SHOWRKVCOLOR S SHOWRKVCOLOR="brown"
    .  . W $$SHOWRKV($G(HZMLAK),"H",10)
    . W "</td>"
    ; 
    W "<td width=""15%"" "_$$INV^%W1ALIGN_" >&nbsp;&nbsp;"
     W $$^%W1DICT("TO-")_"&nbsp;&nbsp;"_$$SHOWRKV($G(DAT),"",FSZ)
    ;
    N SHAA1 S SHAA1=SHAA
    I $$ADSHAA^W4PRM D
    .N ADSHAA S ADSHAA=$$ADSHAA^W4HZMST(HZM)
    .I ADSHAA'?.P,ADSHAA'="00:00" S SHAA1=SHAA_"-"_ADSHAA
    ; 
    W "&nbsp;&nbsp;"_$$SHOWRKV($G(SHAA1),"",FSZ)_"&nbsp;"
    ;
    I $$DELIS^W4PRM,$G(DAT) D
    . N DT S DT=$$^%L1DC(DAT,3)
    . I $$SHAA^W4HZMST(HZM)<$$SHAAZ^W4PRM S DT=DT-1 
    . N A S A=$G(@$$^W4GL("W4SLPLAN")@(DT,HZM)) Q:A=""
    . N TMEXIT S TMEXIT=$P(A,"\",4)
    . W "<br>",!
    . I TMEXIT'="" W "<span style=""color:red;font-weight:bold"">"_$$^%W1DICT("COURIEREXITTIME",TMEXIT)_"&nbsp;&nbsp;</span>"
   ;
   W "</td>",!  
   ;
   D TDTBLEND
   W "</tr>",!
   ;
   N CMNT S CMNT=$$CMNT^W4HZMST(HZM)
   I $L(CMNT)!$$STAGE^W4HZMST(HZM) D
   .W "<tr><td colspan=""3""  style=""text-align:center"" >" 
   . D SHOWCMNT(CMNT)
   .
   .I $$STAGE^W4HZMST(HZM) D
   .. W "</td><td align=""center"" width="""_$S($$1024^W4WDSCR:16,1:11)_"%"">"
   .. W "<span style=""background-color:brown;color:white;font-size:"_$$^W3FSZ(14)_""" >"
   ..  W "&nbsp;"_$$H2U^%L1FRM($$^W3SHOWTS($$CODTS^W4HZMST(HZM)))_"&nbsp;" 
   .. W "</span>",! 
   .W "</td></tr>",!
   ; 
   I $G(SHORTSHOW) G DLVORDHDE
  ;
  ;---------------- LINE 2
  I $$WOLT^W4HZMST(HZM) D  G DLVORDHDE
  .W "<tr><td style=""color:brown"">"
  . S HRAED=$$SPA^%L1FRM(HRAED)
  . I $E(HRAED)=":" S HRAED=$E(HRAED,2,$L(HRAED))
  . W $$NBSP^%L1FRM(4)_$$SHOWRKV($G(HRAED),"H",18)
  .W "</td>",!
  .W " <td width=""35%"">"_$$^%W1DICT("RECEIVED")_" "_$$SHOWRKV(ZMANK)_"</td>",!
  .W "</tr>",! 
  ;
  ;
  W "<tr>",!
   W "<td>"
    W $$TBLST_"<tr>",!
    N DOTSTYLE S DOTSTYLE="style=""border-top:1px dotted black"" "
    W " <td "_DOTSTYLE_" >"
     W "&nbsp;"_$$^%W1DICT("COMPANYNAME")_" "_$$SHOWRKV($$COMP^W4HZMST(HZM),"H")_"</td>",!
    N PELE1 S PELE1=$TR($G(PELE)," -","")
    N TELB1 S TELB1=$TR($$TELB^W4HZMST(HZM),"- ","")
    I PELE1=$$NMBKSK^W4KIOSKO(),TELB1'=PELE1 S PELE1=TELB1
    W " <td "_DOTSTYLE_" >"_$$^%W1DICT("PELE")_"&nbsp;&nbsp;&nbsp;&nbsp;"_$$SHOWRKV(PELE1)_"</td>",!
    W " <td "_DOTSTYLE_" >"_$$^%W1DICT("RECEIVED")_" "_$$SHOWRKV(ZMANK)_"</td>",!
    W " <td "_DOTSTYLE_" >"_$$^%W1DICT("SOAD")_" &nbsp;"_$$SHOWRKV(SOAD)_"</td>",!
   D TDTBLEND
  W "</tr>"
  ; 
  ;---------------- LINE 3
  D
  .W "<tr>"
   .W "<td>"
   . W $$TBLST_"<tr>"
   . W " <td width=""28%"">&nbsp;"_$$^%W1DICT("RECEIVER")_" "_$$NBSP^%L1FRM(2)
   .  W $$SHOWRKV($G(MLZR1),"H")
   . W "</td>",!
   .
   . W " <td >"
   .  D 
   .  . N MKRDLV S MKRDLV=$$MKRDLV^W4HZMST(HZM) I MKRDLV="" W "&nbsp;" Q
   .  . N SHOWRKVCOLOR S SHOWRKVCOLOR="brown"
   .  . N ASM S ASM=$$HZLAKNOM^W4HZMST(HZM)
   .  . I ASM["PWRLNK:" S ASM="PWRLNK"
   .  . W $$SHOWRKV($$^W3MKR(MKRDLV)_" "_ASM,"H")
   .  .I $$POOLED^W4HZMST(HZM) W " <span style=""color:red;font-weight:bold"">"_$$^%W1DICT("CONCENTRATED")_"</span>"
   . W "</td>",!
   .
   . W " <td >&nbsp;"_$$^%W1DICT("AUTHNO")_" "
   . D
   .  .N SHOWRKVCOLOR S SHOWRKVCOLOR="brown"
   .  . W $$SHOWRKV($G(HZMLAK),"H",10)
   . W "</td>"
   .
   . I '$$DLVWEB^W4DLVCSR D
   . .W " <td>" D PSLTM("grey") W "</td>"
   . .I $$MKRDLV^W4PRM D
   . .. N KIND S KIND=$$KINDORD^W4HZMST(HZM)
   . .. W "<td style=""font-size:"_$$^W3FSZ(16)_";color:brown"">"
   . ..  W $S(KIND=1:$$^%W1DICT("PRIVATE"),1:$$^%W1DICT("BUSINESS"))
   . .. W "</td>" 
   . ;
   . I $$^W4MM D  W "</tr></table></td></tr>",! Q
   .. N A S A=$G(@$$^W4GL("W4LINK")@(HZM))
   .. N MSD,MSDN S MSD=$P(A,"~"),MSDN="" Q:MSD=""
   .. S MSDN=$$MSDN^W3R(MSD)
   .. N ORD S ORD=$P(A,"~",6)
   .. S HRAED=$$H2U^%L1FRM($G(HRAED))_"&nbsp;&nbsp;"_$$^%W1DICT("RESTAURANT")_" : <span style=""color:green"">"_MSDN_"</span>"
   .. S HRAED=$G(HRAED)_" &nbsp;&nbsp;&nbsp;"_$$^%W1DICT("NPP")_" <span style=""color:brown"">"_ORD_"</span>"
   .. W " <td style=""color:brown"">"_HRAED_"</td>",!
   .
   .D TDTBLEND W "</tr>",!
   .
   .N CMNTIN S CMNTIN=$$SPA^%L1FRM($$CMNTIN^W4L($$NMB^W4HZMST(HZM)))
   .I $L($G(HRAED))&(HRAED'=$$SPA^%L1FRM($$CMNT^W4HZMST(HZM)))!$L(CMNTIN) D
   ..W "<tr>"
   .. W " <td colspan=""3"" style=""border-top:dotted 1px"" >"
   ..  W "<table>",! 
   ..   W "<tr>"
   ..     W "<td style=""color:brown"">"
   ..      I $L(HRAED),(HRAED'=$$SPA^%L1FRM($$CMNT^W4HZMST(HZM))) D
   ...      W $$NBSP^%L1FRM(4)_$$SHOWRKV($G(HRAED),"H")
   ..     W "</td>",!
   ..
   ..I CMNTIN'?.P D
   ...     W " <td style=""color:red"">"
   ...       W $$SHOWRKV($G(CMNTIN),"H",14)
   ...     W "</td>"
   ..   W "</tr>",!
   ..  W "</table>",!
   ..W "</tr>",!
  ;
DLVORDHDE ;
  D CHKPAYCA(HZM)
  Q
  ;
TBLST(STAM) ;
 Q "<table width=""100%"" dir="""_$$^%W1DIR_""" "_STYLE_" border=""0"" >"
 ;
TDTBLEND ;
 W "</tr></table></td>"
 Q
 ;
 ;----------------------------------------------------------------------
 ;
SHOWHD ; -- FROM CSR
  I $$^W4SMALL,'$$DLVCSR D HDSMALL Q
  ;
  N WD,WD1 S WD="8%",WD1="5%"
  I $D(W4PAYHD) D HDPAY Q
  ;
  I $$FASTGR,'$$FULLHD,$$GETP^%W1PRM("W4MENU") D SHOWFASTGR Q
  ;
  W "<tr>"
   D SHOWORD(HZM,WD,$S($$DLVCSR:"10%",1:"6%"))
   ;
   I '$$DLVCSR D
   .D SHOWTBL(NMB,WD,WD1)
   .D SHOWMLZ($G(MLZR1),WD1)
   .
   .W "<td colspan=""5"">",!
   . W "<table width=""100%"" cellspacing=""0"" cellpadding=""0"" class=""hdord"">",!
   .  W "<tr>"
   .   W "<td>"_$$^%W1DICT("CSRDATE")_"&nbsp;&nbsp;"_$$SHOWRKV($G(DATK))_"</td>",!
   .   W "<td id=""curtime"" "_$$INV^%W1ALIGN_" style=""font-size:"_$$^W3FSZ(10)_""" ></td>"
   .   W "<td>&nbsp;</td>",!
   .  W "</tr>",!
   . W "</table>",!
   .W "</td>",!
   ;
   I $$DLVCSR D
   .W "<td width=""7%"">"_$S($$COMP^W3PRM:$$^%W1DICT("CUSTCODE"),1:$$^%W1DICT("CUSTOMER"))_"</td>"
   .I '$G(NMB) S NMB=$$NMB^W3HZMST(JB)
   .I '$G(NMB),$G(HZM) S NMB=$$NMB^W4HZMST(HZM)
   .N TEL S TEL="" I $$TELB'=NMB D
   ..S TEL=$$^%W1DICT("TEL")_" "_$$TELB
   .N PRBR S PRBR=0
   .;
   .N FAX S FAX=$$FAX I FAX'?." " D
   ..I FAX'=$$TELB,FAX'=NMB,FAX'=PELE S TEL=TEL_$S(PRBR:" , ",1:"<br>")_$$^%W1DICT("FAX")_" "_FAX
   .
   .I $$ISCR^W4L(NMB),$L($G(NAME)) S NAME=NAME_"*"
   .
   .I '$$COMP^W3PRM D
   ..W "<td colspan=""2"" width=""18%"">"
   .. N LK1 S LK1=NMB_" "_$$H2U^%L1FRM($G(NAME))_" "_TEL
   .. W $$SHOWRKV(LK1,"",$S($L(LK1)>26:10,1:""))
   ..W "</td>",!
   .I $$COMP^W3PRM D
   ..W "<td colspan=""2"" width=""22%"">"_$$SHOWRKV(NMB)_" "_TEL_"</td>",!
   .
   .W "<td width=""6%"">"_$$^%W1DICT("ADDRESS")_"</td>"
   .I $G(ADDRESS)="" S ADDRESS=$$KTV^W3HZMST(JB)
   .I $G(ADDRESS)="",$G(HZM) S ADDRESS=$$KTVM^W4HZMST(HZM)
   .W "<td colspan=""2"" width=""18%"">"_$$SHOWRKV($$H2U^%L1FRM(ADDRESS))_"</td>",!
   .W "<td width=""14%"">"_$$^%W1DICT("TODATE")_"&nbsp;&nbsp;"_$$SHOWRKV($G(DAT))_"</td>",!
   .N SHAA1 S SHAA1=$G(SHAA)
   .
   .I $$ADSHAA^W4PRM D
   ..N ADSHAA S ADSHAA=$$ADSHAA^W3HZMST(JB)
   ..I '$$^W4CLOSE(HZM),ADSHAA!$P(ADSHAA,":",2) D  Q
   ...S SHAA1=SHAA_"-"_ADSHAA
   ..S SHAA1=SHAA1_"-"_$$ADSHAA^W4HZMST(HZM)
   .
   .W "<td width=""15%"">"_$$^%W1DICT("TOTIME")
   . W "&nbsp;&nbsp;"_$$SHOWRKV(SHAA1)
   .W "</td>",!
   ;
  W "</tr>",!
  ;
  ;---------------- LINE 2
  I '$G(SOAD) D
  .N DIAPSD S DIAPSD=$$DIAPSD^W4KB
  .N HZM S HZM=$$GET^%W1PRM("HZM") I $$^W4ISORD(HZM) Q
  .I DIAPSD?1N.N D
  ..S SOAD=DIAPSD
  ..D PUT^W3HZMST(JB,"SOAD",SOAD)
  ..I $$RESTORAN^W4PRM D ^W4RSTRN(1,0,$$NMB^W3HZMST(JB),SOAD)
  ;
  D
  .W "<tr>"
  . N MYDVN S MYDVN=$$^W4MYDVN
  . I '$$DLVCSR D
  . .I $G(SOAD)=""&$$SCANER^W4HZTFR S SOAD=1 D PUT^W3HZMST(JB,"SOAD",SOAD)
  . .D SHOWSOAD($G(SOAD))
  . .W "<td>"_$$^%W1DICT("POSNUMBER")_"</td><td>&nbsp;"_$$SHOWRKV(MYDVN)_"</td>",!
  . .W "<td>"_$$^%W1DICT("CLIENT")_"</td>"
  . .W "<td id=""custid"" colspan=""2"">"
  . .I $$^W4ISCDLK(LKHN),$G(LKHN1)="" S LKHN1=$$LKH^W4L(LKHN)
  . .I $$^W4ISCDLK(LKHN),$$^W4MSL(LKHN) W $$SHOWRKV(LKHN)_" "_$$SHOWRKV(LKHN1,"H")
  . .I $L($G(HRAED)) W " [ "_$$H2U^%L1FRM(HRAED)_" ] "
  . .W "</td>",!
  . .D SHOWZMANK(ZMANK)
  . ;
  . I $$DLVCSR D
  . .S COMPANY=$S($G(HZM)>0:$$COMP^W4HZMST(HZM),1:$$COMP^W3HZMST(JB))
  . .W "<td colspan=""2"">"
  . . I $G(PELE)="" S PELE=$$PELE^W3HZMST(JB)
  . . I $G(PELE)="",$G(HZM) S PELE=$$PELE^W4HZMST(HZM)
  . . N PELE1 S PELE1=PELE
  . . I '$$COMP^W3PRM D
  . .. W $$^%W1DICT("PELE")_"&nbsp;&nbsp;&nbsp;&nbsp;"_$$SHOWRKV(PELE)
  . . I $$COMP^W3PRM D
  . .. W $$^%W1DICT("MAZMIN")_"&nbsp;&nbsp;&nbsp;&nbsp;"
  . .. N MAZMIN S MAZMIN=$$NAME^W3HZMST(JB)
  . .. I MAZMIN?.P,$G(HZM)>0 S MAZMIN=$$MAZMIN^W4HZMST(HZM)
  . .. W $$SHOWRKV($$H2U^%L1FRM(MAZMIN)_" "_PELE)
  . .. I $G(COMPANY)?.P,$L(NAME),$$SPA^%L1FRM(NAME)'=$$SPA^%L1FRM(MAZMIN) S COMPANY=NAME
  . .. I $$ISCR^W4L(NMB),$L($G(COMPANY)) S COMPANY=COMPANY_"*"
  . .W "</td>",!
  . .W "<td>"_$$^%W1DICT("COMPANYNAME")_"</td>"
  . .W "<td>"_$$SHOWRKV($G(COMPANY),"H")_"</td>",!
  . .W "<td>&nbsp;</td>",!
  . .W "<td>"_$$^%W1DICT("RECEIVER")_"</td>"
  . .W "<td colspan=""2"">"_$$SHOWRKV($G(MLZR1),"H")_"</td>",!
  . .I $G(DATK)="" S DATK=$$DATK^W3HZMST(JB)
  . .I $G(DATK)="",$G(HZM) S DATK=$$DATK^W4HZMST(HZM)
  . .W "<td colspan=""1"">"_$$^%W1DICT("CSRDATE")_"&nbsp;&nbsp;"_$$SHOWRKV(DATK)_"</td>",!
  . .W "<td >"_$$^%W1DICT("POSNUMBER")_"&nbsp;&nbsp;"_$$SHOWRKV(MYDVN)_"</td>",!
  .W "</tr>",!
  ;
LINE3 ;
  I $$DLVCSR D
  .W "<tr>"
  .W " <td colspan=""1"">"_$$^%W1DICT("RECEIVED")_"</td>",!
  .I $G(ZMANK)="" S ZMANK=$$DATCB^W3HZMST(JB)
  .I $G(ZMANK)="",$G(HZM) S ZMANK=$$DATCB^W4HZMST(HZM)
  .W " <td dir=""LTR"" "_$$^%W1ALIGN_" colspan=""2"">"_$$SHOWRKV(ZMANK)_"</td>",!
  .N COLSPAN,COLSPAN1 S COLSPAN=2,COLSPAN1=2
  .I $L($G(HRAED))>35 S COLSPAN=3,COLSPAN1=1
  .W " <td colspan="""_COLSPAN_""">"_$$SHOWRKV($G(HRAED),"H",10)_"</td>",!
  .
  .I '$$DLVWEB^W4DLVCSR D
  ..W " <td>"_$$^%W1DICT("AUTHNO")_"</td>"
  ..S HZMLAK=$$HZMLAKMKR(HZM,$G(HZMLAK))
  ..W " <td colspan="""_COLSPAN1_""">"_$$SHOWRKV($G(HZMLAK),"H",10)_"</td>",!
  ..S COLSPAN=1 I $$PSL^W4HZMST(HZM)>0 S COLSPAN=2
  ..W "<td colspan="""_COLSPAN_""">" D PSLTM("lightgrey") W "</td>"
  .
  .S COLSPAN=2
  .I $$DLVWEB^W4DLVCSR S COLSPAN=3
  .I $G(SOAD)="" S SOAD=$$SOAD^W3HZMST(JB)
  .I $G(SOAD)="",$G(HZM) S SOAD=$$SOAD^W4HZMST(HZM)
  .S:'SOAD SOAD=1
  .W " <td colspan="""_COLSPAN_""" >"_$$^%W1DICT("SOAD")_" &nbsp;"
  .W "<span id=""soadid"">"_$$SHOWRKV(SOAD)_"</span>"
  .
  .I $$DLVWEB^W4DLVCSR D
  ..N MRKTO S MRKTO=""
  ..I HZM<1,$$GETP^%W1PRM("MRKTO") D
  ...S MRKTO=$$GETP^%W1PRM("MRKTO") Q:'MRKTO
  ..I HZM>0 S MRKTO=$$MSD^W3HZMST(HZM)
  ..W $$NBSP^%L1FRM(3)_"<span style=""color:lightgreen;font-weight:bold"">"_$$NAME^W3MSD(MRKTO)_"</span>"
  ..I $$GETP^%W1PRM("MSDR0")=8005 W "</td><td colspan=""2"">&nbsp</td>" Q  ; --11/05/22
  ..W "</td><td colspan=""2"">"
  ..W " <span style=""color:lightgreen"">"_$$^%W1DICT("SEARCH3")
  ..W "  <input type=""text"" id=""srcid"" name=""SRCH"" size=""12"" onFocus=""Select('srcid')"" onKeyPress=""KeyPress(this.value)"" />",!
  ..W $$NBSP^%L1FRM(5)
  ..D ROUNDBUT^%W1JS("rbtsubmhip",$$^%W1DICT("SEARCH"),"ClickSrch()",$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_";color:black")
  .
  .W "</td>",!
  .W "</tr>",!
  Q  ;
  ;
  ;
SHOWORD(HZM,WD,WD1) ;
  W "<td "
  I $G(WD) W "width="""_WD_""" "
  W "> "_$$^%W1DICT($S($$^W4TABLET:"ORDER",1:"ORDERNUMBER"))_"</td>"
  N ORDNOM S ORDNOM=HZM
  I $$^W4ISPART(HZM) S ORDNOM=$$ORDNOM^W4ISPART(HZM)
  I ORDNOM<0 S ORDNOM=""
  W "<td "
   I $G(WD1) W "width="""_WD1_""" "
  W ">"_$$SHOWRKV(ORDNOM)_"</td>",!
 Q 
 ; 
SHOWMLZ(MLZ1,WD1)
  I $$^W6 W "<td colspan=""3"">&nbsp;</td>" Q
  ;
  W "<td "
  I $G(WD1) W "width="""_WD1_""" "
  W "> "_$$^W4WAITER_"</td>"
  W "<td "
   I $G(COLSPANMLZ) W " colspan="""_COLSPANMLZ_""" " K COLSPANMLZ
   I '$G(COLSPANMLZ) W " width="""_$S($D(HDPAY):22,1:30)_"%"" "
   W " dir="""_$$^%W1DIR_""" " 
   W ">&nbsp;"_$$SHOWRKV(MLZ1,"H")
   ;
   I $$FASTGR,'$$FULLHD,$G(LKHN),$$^W4ISCDLK(LKHN) D
   .I $G(LKHN1)="" S LKHN1=$$LKH^W4L(LKHN)
   .S SP=27 I $$1024^W4WDSCR S SP=10
   .W $$NBSP^%L1FRM(SP)_$$^%W1DICT("CUSTOMER")_$$NBSP^%L1FRM(3)_$$SHOWRKV(LKHN)_" "_$$SHOWRKV(LKHN1,"H")
   ; 
  W "</td>",!
 Q
 ;
SHOWTBL(NMB,WD,WD1) ;
  I $$^W6 W "<td colspan=""3"">&nbsp</td>" Q
  W "<td "
  I $G(WD1) W "width="""_WD1_""" "
  W ">"_$S($$^W4MSD(NMB):$$^W4DICTBL,1:"")_"</td>"
  D SHOWTBL1(NMB,$G(WD))
  Q
  ;
SHOWTBL1(NMB,WD) 
  N NAMETB S NAMETB=$$NMTBL(NMB)
  W "<td "
   ;;I $$DLVCSR W " colspan=""2"" "
   W " colspan=""2"" "
   I $G(WD) W "width="""_(2*WD)_"%"" "
  W ">&nbsp;"_$$SHOWRKV(NMB)_" &nbsp;"_NAMETB_"</td>",!
 Q
 ;
NMTBL(NMB) ;
  N NAMETB S NAMETB=$$LKH^W4L(NMB)
  I $$ISCR^W4L(NMB) S NAMETB=NAMETB_"*"
  I NAMETB?1N.N." "."ogley" S NAMETB=""
  E  S NAMETB=$$H2U^%L1FRM(NAMETB)_" " ;;"<br>"_$$NBSP^%L1FRM(2+($L(NMB)*2))
  I '$$DLVCSR,$$^W4TABLET'=2 S NAMETB=NAMETB_"<span style=""font-size:"_$$^W3FSZ(9)_"""> [ "_$$H2U^%L1FRM($$^W4NM($$SUGL1^W4L(NMB)))_" ]</span>"
  Q NAMETB
  ;
SHOWZMANK(ZMANK)
  I $G(BR)="" S BR=" "
  S BR=$$NBSP^%L1FRM(3)
  W "<td colspan=""3"" "
  W ">"_$$^%W1DICT("RECEIVED")_BR_$$SHOWRKV(ZMANK)_"</td>",!
 Q
 ;
SHOWSOAD(SOAD)
  N MYDVN S MYDVN=$$^W4MYDVN
  I $$KUPA^W4PLUK(MYDVN)!$$^W6 D  Q
  .W "<td colspan=""2"">&nbsp;</td>"
  ;
  W "<td "
  I $G(WDSOAD) W "width="""_WDSOAD_""" "
  W "> "
  I '$$DLVCSR W $$^%W1DICT("GUESTS")_"</td><td id=""soadid"">&nbsp;"_$$SHOWRKV(SOAD,"E")_"</td>",!
  I $$DLVCSR W $$^%W1DICT("GUESTS")_" "_$$SHOWRKV(SOAD,"E")_"</td>",!
 Q
HDSMALL ;
  I $G(HZM)>0 D
  .W "<tr>"
  .W "<td colspan=""7"" align=""center"">"_$$^%W1DICT("ORDERNUMBER")
  .W " "_$$SHOWRKV(HZM)_"</td>",!
  .W "</tr>",!
  ; 
  W "<tr>"
   W "<td width=""20%""> &nbsp;&nbsp;"
    W $$^%W1DICT("POSNUMBER")_" : "_$$^W4MYDVN
   W "</td>"
   ;
   W "<td width=""12%"">"_$$^W4DICTBL_"</td>"
   W "<td width=""10%"">&nbsp;"_$$SHOWRKV(NMB)_"</td>",!
   ;
   W "<td width=""12%"">"_$$^W4WAITER_"</td>"
   W "<td width=""25%"">"_$$SHOWRKV(MLZR1,"H")_"</td>",!
   W "<td width=""12%"">"_$$^%W1DICT("GUESTS")_"</td>"
   ;
   N SOAD S SOAD="" I '$$DLVORD S SOAD=$$SOAD^W3HZMST(JB)
   I 'SOAD S SOAD=$$SOAD^W4HZMST(HZM)
   W "<td id=""soadid"">&nbsp;"_$$SHOWRKV(SOAD,"E")_"</td>",!
  W "</tr>",!
  ;
  Q 
  ;
  ;
HDPAY ;
  N HDPAY S HDPAY=""
  W "<tr>"
   I $$^W6 D  W "</tr>" Q 
   . W "<td width=""15%"">POS # "_$$SHOWRKV($$^W4MYDVN)_"</td>"
   . D SHOWORD(HZM,WD,$S($$DLVCSR:"10%",1:"6%"))
   . W "<td colspan=""6"">&nbsp;</td>"
   . ;;W "<td style=""color:white"">JB "_$G(JB)_"</td>" ; ***
   ;
   D SHOWORD(HZM,WD,"6%")
   ; 
   D SHOWTBL(NMB,WD,WD1)
   ;
   W " <td>"_$$^%W1DICT("SOAD")_" &nbsp;"_$$SHOWRKV(SOAD)_"</td>",!
   ;
   D SHOWMLZ($G(MLZR1),WD1)
   ;
   D
   .W "<td>"
   .D
   ..N NCAB S NCAB=$$NCAB^W4HZMST(HZM)
   ..W $S(NCAB:$$^%W1DICT("INVRCPT")_" "_$$SHOWRKV(NCAB),1:"")
   .W "</td>",!
   .w "<td>&nbsp;</td>",!
   ;
   W "<td colspan=""2"">",!
    W "<table width=""100%"" cellspacing=""0"" cellpadding=""0"" class=""hdord"">",!
     W "<tr>"
      W "<td>"_$$^%W1DICT("CSRDATE")_"&nbsp;&nbsp;"_$$SHOWRKV($G(DATK))_"</td>",!
      W "<td id=""curtime"" "_$$INV^%W1ALIGN_" style=""font-size:"_$$^W3FSZ(10)_""" ></td>"
      W "<td>&nbsp;</td>",!
      W "<td>"_$$^%W1DICT("POSNUMBER")_$$NBSP^%L1FRM(2)_$$SHOWRKV($$^W4MYDVN)_"</td>",!
     W "</tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!  ; -- 02/11/23
 Q
 ;
 ;
CHKPAYCA(HZM) ;
 I $$CODTS^W4HZMST(HZM)=3,'$$CA^W4HZMST(HZM),$G(@$$^W4ORD@(HZM,"CREDCARD")),$$STAGE^W4HZMST(HZM)'=1 D
 .W "<tr><td colspan=""8"" "
 . W "style=""text-align:center;color:red;font-size:"_$$^W3FSZ(18)_";font-weight:bold"">"
 . W $$^%W1DICT("CREDITPAYMENTFAULT")
 . N OU S OU=$G(@$$^W4ORD@(HZM,"CB","V",1,"STROU"))
 . N STA,STA1 S STA=$E(OU,1,3),STA1=""
 . I STA D
 .. S STA1=$G(@$$^W4GL("KOD")@(+STA))
 .. W "&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("ERROR")_" : "_$$H2U^%L1FRM(STA1)
 .W "</td></tr>",!
 Q
 ;
 ;
PSLTM(COLOR) ;
 N PSL,PSL1 S PSL1=""
 S PSL=$$PSL^W4HZMST(HZM)
 I PSL S PSL1=$$H2U^%L1FRM($G(@$$^W4GL("P1SL")@(PSL)))
 ;
 W $$^%W1DICT("COURIER")_" "_$$SHOWRKV(PSL1)
 I $$REHEV^W4PRM D
 .N REHEV S REHEV=$$REHEV^W4HZMST(HZM) Q:'REHEV
 .W " <span style=""font-size:"_$$^W3FSZ(10-$$1024^W4WDSCR)_";color:"_$G(COLOR)_""">"_$$H2U^%L1FRM($$^W4HZGRHV(HZM))_"</span>"
 ;
 N TM S TM=$$TM^W4HZMST(HZM)
 I TM W "&nbsp;&nbsp;"_$$^%W1DICT("DLVDOC")_" "_$$SHOWRKV(TM)
 Q
 ;
HRAED(HZM) ; 
 I '$$DLVORD,$D(@$$^W4TMPORD)=11!($G(HZM)<1) Q $$CMHD^W3HZMST(JB)
 Q $$HRA^W4HZMST(HZM)
 ;
TELB(STAM) ;
 N TELB S TELB=$$TELB^W3HZMST(JB)
 I '$G(HZM) Q TELB
 I '$$DLVORD,'$$^W4CLOSE(HZM),TELB Q TELB
 Q $$TELB^W4HZMST(HZM)
 ;
PELE(STAM) ;
 N PELE S PELE=$$PELE^W3HZMST(JB)
 I '$G(HZM) Q $S(PELE'?.P:PELE,1:$$PELE^W4L($$NMB^W3HZMST(JB))) 
 I '$$DLVORD,'$$^W4CLOSE(HZM),PELE Q PELE
 S PELE=$$PELE^W4HZMST(HZM)
 Q PELE
 ;
FAX(STAM) ;
 N FAX S FAX=$$FAX^W3HZMST(JB)
 I '$G(HZM) Q FAX
 I '$$DLVORD,'$$^W4CLOSE(HZM),FAX Q FAX
 Q $$FAX^W4HZMST(HZM)
 ;
FASTGRD(STAM)
 Q ($D(@$$^W4GL("W4FASTGR"))>9)
 ;
FASTGR(STAM) ; 
 ;;I $$GRITVW^W4PRM Q 0
 I $$^W4SMALL Q 0  ;; !$$^W4TABLET Q 0 ; -- 15.04.22
 I $$MM^W4PRM Q 0
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 I $$TLMTN^W4L(NMB) Q 0
 I $$^W4DLVNPR(JB) Q 0
 I $$DEP2FAST^W4PRM Q 1
 I '$$EXISTFASTGR Q 0
 I $$UR^W4MENU=1!($$UR^W4MENU=2),'$$DLVCSR!$$GRITMSL^W4PRM,$$FASTGRD Q 1
 Q 0 
 ;
EXISTFASTGR() ;
 N OK S OK=0
 I $D(@$$^W4GL("W4FASTGR"))>9,'$D(@$$^W4GL("W3SUG")) Q 1
 N N S N="" F  S N=$O(@$$^W4GL("W4FASTGR")@(N)) Q:N=""  D
 .I $G(@$$^W4GL("W3SUG")@(N))'=0 S OK=1 Q 
 Q OK
 ;
SHOWFASTGR ; 
 N COLX,COLY,CDKV,SUG1,firstsug
 D COLXY^W4HZTFR 
 N NMB S NMB=$$GETP^%W1PRM("NMB") Q:'NMB
 N SUGS,MSUGS S SUGS=$$SUGS^W4L(NMB)
 N P1DZ S P1DZ=$$^W4DZ
 ;
 N GLOB S GLOB=$$^W4GL("W4FASTGR")
 N CURDEP S CURDEP=$$GETP^%W1PRM("CURDEP")
 I $$DEP2FAST^W4PRM,CURDEP D
 .S GLOB=$$^W4MAIN("TMPFAST")
 .K @GLOB
 .N N S N="" F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
 ..I $$DEPG^W4P(N)'=CURDEP Q
 ..S @GLOB@(N)=$$SUG1^W4P(N)
 .S FIRSTSUG=$O(@GLOB@(""))
 .I FIRSTSUG="" S GLOB=$$^W4GL("W4FASTGR") Q
 ;
 W "<tr dir="""_$$^%W1DIR_""">"
  S CDKV=""
  I $G(@$$^W4PRM@("FSZGR")) S MFUNC="FSZ:"_$G(@$$^W4PRM@("FSZGR"))
  ;
  N I S I=0 F  D  Q:I'<COLX  Q:CDKV=""
  .S CDKV=$O(@GLOB@(CDKV))
  .I CDKV="" S I=I+1,MFUNC(I,"TO")="ToGroups()" Q
  .I $$NOSUG^W3HZTFR(CDKV,+P1DZ) Q
  .I $G(@$$^W4GL("W3SUG")@(CDKV))=3 Q
  .S MSUGS=$P($G(@$$^W4GL("PARSUG")@(SUGS,1)),"\",9)
  .I MSUGS'?.P,("^"_MSUGS_"^")[("^"_SUGS_"^") Q
  .S SUG1=$G(@$$^W4GL("PARSUG")@(CDKV))
  .I $$TMPENG^%W1LNG S SUG1=$$PARSUGL^W4P(CDKV)
  .S I=I+1 Q:I>COLX
  .S MFUNC(I)=$$H2U^%L1FRM(SUG1)
  .S MFUNC(I,"TO")="ToItems('"_CDKV_"')"
  ; 
  N WD S WD="58%"
  D FUNC^W4SHEET(WD)
  ;
  S MFUNC("EXIT")="SHOWFULLHD"
  S MFUNC("EXIT","TO")="ShowHd('1')"
  D EXIT^W4SHEET("6%")
  ;
  W "<td>&nbsp;</td>"
  W "<td>"
   W "<table width=""100%"" border=""0"">",!
    W "<tr>"
     D
     .N WD S WD="15%",WD1="15%"
     .;;I $$1024^W4WDSCR S WD="25%",WD1="25%"
     .D SHOWORD(HZM,WD,WD1)
     .W "<td colspan=""3"" "_$$INV^%W1ALIGN_">"
     . W $$^%W1DICT("RECEIVED")_$$NBSP^%L1FRM(2)_$$SHOWRKV(ZMANK,,11)
     .W "</td>",!
    W "</tr>"
    ; 
    W "<tr>"
     I '$$DLVCSR D
     .D SHOWTBL(NMB)
     .N WDSOAD S WDSOAD="17%"
     .D SHOWSOAD($G(SOAD))
     ;
     I $$DLVCSR D
     .D SHOWTBL1(NMB)
     .N WDSOAD S WDSOAD="12%"
     .D SHOWSOAD($G(SOAD))
    W "</tr>"
    ;
    I '$$DLVCSR D
    .W "<tr>"
    . S COLSPANMLZ=3
    . D SHOWMLZ($G(MLZR1))
    .W "</tr>"
   W "</table>",!
  W "</td>"
  W "</tr>"
  Q 
  ;
FULLHD(STAM) ; 
 Q +$$GETP^%W1PRM("FULLHD") 
 ;
 ;
SHOWCMNT(CMNT) ;
 I $E(CMNT,$L(CMNT)-69,$L(CMNT))'[" " D
 .S CMNT=$E(CMNT,1,69)_" "_$E(CMNT,70,$L(CMNT))
 ;
 W "<span style=""color:red"">"
 ; 
 D  
 .I CMNT'["{" W $$H2U^%L1FRM(CMNT)_"</span>",! Q
 .
 .W $$H2U^%L1FRM($P(CMNT,"{"))_"</span>"
 .
 .D
 ..W "<span style=""color:red;font-size:"_$$^W3FSZ(18)_""">{"
 ..N TX S TX=$P($P(CMNT,"{",2),"}")
 ..N IC S IC="zeev yi`"
 ..N TX1,TX2 I TX[IC W " "_$$H2U^%L1FRM(IC)
 ..N MN S MN="rexi` ldpn"
 ..I TX[MN W " "_$$H2U^%L1FRM(MN)
 ..S TX2=$$RPL^%L1FRM(TX,IC,"")
 ..S TX2=$$RPL^%L1FRM(TX2,MN,"")
 ..I $L(TX2) W "<span style=""color:black;font-size:"_$$^W3FSZ(18)_""">"_$$H2U^%L1FRM(TX2)_"</span>"
 ..W "}</span>",! 
 .
 .W "<span style=""color:red;font-size:"_$$^W3FSZ(12)_""">"
 . W $$H2U^%L1FRM($P(CMNT,"}",2))
 .W "</span>",! 
 Q
 ;
HZMLAKMKR(HZM,HZMLAK) ;
 N MKR,MKR1 S MKR=$G(@$$^W4ORD@(HZM,"MKRDLV")),MKR1=""
 I MKR S MKR1=$$^W3MKR(MKR)_" "_$$HZLAKNOM^W4HZMST(HZM)
 I $L(MKR1) S HZMLAK=HZMLAK_" "_MKR1
 N HZLAKNOM2 S HZLAKNOM2=$$HZLAKNOM2^W4HZMST(HZM)
 I HZLAKNOM2?1N.N S HZMLAK=HZMLAK_" [ "_HZLAKNOM2_" ]"
 Q HZMLAK
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
