
<html>
<!-- --------------- W4PRHL.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Items per waiters sale report</title>
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4PRHL")' />
</m:if>
<m:exec expr='D INIT^W4PRHL' /> 

<%@ include file="w800.jsp" %>

<script>

<%@ include file="w1prcb.jsp" %>

function Submit()
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&PRASR")

  var asr=document.getElementsByName("asr")
  var prasr=(asr[0].checked)?"1":"0"
  hrf=hrf+"&PRASR="+prasr+"&PRMAIN="+GetVl("maincust")
  
  self.location.replace(hrf)
}

function Back() 
{
 <%@ include file="w1procg.jsp" %>
 <%@ include file="w4prsmnback.jsp" %>
 BackHref("REPBACK")
}
</script>

<body>
    <m:exec expr='D ^%W1HD("ITEMSSALEPERCUSTOMREPORT")' /> 
    <m:exec expr='S %REPN=$G(%ARG("REPN")) S @$$^%W1GLPRM("REPN")=%REPN' />

  <m:if expr='$G(%ARG("PRASR"))=""'>  
   <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
    <tr>
      <m:if expr='+$$1024^W4WDSCR=0'>
       <td width="20%">&nbsp;</td>
      </m:if>

      <td >
       <m:out expr='$$^%W1DICT("CREDITSALESONLY")' /> &nbsp;&nbsp;
       <input type="radio" name="asr" checked="checked"/>
      </td>

      <td>&nbsp;</td> 

      <td >
       <m:out expr='$$^%W1DICT("ALLSALES")' />&nbsp;&nbsp;
       <input type="radio" name="asr" />
      </td>

      <td >
       <m:out expr='$$^%W1DICT("BYMAINCUST")' />&nbsp;&nbsp;
       <input type="checkbox" id="maincust" />
      </td>

      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 
  </table>


  </m:if>

  <m:if expr='$G(%ARG("PRASR"))?1N'>  

    <m:exec expr='D ^W4PRHL(%REPN)' /> 

    <m:if expr="$$ISQUERY^%W1PC" >
      <m:exec expr='N NONEWMENU S NONEWMENU="" D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->
    </m:if>  

    <m:if expr="'$$ISQUERY^%W1PC" >
     <script> 
      self.location.replace("w1query.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1")
     </script>
    </m:if>
  </m:if> 
</body>
</m:session>
</html>


































