<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='S %ARG("JB")=+$G(%ARG("order_id"))' />

<m:if expr='$G(%ARG("JB"))' >
 <m:exec expr='D ^%W1ARG' />
 <%@ include file="w1jbarg.jsp" %>
</m:if>

 <head>
  <meta http-equiv="Content-Type" content="text/html; charset=windows-1255">
  <title>Tranzila Test</title>
  <script> 
   <m:exec expr='D PARSE^%W1JS' />

   function OnClose()
   {
    parent.location.replace(parent.location.href)
   }

  function OnLoad()
  {
  }

  </script>
 </head>

 <body dir="<m:out expr='$$^%W1DIR' />" bgcolor="yellow" onLoad="OnLoad()" >

  <div align="center" style="<m:out expr='$$FONTFM^W3CSS'/>" >
   <h1><m:out expr='$$^%W1DICT("ERROR")' /></h1>
   <br /> 
   <script>
    var resp="<m:out expr='$G(%ARG("Response"))' />"
    if ( !isNaN(resp))
     {
      if (+resp !== 0 )
       {
        var a=<m:serverExec expr='S RESP1=$$H2U^%L1FRM($G(^[$$^W3MAIN]KOD(+RESP))) S:RESP1="" RESP1="UNKNOWN ERROR" W RESP1' varName='RESP' varValue='resp' /> 
        document.write('<span style="font-size:<m:out expr='$$^W3FSZ(18)' />">'+resp+'&nbsp;&nbsp;'+a+'</span>')
       } 
      }
   </script>
  <br />
  <br />
  <br />
  <br />
  <input type="button" value="<m:out expr='$$^%W1DICT("CLOSE")' />" onClick="OnClose()" />
  </div>
 </body>
</m:session>
</html>





























































