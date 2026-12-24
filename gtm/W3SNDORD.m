W3SNDORD ; [ 31.08.08 09:17 ] [ 12.05.08 21:27 ] [ 28.03.08 20:47 ]
 ;-------------------------------------------------------
 N (JB,MEDAT,ADDAT,MSD,%ARG,OKPSW)
 D KILL^%W3DEB("W3SNDORD")
 S MSDR=$G(%ARG("MSDR"))
 S MSD=$G(%ARG("MSD"))
 D PUT^%W3DEB("W3SNDORD","MEDAT=MEDAT & ADDAT=ADDAT & MSD=MSD & OKPSW=OKPSW & ARG=[%ARG")
 I '$G(OKPSW) Q
 S W3ORDLS("JB")=JB
 ;;W "MSD="_MSD_" MSDR="_MSDR
 D GL
 S (SHZ,SHZNOK)=0
 W "<div align=""center"">",!
 W "<br>",!
 W "<table dir="""_$$^%W1DIR_""" class=""vw"" border=1 cellspacing=""0"" width=""100%"" >",!
 W "<tr>",!
 W "<th>"_$$^%W1DICT("ORDERNUMBER")_"</th>"
 W "<th>"_$$^%W1DICT("DATE")_"</th>"
 W "<th>"_$$^%W1DICT("TIME")_"</th>"
 W "<th>"_$$^%W1DICT("RESULT")_"</th>"
 W "<th>"_$$^%W1DICT("FILENAME")_"</th>"
 W "<th>"_$$^%W1DICT("RESTAURANT")_"</th>"
 W "<th>"_$$^%W1DICT("SENDTO")_"</th>"
 W "<th>"_$$^%W1DICT("CREATEDORDER")_"</th>"
 W "<th>"_$$^%W1DICT("KINDOFERROR")_"</th>"
 ;
 S DRC=1
 I $G(%ARG("ORDER")) D  G TOT
 .I '$D(@$$^W4GL("W3ORDSND")@(%ARG("ORDER"))) Q
 .N JB S W3ORDLS=%ARG("ORDER"),JB=W3ORDLS D SHOWORD(%ARG("ORDER"))
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .N JB S W3ORDLS=N,JB=N
 .I $G(MEDAT),$$DT(N)<MEDAT Q
 .I $G(ADDAT),$$DT(N)>ADDAT Q
 .I $$RS,$G(MSD),$$RS'=MSD Q
 .I $$RS,$G(MSDR),'$D(^[$$^W3MAIN]W3MSDR(MSDR,$$RS)) Q
 .D SHOWORD(N)
 ;
TOT W "<tr"
 W " style=""font-size:"_$$^W3FSZ(16)_";background-color:yellow;color:black"""
 W "><td>&nbsp;"
 W $$^%W1DICT("TOTAL")
 W "</td>",!
 W "<td>&nbsp;</td><td>&nbsp;<td/>"
 W "<td>",!
 W $$^%W1DICT("ORDERQN")_"</td><td>"_SHZ
 W "</td>",!
 W "<td style=""color:red"">"_$$^%W1DICT("ORDERNOK")_"</td>"
 W "<td style=""color:red"">",!
 W "&nbsp;"_SHZNOK_"&nbsp;"
 W "</td>",!
 ;
EN W "</table>",!
 W "<br>",!
 ;
 W "<input type=""button"" value="""_$$^%W1DICT("PRINTORDERLIST")_""" onClick=""Print('"_$G(MEDAT)_"','"_$G(ADDAT)_"','"_$G(MSD)_"')"" style=""font-size:"_$$^W3FSZ(16)_""" />",!
 W "</div>",!
 W "<br /><br /><br />",!
 Q
 ;
SHOWORD(N) ;
 S SHZ=SHZ+1
 W "<tr"
 I $$RESCD(N)["NOK" W " style=""background-color:pink""" S SHZNOK=SHZNOK+1
 W ">",!
 W "<td style=""text-align:center;cursor:pointer"" onClick=""ShowOrd("_W3ORDLS("JB")_","_N_",1)"">&nbsp;"_N_"</td>"
 W "<td align=""center"">"_$$DAT(N)_"</td>"
 W "<td align=""center"">"_$$TIM(N)_"</td>"
 W "<td align=""center"">"_$$RES(N)_"</td>"
 W "<td>&nbsp;"_$$FN(N)_"</td>"
 W "<td align=""center"">&nbsp;"_$$REST(N)_"</td>"
 W "<td align=""center"">&nbsp;"_$$SENDTO(N)_"</td>"
 W "<td style=""text-align:center;color:green;font-size:"_$$^W3FSZ(16)_""">&nbsp;"_$$REMORD(N)_"</td>"
 W "<td dir=""LTR"" align=""center"">&nbsp;"_$$ERROR(N)_"</td>"
 W "</tr>",!
 Q
MIN(SHAA) ;
 Q $P(SHAA,":")*60+$P(SHAA,":",2)
 ;
DT(N)
 S GLN=$$GLN(N) I GLN="" Q ""
 Q $P($P($G(@GL@(N)),";"),",")
 ;
TIM(N)
 S GLN=$$GLN(N) I GLN="" Q "&nbsp;"
 Q $$T^%L1TIME($P($P($G(@GL@(N)),";"),",",2))
 ;
DAT(N) N DT
 S DT=$$DT(N) I DT="" Q "&nbsp;"
 Q $$^%L1DC($$DT(N),1)
 ;
RESCD(N)
 N GLN,RES S GLN=$$GLN(N) I GLN="" Q ""
 Q $P(GLN,";",2)
RES(N) ;
 S RES=$$RESCD(N)
 I RES="" Q "&nbsp;"
 I RES="OK" Q "<span style=""color:green;font-size:"_$$^W3FSZ(16)_""">+</span>"
 I RES="NOK" Q "<span style=""color:red;font-size:"_$$^W3FSZ(20)_""">-</span>"
 I RES="NOK1" Q "<span style=""color:blue;font-size:"_$$^W3FSZ(20)_""">-</span>"
 Q "&nbsp;"
 ;
FN(N) S GLN=$$GLN(N) I GLN="" Q "&nbsp;"
 N FN S FN=$P(GLN,";",3)
 I FN="" Q "&nbsp;"
 Q FN
 ;
SENDTO(N) S GLN=$$GLN(N) I GLN="" Q "&nbsp;"
 N SND S SND=$P(GLN,";",4)
 I SND="" Q "&nbsp;"
 Q SND
 ;
REST(N) N RS,RS1 S RS=$$RS(N)
 S RS1="" I RS S RS1=$G(^[$$^W3MAIN]W3MSD(RS))
 I RS1="" Q "&nbsp;"
 Q $$H2U^%L1FRM(RS1)
 ;
RS(N) Q $P($P($P(GLN,";",3),"_",2),".")
 ;
REMORD(N) S GLN=$$GLN(N) I GLN="" Q "&nbsp;"
 I $$RESCD(N)="OK" Q $P(GLN,";",5)
 Q "&nbsp;"
 ;
ERROR(N) N GLN,ER S GLN=$$GLN(N) I GLN="" Q "&nbsp;"
 S ER=""
 I $$RESCD(N)="OK" Q "&nbsp;"
 S ER=$P(GLN,";",5) I ER="" Q "&nbsp;"
 IF ER<0 S ER=$G(^[$$^W3MAIN]W3SNDERR(ER))
 Q ER
 ;
GL ;
 S GL="^[$$^W3MAIN]W3ORDSND"
 Q
GLN(N)
 D GL N GLN S GLN=$G(@GL@(N))
 Q GLN
 ;
SELREST ;
 N I,N,GLMSD
 S GLMSD="^[$$^W3MAIN]W3MSD"
 ;
 W "<select id=""selrest"">",!
 W "<option value=""ALL"">"_$$^%W1DICT("ALLRESTAURANTS")_"</option>",!
 S N="",I=0 F  S N=$O(@GLMSD@(N)) Q:N=""  D
 .I $G(^(N))="" Q
 .W "<option value="""_N_""">"_$$H2U^%L1FRM($G(^(N)))_"</option>",!
 W "</select>",!
 Q
SELRESTR ;
 N I,N,GLMSDR
 S GLMSDR="^[$$^W3MAIN]W3MSDRI"
 ;
 W "<select id=""selrest"">",!
 W "<option value=""ALL"">"_$$^%W1DICT("ALLRESTAURANTS")_"</option>",!
 S N="",I=0 F  S N=$O(@GLMSDR@(N)) Q:N=""  D
 .I $G(^(N))="" Q
 .W "<option value="""_N_""">"_$$H2U^%L1FRM($G(^(N)))_"</option>",!
 W "</select>",!
 Q
