W3MSDDSC(MSD,MSDR) ; [ 14.05.08 15:45 ] [ 13.05.08 22:36 ] [ 12.05.08 22:05 ]
 N STARG
 ;
 D PUT^%W3DEB("W3MSDDSC","MSD=MSD & %ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 S WD=$S(PR800=1:650,1:760)
 S %W1LNG=$$LNG^W3MSDR(MSDR)
 S COLOR=$$COLOR^W3MSDR(MSDR)
 ;
 W "<br /><br />",!
 W "<div align=""center"" style=""width:760px;background-color:white"">",!
 W "<br />",!
 W "<span style=""font-size:"_$$^W3FSZ(30)_";color:"_$$FC(COLOR)_"""><i>"_$$H2U^%L1FRM($$MSD^W3R(MSD))_"</i></span>"
 W "<table dir="""_$$^%W1DIR_""">",!
 W "<tr><td>",!
 W "<b style=""color:black;"_$$FONTFM^W3CSS_";font-size"_$$^W3FSZ(12)_""">&nbsp;&nbsp;"_$$ADDR(MSD)_"&nbsp;&nbsp;"
 W $$^%W1DICT("TEL")_" : "_$$TEL(MSD)
 I $$FAX^W3R(MSD) W "&nbsp;&nbsp;"_$$^%W1DICT("FAX")_" : "_$$FAX^W3R(MSD)
 W "</b>"
 W "</td></tr>",!
 W "<tr><td align=""center"">"
 W "<br />",!
 W "<img src="""_$$PICTURE(MSD)_""" style=""width:400;height:200;border-width:1px"" /></td>",!
 W "</td></tr>",!
 W "</table>",!
 W "<br>",!
 ;
 W "<table width=""650px"" style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(12)_""" cellpadding=""2"" cellspacing=""0"" border=0 dir="""_$$^%W1DIR_""">",!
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
SHOWREST(MSD) ;
 D GL Q:'$D(@GL@(MSD))
 S:'$D(%W1LNG) %W1LNG="H"
 W !
 D HEAD("ABOUTUS")
 W "<tr><td style=""font-size:"_$$^W3FSZ(14)_""">",!
 W $$H2U^%L1FRM($$DESCR^W3R(MSD))
 W "</td></tr>",!
 D HEAD("WORKTIME")
 W "<tr><td>",!
 D RUNTIME(MSD)
 W "</td></tr>",!
 D HEAD("KITCHENKIND")
 W "<tr>"
 W "<td style=""color:black""><b>&nbsp;"_$$KKIND(MSD)_"</b><br />"
 W "<b style=""color:"_$$FC(COLOR)_""">&nbsp;"_$$KASHER(MSD)_"</b>"
 W "</td></tr>",!
 D HEAD("CONDITIONS")
 N GL S GL="^[$$^W3MAIN]W3COND"
 W "<tr><td>",!
 W "<table width=""40%"">"
 N N S N="",I=-1 F  S N=$O(@GL@(N)) Q:N=""  D
 .N A S A=$$SPA^%L1FRM($G(@GL@(N,%W1LNG))),I=I+1
 .I $$COND^W3R(MSD)[A D
 ..W "<tr height=""20px"" style=""width:30%""><td><b>"_$$H2U^%L1FRM(A)_"</b></td>",!
 ..W "<td><img src="""_$$FUNC^%LCASE($G(@GL@(N)))_""">"
 ..W "</td></tr>",!
 W "</table></td></tr>",!
 W !
 Q
 ;
ADDR(MSD,WEB) ;
 I '$D(WEB) S WEB=1
 I $G(MSD)="" Q "&nbsp;"
 N STREET S STREET=$$STREET^W3R(MSD) I STREET="" Q "&nbsp;"
 N HOME S HOME=$$BAIT^W3R(MSD)
 N IR S IR=$$IR^W3R(MSD)
 N ADDR ;;S ADDR=STREET_" "_HOME I $L(IR) S ADDR=ADDR_" , "_IR
 S ADDR=HOME_" "_STREET I $L(IR) S ADDR=IR_" , "_ADDR
 Q $$H2U^%L1FRM(ADDR)
 ;
RUNTIME(MSD) ;
 N I,M,A,A1
 S I0=1
RT S @("DP"_I0_"=$$DP"_I0_"^W3R(MSD)")
 F I=I0+1:1:8 Q:I=8  S @("A=$$DP"_I_"^W3R(MSD)") S @("A1=DP"_I0) Q:A'=A1
 I I>(I0+1) S M(I0)=$$^%W1DICT("DAY"_I0,%W1LNG)_" - "_$$^%W1DICT("DAY"_(I-1),%W1LNG)
 I I=(I0+1) S M(I0)=$$^%W1DICT("DAY"_I0,%W1LNG)
 S M(I0,"DP")=@("DP"_I0)
 I I<8 S I0=I G RT
 N N S N="" F I=1:1  S N=$O(M(N)) Q:N=""  I $G(M(N,"DP"))="" K M(N)
 ;
 W ?5,"<div align=""center"">",!
 W ?5,"<table width=""100%"" dir="""_$$DIR_""" border=0 "
 I +$$GET^%W1PRM("PR800")=1 W "style=""font-size:10pt"""
 W " >",!
 I %W1LNG="H" F I=1:1:7 I $D(M(I)) D SHOWDP
 I %W1LNG'="H" F I=2:1:7,1 I $D(M(I)) D SHOWDP
 W ?5,"</table>",!
 W ?5,"</div>",!
 Q
SHOWDP W "<tr><td style=""width:"_$S($G(%W1LNG)="H":"25%",1:"30%")_";color:#267f00;font-weight:bold"">&nbsp;"_M(I)_"</td>"
 W "<td style=""color:black;font-weight:bold"">"_$$RPL^%L1FRM($TR(M(I,"DP")," ",""),"-"," - ")_"</td></tr>",!
 Q
 ;
 ;
TEL(MSD) ;
 I $G(MSD)="" Q ""
 Q $$TEL^W3R(MSD)
 ;
PICTURE(MSD) ;
 N PATH,PATHL,TYPE,NOPIC
 S PATH=$$WEB^W3MAIN
 S PATHL=$$WEBL^W3MAIN
 S TYPE="jpg"
 ;
 S NOPIC="w3pic."_TYPE
 ;
 S PICNAME="w3pic"_MSD_"."_TYPE
 S FLPIC=PATH_PICNAME
 S FLPICL=PATHL_PICNAME
 I $$^%L1ZOS(10,FLPICL)<0 Q PATH_NOPIC
 Q FLPIC
 ;
SITE(MSD)
 I $G(MSD)="" Q ""
 N SITE S SITE=$$SITE^W3R(MSD)
 S SITE=$$FUNC^%LCASE(SITE)
 I SITE'["http://",SITE'["www." S SITE="http://www."_SITE Q SITE
 I SITE'["http://" S SITE="http://"_SITE Q SITE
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
 I COLOR="BL" Q "#060686"
 Q "#d90300"
