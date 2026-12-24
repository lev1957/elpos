<html>
<!-- --------------------- W3MENU ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='S EEFROM="W3MENU" S:$G(%ARG("NEW")) %ARG("NEWPAGE")=1 D ^%W1ARG S JBOLD=$G(JB) K:$G(%ARG("NEWPAGE")) JB,%ARG("JB")' />
<m:exec expr='S EEFROM="W3MENU" I $G(JB),+$$DLVWEB^W4DLVCSR=0,$D(@$$^W3ORD@(JB)) K JB,%ARG("JB")' />

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<%@ include file="w800.jsp" %>

<m:exec expr='D KILL^%W1PRM("MEMBOPT") D SETMRK^W3MENU D ^%W1ARG N W3MENU S W3MENU=1 I $G(%ARG("NEWPAGE")) D INIT^W3MENU' />

<frameset 
   rows="110px,*,70px" frameborder="<m:out expr='1-$$NOBORD^W3CSS' />" framespacing="0" border="1"
>
  
  <m:if expr='+$$DLVWEB^W4DLVCSR=0&(+$$CCWEBR^W4PRM=0)'>
  <frame noresize="noresize" scrolling="no" src ="w3menuhd.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(MSD)'/>&ITEMSHOW=<m:out expr='$G(ITEMSHOW)' />&CODE=<m:out expr='$G(%ARG("CODE"))' />&NEWPAGE=<m:out expr='$G(%ARG("NEWPAGE"))' />&OUTCOMP=<m:out expr='$$OUTCOMP^W3VHOD' />"  name="hd" id="idhd" />
  </m:if>

  <m:if expr='$$DLVWEB^W4DLVCSR!$$CCWEBR^W4PRM' >
  <frame scrolling="no" noresize="noresize" src ="w4menuhd.jsp?JB=<m:out expr='+$G(JB)' />&ITEMSHOW=<m:out expr='$G(ITEMSHOW)' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />"  name="hd" id="idhd" />
  </m:if>

  <m:if expr='$$^%W1DIR="RTL"' >
    <frameset cols = "38%, 62%">
      <frame noresize="noresize" src ="w3hzord.jsp?JB=<m:out expr='$G(JB)' />&BACK=<m:out expr='$G(BACK)' />&NMB=00000&MENU=1&HZMH=<m:out expr='$G(%ARG("HZMH"))' />&W6=<m:out expr='$$^W6ARG' />" name="ord" id="idord"/>

    <m:if expr='+$$OUTCOMP^W3VHOD=0!$$CODE^W3VHOD'>
      <frame noresize="noresize" src ="w3mnp.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&CDKV=<m:out expr='$G(CDKV)' />&SCRY=<m:out expr='$G(SCRY)' />&NEWPAGE=<m:out expr='$G(%ARG("NEWPAGE"))' />" name="mnp" id="idmnp"/>
    </m:if>

    <m:if expr='+$$OUTCOMP^W3VHOD&(+$$CODE^W3VHOD=0)'>
      <frame noresize="noresize" src ="w3vhod1.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&OUTCOMP=<m:out expr='$$OUTCOMP^W3VHOD' />" name="mnp" id="idmnp"/>
    </m:if>

    </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="LTR"' >
    <frameset cols = "62% ,38%">

     <m:if expr='+$$OUTCOMP^W3VHOD=0!$$CODE^W3VHOD'>
      <frame noresize="noresize" src ="w3mnp.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&CDKV=<m:out expr='$G(CDKV)' />&SCRY=<m:out expr='$G(SCRY)' />&NEWPAGE=<m:out expr='$G(%ARG("NEWPAGE"))' />" name="mnp" id="idmnp"/>
     </m:if>

     <m:if expr='+$$OUTCOMP^W3VHOD&(+$$CODE^W3VHOD=0)'>
      <frame noresize="noresize" src ="w3vhod1.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&OUTCOMP=<m:out expr='$$OUTCOMP^W3VHOD' />" name="mnp" id="idmnp"/>
     </m:if>

     <frame noresize="noresize" src ="w3hzord.jsp?JB=<m:out expr='$G(JB)' />&BACK=<m:out expr='$G(BACK)' />&NMB=00000&MENU=1&HZMH=<m:out expr='$G(%ARG("HZMH"))' />&W6=<m:out expr='$$^W6ARG' />" name="ord" id="idord"/>
    </frameset>
  </m:if>

  <frame noresize="noresize" scrolling="no" src ="w3menubt.jsp?JB=<m:out expr='$G(JB)' />" name="bot" id="idbot" />
 </frameset>

</m:session>
</html>







































































