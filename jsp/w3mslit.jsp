<html>
<!-- -------------------- w3mslit.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0'>
 <m:setSessionId expr='$$^%W1SsID("W4MAIN")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="w3mslit" D KILL^%W1PRM("ENDBACKUP") K @$$W4MAIN^W3TRM("W3TRM") D ^%W1ARG,^W3CSS' /> 

<m:exec expr='S EEFROM="w3mslit" D:+$G(MSD) PUT^%W1PRM("MSD",MSD) S:+$G(MSD)=0 MSD=$$GET^%W1PRM("MSD")' />

<script>
<%@ include file="w1procg.jsp" %>

var t

function Back()
{
 if ( BackHref("HRFB") ) return
}

function Show()
{
 MsgI("WAIT")
 var prm="w3mslit.Show"
 var a=<m:serverExec expr='D ^W3TRM($$GET^%W1PRM("MSD")) W $G(@$$W4MAIN^W3TRM("W3TRM")@("RES","MENU"))' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a) 
 var er = ParseTxt(a,"\\",2,2)
 a=ParseTxt(a,"\\",1,1)
 if ( a== "OK" )
 {
   MsgI("SENDINGSUCCESSFULL")
   return
 }

  MsgI("SENDINGFAILURE")
}

function MsgClose()
{
 Back()
}

function OnLoad()
{
}
</script>
</head>

<body onload="OnLoad()" >
 <div align="center" >
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("MENU2MISHLOHIM")' />

   </td>
  </tr>
  </table>

 <table id="TblMsg" dir="<m:out expr='$$^%W1DIR' />" >
  <tr><td>&nbsp;</td></tr> 
 </table>

 <div id="divbut">
  <table dir="<m:out expr='$$^%W1DIR' />">
   <tr>
      <td width="90%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("start",$$^%W1DICT("START"),"Show()","color:green;font-weight:bold","wh,22,,70")' /></td>
      <td width="4%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red;font-weight:bold","wh,22,,70")' /></td>
   </tr>
  </table>
 </div>

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrglob" class="ifr"></iframe>
</div>
</body>
</m:session>
</html>


















































































































































































