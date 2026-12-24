
<html>
<!--  ----------- w4msgsit.jsp ------------- -->      
<head>
<title>Back office</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MSGIT")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W3CSS,^W4CSS S MSD=+$$GETP^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1procg.jsp" %>

function PswOK()
{
}

function NewMsg(ind)
{
 if ( typeof ind == 'undefined' ) ind=0
 var to="w4msgsit1.jsp?JB="+GetJB()+"&IND="+ind
 CallIfr(to,"ifr",self,10,"60%","60%","20%","20%",1)
}

function Edit(ind)
{
  NewMsg(ind)
}

function ClickInd(ind,input)
{
  var to="w4msgsite11.jsp?JB="+GetJB()
  to=to+"&IND="+ind+"&FIRST=1"

  self.location.replace(to)
}

function ClickAct()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&ACT")
 hrf=hrf+"&ACT="+GetVl("ACT")
 self.location.replace(hrf)
}

function Active(ind)
{
 var prm="w4msgsit.Active;"+ind+";"+GetVl("act"+ind)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETACT^W4MSGSIT(PRM)' varName='PRM' varValue='prm' />
}

function Back()
{
  //alert("BACK")
  BackHref("HRFB",self)
}

function OnLoad()
{
}


</script>

</head>

<body onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
    <m:out expr='$$^%W1DICT("MSG2SITE")' />
   </td>
  </tr> 
 </table>
 <m:exec expr='D ^W4MSGSIT' />
</m:session>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body> 
</html>


















































































