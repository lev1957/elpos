W3MSDDSC(MSD,MSDR) ; [ 19.05.26 15:53 ] [ 30.10.10 08:05 ] [ 25.07.10 11:01 ] 
 S MSD=$G(MSD),MSDR=$G(MSDR)
 N STARG
 ;
 D PUT^%W3DEB("W3MSDDSC","MSD=MSD & %ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 S WD=$S(PR800=1:650,1:760)
 N COUNTRY,%W1LNG
 I $G(MSDR) D
 .S %W1LNG=$$LNG^W3MSDR(MSDR)
 .S COUNTRY=$$COUNTRY^W3MSDR(MSDR)
 .S COLOR=$$COLOR^W3MSDR(MSDR)
 .I %W1LNG="" S %W1LNG="H"
 .I COUNTRY="" S COUNTRY="IS"
 .I COLOR="" S COLOR="RW"
 I '$G(MSDR) D
 .S %W1LNG=$$LNG^W3R(MSD)
 .S COUNTRY=$$COUNTRY^W3R(MSD)
 .S COLOR="RW"
 .I %W1LNG="" S %W1LNG="H"
 .I COUNTRY="" S COUNTRY="IS"
 ;
 W "<br /><br />",!
 W "<div align=""center"" style=""width:760px;background-color:white;color:black"">",!
 W "<br />",!
 W "<span style=""font-size:"_$$^W3FSZ(30)_";color:"_$$FC(COLOR)_"""><i>"_$$H2U^%L1FRM($$MSD^W3R(MSD))_"</i></span>",!
 W "<table dir="""_$$^%W1DIR_""">",!
 W "<tr><td>",!
 W "<span style=""color:black;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ_""">&nbsp;&nbsp;"_$$ADDR(MSD)_"&nbsp;&nbsp;"
 W $$^%W1DICT("TEL")_" : "_$$TEL(MSD)
 I $$FAX^W3R(MSD) W "&nbsp;&nbsp;"_$$^%W1DICT("FAX")_" : "_$$FAX^W3R(MSD)
 W "</span>"
 W "</td></tr>",!
 W "<tr><td align=""center"">"
 W "<br />",!
 W "<img src="""_$$PICTURE(MSD)_""" style=""width:400;height:200;border-width:1px"" />",!
 W "</td></tr>",!
 W "</table>",!
 W "<br>",!
 ;
 W "<table width=""650px"" style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_""" cellpadding=""2"" cellspacing=""0"" border=0 dir="""_$$^%W1DIR_""">",!
 D SHOWREST(MSD)
 W "</table>,",!
 W "</div>",!
 W "<br /><br />",!
 ;;W "</form>",!
 ;;K ^[$$^W3MAIN]TMP(JB)
 Q
 ;
TOMSD(MSD) ;
 Q "ToMenu('"_MSD_"')"
 ;
SHOWTXT(TXT)
 S TXT=$$H2U^%L1FRM(TXT)
 W $$RPL^%L1FRM(TXT,"_","<br>"),!
 Q
SHOWREST(MSD) ;
 Q:'$G(MSD)
 D GL Q:'$D(@GL@(MSD))
 S:'$D(%W1LNG) %W1LNG="H"
 W !
 D HEAD("ABOUTUS")
 W "<tr><td style=""font-size:"_$$^W3FSZ(14)_""">",!
 D SHOWTXT($$DESCR^W3R(MSD))
 W "</td></tr>",!
 D HEAD("MSG&SALES")
 W "<tr><td style=""font-size:"_$$^W3FSZ(14)_""">",!
 D SHOWTXT($$MSG^W3R(MSD))
 W "</td></tr>",!
 D HEAD("WORKTIME")
 W "<tr><td>",!
 N W3MSDDSC S W3MSDDSC=""
 D RUNTIME(MSD)
 W "</td></tr>",!
 D HEAD("KITCHENKIND")
 W "<tr>"
 W "<td style=""color:black"">&nbsp;"_$$KKIND(MSD)_"<br />"
 W "<b style=""color:"_$$FC(COLOR)_""">&nbsp;"_$$KASHER(MSD)_"</b>"
 W "</td></tr>",!
 D HEAD("AVERAGEPRICE")
 W "<tr>"
 W "<td>"_$$PRICE^W3R(MSD)_" "_$$H2U^%L1FRM($$MTB^W3CNTRY(COUNTRY))_"</td>"
 W "</tr>",!
 D HEAD("CONDITIONS")
 N GL S GL="^[$$^W3MAIN]W3COND"
 W "<tr><td>",!
 W "<table width=""40%"">"
 N N S N="",I=-1 F  S N=$O(@GL@(N)) Q:N=""  D
 .N A S A=$$SPA^%L1FRM($G(@GL@(N,%W1LNG))),I=I+1
 .I $$COND^W3R(MSD)[A D
 ..W "<tr height=""20px"" style=""width:30%;font-size:"_$$^W3FSZ_"""><td>"_$$H2U^%L1FRM(A)_"</td>",!
 ..W "<td><img src="""_$$FUNC^%LCASE($G(@GL@(N)))_""">"
 ..W "</td></tr>",!
 W "</table></td></tr>",!
 W !
 Q
 ;
ADDR(MSD,WEB) ;
 Q $$ADDR^W3MSD(MSD)
 ;
RUNTIME(MSD) ;
 D RUNTIME^W3MSD(MSD)
 Q
 ;
TEL(MSD) ;
 I $G(MSD)="" Q ""
 Q $$TEL^W3R(MSD)
 ;
PICTURE(MSD) ;
 Q $$PIC^W3R(MSD)
 ;
SITE(MSD)
 I $G(MSD)="" Q ""
 N SITE S SITE=$$SITE^W3R(MSD)
 S SITE=$$FUNC^%LCASE(SITE)
 I SITE'["http",SITE'["www." S SITE="https://www."_SITE Q SITE
 I SITE'["http" S SITE="https://"_SITE Q SITE
 Q "&nbsp;"
 ;
KKIND(MSD) ;
 N KK S KK=$$KKIND^W3R(MSD)
 I KK="" Q "&nbsp;"
 S KK=$$RPL^%L1FRM(KK,";"," ,")
 Q $$H2U^%L1FRM(KK)
 ;
KASHER(MSD) ;
 N KS S KS=$$KASHER^W3R(MSD)
 I KS="" Q "&nbsp;"
 Q $$H2U^%L1FRM(KS)
 ;
DIR(STAM) ;
 I %W1LNG="H" Q "RTL"
 Q "LTR"
 ;
GL S GL="^[$$^W3MAIN]W3MSD"
 Q
HEAD(KOT) ;
 W "<tr><td><br /><span style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";color:"_$$FC(COLOR)_""">"_$$^%W1DICT(KOT)_" : </span></td><tr>"
 Q
 ;
FC(COLOR) ;
 I COLOR="RW" Q "#d90300"
 I COLOR="DRW" Q "#990000"
 I COLOR="REST" Q "#991A1D"
 I COLOR="BL" Q "#060686"
 Q "#d90300"
 
