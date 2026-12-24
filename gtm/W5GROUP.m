W5GROUP ; [ 10.08.21 12:08 ] [ 08.02.16 14:28 ] [ 06.11.09 18:14 ] [
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 S MSD=%ARG("MSD")
 D PUT^%W1PRM("MSD",MSD)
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
 I $G(%ARG("CDKV"))="" S %ARG("CDKV")=$O(@TMPTF@(1,""))
 ;
 W "<div align=""center"" >",!
 W "<table width=""94%"" dir="""_$$^%W1DIR_""" border=""1"">",!
 ;
 S KVNP="" F  S KVNP=$O(@TMPTF@(1,KVNP)) Q:KVNP=""  D
 .S KV=$G(@TMPTF@(1,KVNP,"KV")) Q:'KV
 .I '$D(@$$^W4GL("PARSUG")@(KV)) Q
 .S NMKV=$$H2U^%L1FRM(^(KV)) Q:NMKV?.P
 .I KV,'$$^W4VWGR(KV) Q
 .W "<tr>"
 .W " <td>"_KV_"</td>"
 .W " <td>"_NMKV_"</td>"
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 ;
TMPTF S TMPTF="^[$$^W3MAIN]TMPTF($$^%W1JB)"
 Q
 
 
 
