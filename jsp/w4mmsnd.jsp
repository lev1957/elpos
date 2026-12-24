<html>
<!-- -------------------- w4mmsnd.jsp ---------------- -->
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
  var mailtext=GetId("mailtext")
  var back=GetId("back")

  if ( fax.checked )
  {
   faxvl.disabled=false
   emailvl.disabled=true
   mailtext.disabled=true
   faxvl.focus()
  }

  if (email.checked )
  {
   faxvl.disabled=true
   emailvl.disabled=false
   mailtext.disabled=false
   emailvl.focus()
  }

  if ( back.checked )
  {
   faxvl.disabled=true
   emailvl.disabled=true
   mailtext.disabled=true
  }
}

function ClickSndy()
{
}

function Submit()
{
  var fax=GetId("sndfax")
  var faxvl=GetVl("fax")
  var email=GetId("sndmail")
  var emailvl=GetVl("email")
  var comment=ClrVl("mailtext")
  var sndy=GetVl("sndy")

  if (fax.checked)
  {
   if ( faxvl.length < 7 )
   {
    MsgA("FAXNUMBERISWRONG")
    return
   }
   var prm="w4mmsnd.Submit-fax;"+faxvl+"~<m:out expr='$G(%ARG("ORD"))' />~"+GetVl("cpfx")+"~"+sndy+"~"+comment
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SND^W4MMSND(PRM)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   if ( +a !==1 )
   {
    //MsgA(a)
    alert(a)
    return
   }

   MsgA("FAXSENDED")
  }

  if (email.checked )
  {
   var dotpos=emailvl.indexOf(".")
   var dogpos=emailvl.indexOf("@")
   if ( emailvl.length < 7 || dogpos<0 || dotpos<0 )
   {
    MsgA("EMAILADDRISWRONG")
    return 
   }
   var prm="w4mmsnd.Submit-mail;"+emailvl+"~<m:out expr='$G(%ARG("ORD"))' />~~"+sndy+"~"+comment
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SND^W4MMSND(PRM)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   if ( +a !==1 )
   {
    MsgA(a)
    return
   }

   MsgA("EMAILSENDED")
  }

  parent.location.reload()
} 

function Back()
{
  parent.ifrHide("MUST")
}


function OnLoad()
{
 GetId("email").disabled=true
 GetId("mailtext").disabled=true
}

</script>
</head>

<body bgcolor="#fafad2" onLoad="OnLoad()" style="<m:out expr='$$FONTFM^W3CSS' />;padding-right:10px" >

 <m:exec expr='D ^W4MMSND' />

</body>
</m:session>
</html>


















































































































































































