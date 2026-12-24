<html>
<!-- --------------------- W3MENU ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w800.jsp" %>

<m:exec expr='S EEFROM="W3MENU" D ^%W1ARG S JBOLD=$G(JB) K:$G(%ARG("NEWPAGE")) JB,%ARG("JB")' />
<m:exec expr='S EEFROM="W3MENU" I $G(JB),$D(@$$^W3ORD@(JB)) K JB,%ARG("JB")' />
<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<m:exec expr='S EEFROM="W3MENU" D:$G(MSD) PUT^%W1PRM("MSD",MSD) D PUT^%W1PRM("NMB","00000") D:$D(%ARG("PR800")) PUT^%W1PRM("PR800",%ARG("PR800")) D:($$GET^%W1PRM("FIRST")?1N.N)=0 PUT^%W1PRM("FIRST",1),PUT^%W1PRM("MSL",$G(%ARG("MSL")))' />
<m:exec expr='S EEFROM="W3MENU" D:$D(%ARG("TFR")) PUT^%W1PRM("TFR",$G(%ARG("TFR")))' />
<m:exec expr='S EEFROM="W3MENU" D CRTMPTF^W3HZTFR I $L($G(%ARG("COLOR"))) S ^[$$^%W1UCI(JB)]W3PRM("COLOR",JB)=%ARG("COLOR")' />
<m:exec expr='S EEFROM="W3MENU" S:$D(CDKV)=0 CDKV=$G(@$$^W3TMPTF@($$^%W1JB,1,1,"KV")) D PUT^%W1PRM("CDKV",CDKV)' />
<m:exec expr='S EEFROM="W3MENU" I $G(%ARG("MSL")) S @$$^W3GL("W3PRM")@("COLOR",JB)="OG"' />

<m:exec expr='S EEFROM="W3MENU",ITEMSHOW=$$CLWEB^%L1FRM($G(ITEMSHOW)) D KILL^%W3DEB("W3MENU") D PUT^%W3DEB("W3MENU","JB=JB & MSD=MSD & ITEMSHOW=ITEMSHOW & ARG=[%ARG")' />

<m:if expr="$G(MSD)" >
 <m:if expr='$G(%ARG("PR800"))' >
 <frameset rows = "82px,65%,60px" frameborder="1" >
 </m:if>
 <m:if expr='+$G(%ARG("PR800"))=0' >
 <frameset rows = "82px,70%,65px" frameborder="1">
 </m:if>
  <frame noresize="noresize" src ="w3menuhd.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(MSD)'/>&ITEMSHOW=<m:out expr='$G(ITEMSHOW)' />&CODE=<m:out expr='$G(%ARG("CODE"))' />"  name="hd" id="idhd" />

  <m:if expr='$$^%W1DIR="RTL"&($G(ITEMSHOW)="")' >
    <frameset cols = "32%, 51%, 17%">
      <frame noresize="noresize" src ="w3hzord.jsp?JB=<m:out expr='$G(JB)' />&BACK=<m:out expr='$G(BACK)' />&NMB=00000&MENU=1" name="ord" id="idord"/>
      <frame noresize="noresize" src ="w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&CDKV=<m:out expr='$G(CDKV)' />&SCRY=<m:out expr='$G(SCRY)' />" name="prt" id="idprt"/>
      <frame noresize="noresize" src ="w3hztfr.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1" name="tfr" id="idtfr"/>
    </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="LTR"&($G(ITEMSHOW)="")' >
    <frameset cols = "17%, 51% ,32%">
      <frame noresize="noresize" src ="w3hztfr.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1" name="tfr" id="idtfr"/>
      <frame noresize="noresize" src ="w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&CDKV=<m:out expr='$G(CDKV)' />&SCRY=<m:out expr='$G(SCRY)' />" name="prt" id="idprt"/>
      <frame noresize="noresize" src ="w3hzord.jsp?JB=<m:out expr='$G(JB)' />&BACK=<m:out expr='$G(BACK)' />&NMB=00000&MENU=1" name="ord" id="idord"/>
    </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="RTL"&$L($G(ITEMSHOW))' >
    <frameset cols = "32%,36%,32%">
      <frame noresize="noresize" src ="w3hzord.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&SHID=<m:out expr='$G(%ARG("SHID"))' />" name="ord" id="idord"/>
      <frame noresize="noresize" src ="w3hztsf.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&TXT=<m:out expr='"0~"_$P(ITEMSHOW,"!")' />&SHID=<m:out expr='$G(%ARG("SHID"))' />" name="tsf" id="idtsf"/>
      <frame noresize="noresize" src ="w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&ITEMSHOW=<m:out expr='$P($G(ITEMSHOW),"!")' />&CDKV=<m:out expr='$G(CDKV)' />&SHID=<m:out expr='$G(%ARG("SHID"))' />" name="prt" id="idprt"/>
    </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="LTR"&$L($G(ITEMSHOW))' >
    <frameset cols = "32%,36%,32%">
      <frame noresize="noresize" src ="w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&ITEMSHOW=<m:out expr='$P($G(ITEMSHOW),"!")' />&CDKV=<m:out expr='$G(CDKV)' />&SHID=<m:out expr='$G(%ARG("SHID"))' />" name="prt" id="idprt"/>
      <frame noresize="noresize" src ="w3hztsf.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&TXT=<m:out expr='"0~"_$P(ITEMSHOW,"!")' />&SHID=<m:out expr='$G(%ARG("SHID"))' />" name="tsf" id="idtsf"/>
      <frame noresize="noresize" src ="w3hzord.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&SHID=<m:out expr='$G(%ARG("SHID"))' />" name="ord" id="idord"/>
    </frameset>
  </m:if>
 
  <frame noresize="noresize" src ="w3menubt.jsp?JB=<m:out expr='$G(JB)' />" name="bot" id="idbot" />
 </frameset>
 </m:if>

</m:session>
</html>







































































