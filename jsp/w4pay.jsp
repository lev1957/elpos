<html>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<!-- --------------------- W4PAY ------------------ -->
<!--
 VT - VID TASL
 VZ - VID ZAPR
 ^W4PAY(VT,VZ) -> ^TMPZ ( CREATE^W4PAY(VT,VZ) )

 w4payfn.jsp -> w4paykb.jsp?VT=...&VZ=...
    except CA:  ^W4PAYKB -> Sbm() -> SbmOK() -> Pay() -> PAY2ORD^W4PAYKB

 w4payvw.jsp -> ^W4PAYVW -> VW(VT,VZ)
 
-->

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4PAY" D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='S EEFROM="W4PAY" D INIT^W4PAY' />

<m:if expr='+$G(%ARG("CB"))=0' >
  <frameset rows = "<m:out expr='$$^W4KF($S($$^W6:35,$$^W4TABLET=1:20,1:45))' />px,*,<m:out expr='$S($$^W4TABLET=1:7,1:10)' />%" frameborder="0" framespacing="0">
</m:if>

<m:if expr='$G(%ARG("CB"))' >
  <m:exec expr='D PUT^%W1PRM("CB",%ARG("CB"))' />
  <frameset rows = "<m:out expr='$$^W4KF(50)'/>px,82%" frameborder="0" framespacing="0" >
</m:if>

 <frame scrolling="no" noresize="noresize" src ="w4payhd.jsp?JB=<m:out expr='$G(JB)' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />"  name="hd" id="idhd" />

  <m:if expr='$$^%W1DIR="RTL"&($G(%ARG("VT"))="")' >
   <m:if expr='+$$1024^W4WDSCR=0&(($$^W4TABLET=2)=0)'>
    <frameset cols = "72%, 28%">
   </m:if>

   <m:if expr='+$$1024^W4WDSCR&(($$^W4TABLET=2)=0)'>
    <frameset cols = "70%, 30%">
   </m:if>

   <m:if expr='$$^W4TABLET=2'>
    <frameset cols = "70%, 30%">
   </m:if>

      <frame noresize="noresize" src="w4payvw.jsp?JB=<m:out expr='$G(JB)' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="vw" />
      <frame noresize="noresize" src="w4payfn.jsp?JB=<m:out expr='$G(JB)' />&CLS=<m:out expr='$G(%ARG("CLS"))' />" name="fn" />
   </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="RTL"&$G(%ARG("VT"))' >
   <m:if expr='%ARG("VT")=4&($G(%ARG("VZ"))["SHOW")' >
    <frameset cols = "90%, 10%">
   </m:if>

   <m:if expr='(%ARG("VT")=4&($G(%ARG("VZ"))["SHOW"))=0' >
    <m:if expr='+$$1024^W4WDSCR=0&(($$^W4TABLET=2)=0)'>
     <frameset cols = "74%, 26%">
    </m:if>

    <m:if expr='+$$1024^W4WDSCR&(($$^W4TABLET=2)=0)'>
     <frameset cols = "70%, 30%">
    </m:if>

    <m:if expr='$$^W4TABLET=2'>
     <frameset cols = "60%, 40%">
    </m:if>
   </m:if>  <!-- VT=4 -->

   <m:if expr='$$BSLPAY^W4PAY' >
    <frame noresize="noresize" scrolling="no" src ="wbcard.jsp?JB=<m:out expr='$G(JB)' />" name="vw" />
   </m:if>

    <m:if expr='$$BSLPAY^W4PAY=0' >
      <frame noresize="noresize"
       src="w4payvw.jsp?JB=<m:out expr='$G(JB)' />&VT=<m:out expr='%ARG("VT")' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&PRMC=<m:out expr='$G(%ARG("PRMC"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))'/>&FAST=<m:out expr='$G(%ARG("FAST"))' />" name="vw" />
    </m:if>

      <frame noresize="noresize"
       src ="w4paykb.jsp?JB=<m:out expr='$G(JB)' />&VT=<m:out expr='%ARG("VT")' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&PRMC=<m:out expr='$G(%ARG("PRMC"))' />&SHOW=<m:out expr='$G(%ARG("SHOW"))' />&FAST=<m:out expr='$G(%ARG("FAST"))' />" name="fn" />
   </frameset>
  </m:if> <!--  VT '="" -->

  <m:if expr='$$^%W1DIR="LTR"&($G(%ARG("VT"))="")' >
   <frameset cols = "28%, 72%">
      <frame noresize="noresize" src ="w4payfn.jsp?JB=<m:out expr='$G(JB)' />&CLS=<m:out expr='$G(%ARG("CLS"))' />" name="fn" />
      <frame noresize="noresize" scrolling="no" src ="w4payvw.jsp?JB=<m:out expr='$G(JB)' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="vw" />
   </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="LTR"&$G(%ARG("VT"))' >
   <frameset cols = "28%, 72%">
      <frame noresize="noresize" src="w4paykb.jsp?JB=<m:out expr='$G(JB)' />&VT=<m:out expr='%ARG("VT")' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&PRMC=<m:out expr='$G(%ARG("PRMC"))' />&LKH=<m:out expr='$G(%ARG("LKH"))' />" name="fn" />

      <m:if expr='$$BSLPAY^W4PAY' >
       <frame noresize="noresize" scrolling="no" src ="wbcard.jsp?JB=<m:out expr='$G(JB)' />" name="vw" />
      </m:if>

      <m:if expr='$$BSLPAY^W4PAY=0' >
        <frame noresize="noresize" scrolling="no" src ="w4payvw.jsp?JB=<m:out expr='$G(JB)' />&VT=<m:out expr='%ARG("VT")' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&PRMC=<m:out expr='$G(%ARG("PRMC"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="vw" />
      </m:if>

   </frameset>
  </m:if>

  <m:if expr='+$G(%ARG("CB"))=0' >
  <frame noresize="noresize" scrolling="no"
   src ="w4paybt.jsp?JB=<m:out expr='$G(JB)' />"
   style="border-top:<m:out expr='$$BRDCLR^W4BGBODY' /> 1px solid" name="bt" />
  </m:if>
 </frameset>
</m:session>
</html>







































































