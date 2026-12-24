W5HZTFR ; [ 10.08.21 12:08 ] [ 08.02.16 14:30 ] [ 27.01.12 12:08 ] 
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 I '$$MSD W " Restaurant number is not defined ! " Q
 S MSD=$$MSD
 I MSD D PUT^%W1PRM("MSD",MSD)
 ;
 D CRSUG^W3HZTFR ; ---> ^PARCAT
 ;
 S KVZ=$$^W4PARCAT
 ;
 S LCOD=5
 D ^W3SIDKVZ
 ;
 D TMPTF
 ;
 I $$CDKV="" S %ARG("CDKV")=$O(@TMPTF@(1,""))
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 S WDTB="100%"
 D HDMSD^W5ORDVW(MSD)
 W "<br><br>",!
 ;
 ;;W "<span class=""smallhdmenu"">"_$$^%W1DICT("MENU")_"</span>",!
 ;;W "<br><br>",!
 ;
 N SPC S SPC=20 I $$^W4SIMUL S SPC=10
 W "<table id=""TblTfr"" width=""94%"" class=""smalltblgr"" cellspacing="""_SPC_""" dir="""_$$^%W1DIR_""" border=""0"">",!
 ;
 N MKV
 N I S I=0
 S KVNP="" F  S KVNP=$O(@TMPTF@(1,KVNP)) Q:KVNP=""  D
 .S KV=$G(@TMPTF@(1,KVNP,"KV")) Q:'KV
 .I '$D(@$$^W4GL("PARSUG")@(KV)) Q
 .S NMKV=$$H2U^%L1FRM(^(KV)) Q:NMKV?.P
 .I KV,'$$^W4VWGR(KV) Q
 .Q:$$NOSUG^W3HZTFR(KV,+$H)
 .S I=I+1
 .S MKV(I)=KV_"~"_NMKV
 ;
 N PR
 F I=1:1 Q:'$D(MKV(I))  D
 .S PR=0 I '$D(MKV(I-1)) S PR=1
 .I '$D(MKV(I+1)) S PR=$S(PR=1:3,1:2)
 .S KV=$P(MKV(I),"~")
 .S NMKV=$P(MKV(I),"~",2)
 .D SHOWGR(KV,NMKV,PR)
 ;
 W "</table>",!
 W "<br><br>"
 D BACK
 W "<br>",!
 W "<br>",!
 W "</div>",!
 ;
TMPTF S TMPTF="^[$$^W3MAIN]TMPTF($$^%W1JB)"
 Q
 ;
SHOWGR(KV,NMKV,PR) ;
 W "<tr>"
 N CLASSGR
 S CLASSGR="grsmall"
 I $G(PR)=1 S CLASSGR="grsmallv"
 I $G(PR)=2 S CLASSGR="grsmalln"
 I $G(PR)=3 S CLASSGR="grsmallvn"
 W " <td class="""_CLASSGR_""" style=""cursor:pointer"" "
 W " id=""kv"_KV_""" "
   I $G(KV),KV=$$CDKV W " style=""color:red"" "
   W "onClick=""TfrClick('"_KV_"')"" "
 W " >"
   N J F J=1:1:5 W "&nbsp;"
   W NMKV
 W " </td>"
 W "</tr>",!
 Q
 ;
CDKV(STAM) ;
 I $G(%ARG("CDKV")) Q %ARG("CDKV")
 I $$GET^%W1PRM("CDKV") Q $$GET^%W1PRM("CDKV")
 Q ""
 ;
MSD(STAM) ;
 I $G(%ARG("MSD")) Q %ARG("MSD")
 I $$GET^%W1PRM("MSD") Q $$GET^%W1PRM("MSD")
 Q ""
 ;
BACK ;
 ;I $$ONEMSD^W5MSD Q
 ;
 W "<input type=""button"" class=""btnsmall"" "
 I '$$ONEMSD^W5MSD D
 .W "value="""_$$^%W1DICT("BACK2RSTRN")_""" "
 I $$ONEMSD^W5MSD D
 .W "value="""_$$^%W1DICT("BACK")_""" "
 W " onClick=""Close()"" style=""color:red"" />",!
 Q
 
 
