<html>
<!-- -------------------- w4shvpsw.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SHVPSW")' />
</m:if>
<m:exec expr='D ^W3CSS' />
<m:exec expr='S EEFROM="W4SHVPSW" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W4SHVPSW" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1proc.jsp" %>

function MsgClose()
 {
   document.getElementById("ifrmsg").style.visibility = "hidden"
   var bjb="back"+GetJB()
   var back=getCookie(bjb)
   if ( back !== null && back !== undefined )
   {
     setCookie(bjb,"0",0)
     if ( back == '1' ) 
      { Back() }
   }
   return true
 }

function Submit()
{
 var newpsw=GetVl("newpassword")
 var prm="w4shvpsw.Submit;"+newpsw
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4SHVPSW(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if ( a !== '0' )
  {
   ShowMsg(a)
   return
  }

  setCookie("back"+GetJB(),"1",1)
  MsgI("DONE")
}

function Back()
{
 if ( BackHref("HRFB") ) return ;

 self.location.replace("w4service.jsp?JB="+GetJB())
}

function ShowMsg(a)
{
  a=+a
  if (a== -1) {MsgI("TERMINALSHVAERROR");return; }
  if (a== -2) {MsgI("USERCODEERROR");return; }
  if (a== -3) {MsgI("OLDPASSWORDERROR");return; }
  if (a== -4) {MsgI("NONEWPASSWORD");return; }
  if (a== -5) {MsgI("NEWPASSWORDMUSTBEALPHANUMERIC");return; }
  if (a== -6) {MsgI("NEWPASSWORDTOOSHORT");return; }
  if (a== -7) {MsgI("NEWPASSWORDEQOLD");return; }
  MsgI("CHANGEPASSWORDERROR",a)
}

</script>
</head>

<body >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("CHANGEPASSWORDSHVA")' />

   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4SHVSIS' />
  <br />
 </div>

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































