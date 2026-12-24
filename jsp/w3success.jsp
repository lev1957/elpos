<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<title>Tranzila Test</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='S %ARG("JB")=+$G(%ARG("order_id"))' />
<m:if expr='$G(%ARG("JB"))' >
 <m:exec expr='D ^%W1ARG' />
 <%@ include file="w1jbarg.jsp" %>
</m:if>

 <head>
  <meta http-equiv="Content-Type" content="text/html; charset=windows-1255">

  <script>

  <m:exec expr='D PARSE^%W1JS' />

  function OnClose() 
  {
   <m:if expr='$G(%ARG("JB"))'>
    parent.location.replace("w3msgterm.jsp?JB=<m:out expr='$G(%ARG("JB"))' />");
    return
   </m:if>
  }

  function OnLoad()
  {
  }
  </script>
 </head>

 <body dir="rtl" bgcolor="green" onLoad="OnLoad()" >
   <div align="center">
   <script>
    var resp="<m:out expr='$G(%ARG("Response"))' />"
    var ind="<m:out expr='$G(%ARG("index"))' />"
    var authnr="<m:out expr='$G(%ARG("ConfirmationCode"))' />"
    var sum="<m:out expr='$G(%ARG("sum"))' />"

    var prm=ind+";"+authnr+";"+sum
    prm="w3success;"+prm

    <m:if expr='$G(JB)' >
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CRCANS^W3ORDVW(PRM) W 1' varName='PRM' varValue='prm' />
    </m:if>
   </script>

   <span style="<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(24)' />;color:white" >
    <m:out expr='$$^%W1DICT("CREDSUCCESS")' />
   </span>
 
   <br />
   <br />
   <br />
   <br />
   <input type="button" value="<m:out expr='$$^%W1DICT("CLOSE")' />" onClick="OnClose()" />

  </div>
 </m;if>

 </body>

</m:session>
</html>





























































