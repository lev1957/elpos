<html>
<!-- -------------------- w3sndhmh.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>

function ClickRadio()
{
  var fax=GetId("sndfax")
  var email=GetId("sndmail")
  var faxvl=GetId("fax")
  var emailvl=GetId("email")
  var adds=GetId("adds")
  var sndmenu=GetId("sndmenu")
  var sndkashrut=GetId("sndkashrut")
  var mailtext=GetId("mailtext")
  var back=GetId("back")

  if ( fax.checked )
  {
   faxvl.disabled=false
   emailvl.disabled=true
   sndmenu.disabled=true
   sndkashrut.disabled=true
   mailtext.disabled=true
   faxvl.focus()
  }

  if (email.checked )
  {
   faxvl.disabled=true
   emailvl.disabled=false
   adds.disabled=false
   sndmenu.disabled=false
   sndkashrut.disabled=false
   mailtext.disabled=false
   emailvl.focus()
  }

  if ( back.checked )
  {
   faxvl.disabled=true
   emailvl.disabled=true
   sndmenu.disabled=true
   sndkashrut.disabled=true
   mailtext.disabled=true
  }
}

function Submit()
{
  var fax=GetId("sndfax")
  var faxvl=GetVl("fax")
  var email=GetId("sndmail")
  var emailvl=GetVl("email")
  var emailtxt=GetVl("mailtext")
  var adds=GetVl("adds")
  //alert("emailtxt="+emailtxt)

  if (fax.checked)
  {
   if ( faxvl.length < 7 )
   {
    MsgA("FAXNUMBERISWRONG")
    return
   }
   var prm="w3sndhmh.Submit-fax;"+faxvl+";;"+adds
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SNDFAX^W3SNDHMH(PRM)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   if ( +a !==1 )
   {
    MsgA(a)
    return
   }

   MsgA("FAXSENDED")
  }

  if (email.checked )
  {
   var sndmenu=GetVl("sndmenu")
   var sndkashrut=GetVl("sndkashrut")
   var dotpos=emailvl.indexOf(".")
   var dogpos=emailvl.indexOf("@")
   if ( emailvl.length < 7 || dogpos<0 || dotpos<0 )
   {
    MsgA("EMAILADDRISWRONG")
    return 
   }

   var ref=MainPage()+"w3ordvw.jsp?W3ORDLS=<m:out expr='+$$GET^%W1PRM("ORD")' />&RCV=1"

   prm="w3sndhmh.Submit-email;"+escape(emailvl)+";"+escape(ref)+";"+adds+";"+sndmenu+";"+sndkashrut+";;"+ClrVl("mailtext")
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SNDMAIL^W3SNDHMH(PRM)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   if ( +a !==1 )
   {
    MsgA(a)
    return
   }

   MsgA("EMAILSENDED")
  }

  <m:if expr='$$DLVWEB^W4DLVCSR' >
   parent.ToOrdDet()
  </m:if>
  parent.ifrHide("MUST")
} 

function Back()
{
  parent.ifrHide("MUST")
  <m:if expr='$$DLVWEB^W4DLVCSR' >
  parent.ToOrdDet()
  </m:if>
}


function OnLoad()
{
 GetId("email").disabled=true
 //GetId("adds").disabled=true
 GetId("sndmenu").disabled=true
 GetId("sndkashrut").disabled=true
 GetId("mailtext").disabled=true
}

</script>
</head>

<body bgcolor="#fafad2" onLoad="OnLoad()" style="<m:out expr='$$FONTFM^W3CSS' />;padding-right:10px" >

 <m:exec expr='D ^W3SNDHMH' />

</body>
</m:session>
</html>


















































































































































































