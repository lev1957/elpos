W4TMSPNT ; [ 16.01.25 18:38 ] [ 08.01.25 10:38 ] [ 09.06.24 13:33 ] 
 N (JB,%ARG,%REM,MSDR,DT,DAT,VRM)
BG ;
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S DAT=$ZD(DT,"DD.MM.YY")
 S TOT=0,QND=0
 ;
 S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) Q:MSD=""  I $G(^(MSD)) D
 .D GET^W4MZVM(MSD,DT)
 .N AH S AH=0 I QNSP S AH=$J(QNSP30/QNSP,2,2)*100
 .I 'QNSP S QNSP30="",QNSP=""
 .S MKF(100-AH,MSD)=AH_"\"_QNSP_"\"_QNSP30
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
  W "<span style=""font-size:"_$$^W3FSZ(16)_""" >"
   W $$^%W1DICT("SUPPLIEDTIME",DAT)
  W "</span>",!
  W "<br>"
  W "<span style=""font-size:"_$$^W3FSZ(11)_""" >"
   W $$^%W1DICT("SHOWTIME",$ZD($H,"DD.MM.YY")_"<>"_$ZD($H,"24:60"))
  W "</span>",!
 W "<br><br>",!
 ;
 ;D SORT
 ;W "<p></p>",!
 ;
 W " <table border=""1"" cellpadding=""5"" cellspacing=""0"" >"
 W "<tr>"
  W "<th>"_$$^%W1DICT("SNIF")_"</th>"
  W "<th>"_$$^%W1DICT("SNIFNAME")_"</th>"
  W "<th>"_$$^%W1DICT("ALLDLVORDS")_"</th>"
  W "<th>"_$$^%W1DICT("DELIVERYTIME30QN")_"</th>"
  W "<th>"_$$^%W1DICT("PERCENT30")_"</th>"
  W "<th>"_$$^%W1DICT("NETPLACE")_"</th>"
 W "</tr>",!
 ;
 S K=0
 ;
 ;;ZWR MKF ; ***
 S N="" F  S N=$O(MKF(N)) Q:N=""  D
 .S MSD="" F  S MSD=$O(MKF(N,MSD)) Q:MSD=""  D
 ..S A=MKF(N,MSD)
 ..S AH=$P(A,"\"),QN=$P(A,"\",2),QN30=$P(A,"\",3)
 ..
 ..W "<tr ",!
 .. I 'AH W "style=""background-color:pink"" " 
 ..W ">"
 .. S NAME=$$H2U^%L1FRM($$MSD^W3R(MSD))
 .. I AH S K=K+1
 .. W "<td >"_MSD_"</td>"
 .. W "<td >"_NAME_"</td>"
 .. W "<td align=""center"">"_QN_"</td>"
 .. W "<td align=""center"">"_QN30_"</td>"
 .. W "<td align=""center"">"_$S(AH:$J(AH,2,2)_"%",1:"&nbsp;")_"</td>"
 .. W "<td >"_$S(AH:K,1:"&nbsp;")_"</td>"
 .. W "</tr>",!
 ;
 W "</table>",!
 ;
 W "<br><br>",!
 I $G(%ARG("USR")) W $$NBSP^%L1FRM(5) D BACK Q
 ;
 W "</div>",!
 Q
 ;
 ;
TRSP ;
 W "<tr>"
  W "<td>&nbsp;</td><td>&nbsp;</td>"
 W "</tr>",!
 Q
 ;
 ;
INIT ;
 D PUT^%W1PRM("SMALL",1)
 I $G(%ARG("NOSMALL")) D PUT^%W1PRM("SMALL",0)
 D ^W4BGBODY
 I $G(%ARG("SIMUL"))'="" D PUT^%W1PRM("SIMUL",%ARG("SIMUL"))
 Q
 ;
VRM ; 
 S VRM=$$^W4MAIN("VRM")
 Q 
 ;
SORT ; 
 Q 
 ;
SELECTED(SORT) ; 
 I SORT=1,$G(%ARG("SORT"))<2 Q "selected=""selected"" " 
 I SORT>1,$G(%ARG("SORT"))=SORT Q "selected=""selected"" " 
 Q ""
 ;
US(MSD) ;
 N OK S OK=1
 I $D(MMSD)>9,$G(MSD),'$D(MMSD(MSD)) S OK=0
 Q OK 
 ;
BACK ; 
 D ^W4BTN("BACK","parent.location.reload()","red")
 Q
 ;
PAPJ(MSDR) ; 
 I MSDR=10222 Q 1 
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
