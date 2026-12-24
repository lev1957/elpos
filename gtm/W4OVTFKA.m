W4OVTFKA(MEDAT,ADDAT,NOPC) ; [ 24.09.26 15:13 ] [ 30.04.25 11:42 ] [ 05.09.24 03:12 ] 
 N (JB,%ARG,%REM,MEDAT,ADDAT,NOPC)
 I $G(%ARG("SHOW"))=0 Q
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 D ^W4OVSHAA(MEDT,ADDT)
 D SCOMP^W4TOT(MEDT,ADDT)
 ;
 D TMP K @TMP
 ;
 D W("<div dir="""_$$^%W1DIR_""" align=""center"" >")
  D KOT
  ;
  S MESHAA=$G(@$$^W4PRM@("TFKMESHAA")) I MESHAA="" S MESHAA=8
  S ADSHAA=$G(@$$^W4PRM@("TFKADSHAA")) I ADSHAA="" S ADSHAA=23
  ;
  I ADSHAA<MESHAA S ADSHAA=24+ADSHAA
  K SSHAAR,SSHAAD
  F SHAA=MESHAA:1:ADSHAA D SHOWSHAA(SHAA)
  ;;I MESHAA D SHOWSHAA(0)
  I $D(DLVQ(-1)) D SHOWSHAA(-1)
  ;
  ;;ZWR SSHAAD ; ***
  ;
  D TOT
  D W("</table>")
  D EX
  D W("</div>") 
 Q  ;
 ;
 ;
KOT ;
 D W("<span style=""font-size:"_$$^W3FSZ(12)_""">")
  D W($$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD"))))
 D W("</span>")
 D W("<br><br>")
 ;
 D W("<span style=""font-size:"_$$^W3FSZ(16)_""">")
  D W($$^%W1DICT("OVTFKAREP",MEDAT_"<>"_ADDAT))
 D W("</span>")
 D W("<br><br>")
 ;
 D DLM
 S LNG=$$^%W1LNG
 S ST=$$TV^%W1DICT(LNG,"HOURS")_DLM
 S ST=ST_$$TV^%W1DICT(LNG,"TOTALINLOCAL")_DLM
 S ST=ST_$$TV^%W1DICT(LNG,"ORDERSINLOCAL")_DLM
 S ST=ST_$$TV^%W1DICT(LNG,"TOTALTAW")_DLM
 S ST=ST_$$TV^%W1DICT(LNG,"ORDERSTAW")_DLM
 S ST=ST_$$TV^%W1DICT(LNG,"TOTALDLV")_DLM
 S ST=ST_$$TV^%W1DICT(LNG,"ORDERSDLV")_DLM
 S ST=ST_$$TV^%W1DICT(LNG,"OVPNIM")_DLM
 S ST=ST_$$TV^%W1DICT(LNG,"COURIERS")_DLM
 S ST=ST_$$TV^%W1DICT(LNG,"TFKPNIM")_DLM
 S ST=ST_$$TV^%W1DICT(LNG,"TFKCOURIER")_DLM
 ;
 S @TMP@(1)=ST
 ;
 D W("<table cellspacing=""0"" cellpadding=""5"" border=""1"" >")
  D W("<tr>")
   D W("<th>") 
    D W($$^%W1DICT("HOURS"))
   D W("</th>")
   ;
   D W("<th>") 
    D W($$^%W1DICT("TOTALINLOCAL"))
   D W("</th>")
   ;
   D W("<th>") 
    D W($$^%W1DICT("ORDERSINLOCAL"))
   D W("</th>")
   ;
   D W("<th>") 
    D W($$^%W1DICT("TOTALTAW"))
   D W("</th>")
   ;
   D W("<th>") 
    D W($$^%W1DICT("ORDERSTAW"))
   D W("</th>")
   ;
   D W("<th>")
    D W($$^%W1DICT("TOTALDLV"))
   D W("</th>")
   ;
   D W("<th>")
    D W($$^%W1DICT("ORDERSDLV"))
   D W("</th>")
   ;
   D W("<th>")
    D W($$^%W1DICT("OVPNIM"))
   D W("</th>")
   ;
   D W("<th>")
    D W($$^%W1DICT("COURIERS"))
   D W("</th>")
   ;
   D W("<th>")
    D W($$^%W1DICT("TFKPNIM"))
   D W("</th>")
   ;
   D W("<th>") 
    D W($$^%W1DICT("TFKCOURIER"))
   D W("</th>")
   ;
  D W("</tr>")
 Q
 ;
 ;
SHOWSHAA(SHAA) ;
 N SHAA1,VL,J S J=0
 S SH=$O(@TMP@(99999),-1)+1
 I SHAA>23 S SHAA=SHAA-24
 S SHAA1=SHAA+1
 D
 .I SHAA<0 S VL=$$^%W1DICT("HOURNOTDEFINED") Q
 .S VL=$$DOP^%L1FRM(SHAA)_":00-"_$$DOP^%L1FRM(SHAA1)_":00"
 ;
 D W("<tr>")
  D W("<td style=""background-color:lightgrey"">")
   D W(VL)
   D SETTMP(VL)
  D W("</td>")
  ;
  D W("<td>")
   S VL=$J($G(SREST(SHAA)),2,2)
   D W($$RKV(VL))
   D SETTMP(VL)
  D W("</td>") 
  ;
  D W("<td>")
   S VL=$G(RESTQ(SHAA))
   D W($$RKV(VL))
   D SETTMP(VL) 
  D W("</td>")
  ;
  D W("<td>")
   S VL=$J($G(STAW(SHAA)),2,2)
   D W($$RKV(VL))
   D SETTMP(VL)
  D W("</td>")
  ;
  D W("<td>")
   S VL=$G(TAWQ(SHAA))
   D W($$RKV(VL))
   D SETTMP(VL)
  D W("</td>")
  ;
  D W("<td>")
   S VL=$J($G(SDLV(SHAA)),2,2)
   D W($$RKV(VL))
   D SETTMP(VL)
  D W("</td>")
  ;
  D W("<td>")
   S VL=$G(DLVQ(SHAA))
   D W($$RKV(VL))
   D SETTMP(VL)
  D W("</td>")
  ;
  D
  .N N S N="" F  S N=$O(OVTIME(N)) Q:N=""  D
  ..N DT,HR S DT=$P(N,"-"),HR=$P(N,"-",2) 
  ..I DT'<MEDT,DT'>ADDT,+HR=+SHAA D
  ...N OV S OV="" F  S OV=$O(OVTIME(N,OV)) Q:OV=""  D
  ....I $$PSL(OV) D  S SSHAAD(SHAA)=$G(SSHAAD(SHAA))+$G(OVTIME(N,OV)) Q
  .....S SSHAAD(SHAA,OV)=$G(SSHAAD(SHAA,OV))+$G(OVTIME(N,OV))
  ....S SSHAAR(SHAA)=$G(SSHAAR(SHAA))+$G(OVTIME(N,OV))
  ;
  D W("<td>")
   S VL=$J($G(SSHAAR(SHAA)),2,2)
   D W($$RKV(VL))
   D SETTMP(VL)
  D W("</td>")
  ;
  D W("<td>")
   S VL=$J($G(SSHAAD(SHAA)),2,2)
   D W($$RKV(VL))
   D SETTMP(VL)
  D W("</td>")
  ;
  D W("<td>")
   D
   .N ORDS S ORDS=$G(TAWQ(SHAA))+$G(RESTQ(SHAA))+$G(DLVQ(SHAA))
   .I $G(SSHAAR(SHAA)) D
   ..S VL=$J(ORDS/SSHAAR(SHAA),2,2)
   ..D W($$RKV(VL))
   ..D SETTMP(VL)
   .I '$G(SSHAAR(SHAA)) S VL=0 W $$RKV(VL) D SETTMP(VL)
  D W("</td>")
  ;
  D W("<td>")
   D
   .N ORDS S ORDS=$G(DLVQ(SHAA))
   .I $G(SSHAAD(SHAA)) D
   ..S VL=$J(ORDS/$G(SSHAAD(SHAA)),2,2)
   ..D W($$RKV(VL))
   ..D SETTMP(VL)
   .I 'ORDS S VL=0 D W($$RKV(VL)) D SETTMP(VL)
  D W("</td>")
 D W("</tr>")
 Q
 ;
 ;
PSL(OV) ;
 Q $$OV2SL^W4CLKVW(OV)
 ;
SUM(RKV) ;
 N SUM S SUM=0
 N N S N=MESHAA-.1
 F  S N=$O(@RKV@(N)) Q:N>ADSHAA  Q:N=""  S SUM=SUM+$G(@RKV@(N))
 S SUM=SUM+$G(@RKV@(-1))
 Q SUM 
 ;
TOT ;
 D W("<tr style=""background-color:yellow;font-weight:bold"">")
  D W("<td>"_$$^%W1DICT("TOTAL")_"</td>")
  D W("<td>"_$J($$SUM("SREST"),2,2)_"</td>")
  D W("<td>"_$$SUM("RESTQ")_"</td>")
  D W("<td>"_$J($$SUM("STAW"),2,2)_"</td>")
  D W("<td>"_$$SUM("TAWQ")_"</td>")
  D W("<td>"_$J($$SUM("SDLV"),2,2)_"</td>")
  D W("<td>"_$$SUM("DLVQ")_"</td>")
  D W("<td>"_$J($$SUM("SSHAAR"),2,2)_"</td>")
  D W("<td>"_$J($$SUM("SSHAAD"),2,2)_"</td>")
  D W("<td>&nbsp;</td>")
  D W("<td>&nbsp;</td>")
 D W("</tr>")
 Q
 ;
 ; 
RKV(VL) ; 
 I '$G(VL) Q "<span style=""color:grey"">"_+$G(VL)_"</span>"
 Q VL
 ;
SETTMP(VL) 
 D DLM
 S J=J+1 
 S $P(@TMP@(SH),DLM,J)=VL 
 Q 
 ;
DLM ;
 S DLM="\"
 Q 
 ;
TMP ;
 S TMP=$$^W4MAIN("TMP")
 Q
 ;
EX ; 
 N FLCSV
 N A,B,I,J,RZD,STEX,FL
 D TMP
 ;
 S RZD=","
 S FL=$$WEB^W3MAIN_"OVTFK"_$$^W4MYDVN_".csv"
 S FLCSV=$$WEBL^W3MAIN_"OVTFK"_$$^W4MYDVN_".csv"
 C FLCSV:(DELETE)
 ;
 zsy "rm -f "_FLCSV
 O FLCSV:(REWIND:NEWVERSION:WRITE)
 ;
 N J,N,ST D DLM
 S N="" F  S N=$O(@TMP@(N)) Q:N=""  D 
 .S STEX=""
 .S ST=$G(^(N)) 
 .F J=1:1:$L(ST,DLM) D
 ..S VL=$P(ST,DLM,J)
 ..S STEX=STEX_$$RKV^%W1PCEX(VL)
 .U FLCSV W STEX,!
 C FLCSV
 ;
 N LF S LF=1300 I $$1024^W4WDSCR S LF=940
 D W("<div style=""position:absolute;top:0px;left:"_LF_"px"">") 
  D W("<a href="""_FL_"""><img src=""w3excel.png"" ></a>")
 D W("</div>")
 ;
 Q
 ;
 ;
W(TX) ;
 I '$G(NOPC) W TX,!
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
