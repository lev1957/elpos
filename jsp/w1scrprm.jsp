
<html>
<!--  ----------- w1scrprm.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">


<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4fonts.jsp" %>

function ChangeType()
{
  var typ=GetVl("TYPE")
  if ( typ == "N" ) GetId("DR").disabled=false

  if ( typ !== "N" )
  {
   GetId("DR").value=0
   GetId("DR").disabled=true
  }
}

function ShowProgramm(txtid)
{
 var fld=GetId(txtid)
 if (!fld) return

 var start=fld.selectionStart
 var end=fld.selectionEnd
 var sel=fld.value.substring(start,end)
 if ( sel == "" ) return
 if ( sel.substr(0,1) == "^" ) sel=sel.substr(1)

 var to="w1ed1ed.jsp?JB="+GetJB()+"&PROG="+sel+"&WIN=OPN"
 OpenWindow(to)
}


function Submit(sug,nom)
{
  var nm=GetVl("NAME")
  var typ=GetVl("TYPE")
  var ln=GetVl("LN")
  var dr=GetVl("DR")
  var out=GetVl("OUT")
  var must=GetVl("MUST")
  var cmd1=GetVl("CMD1")
  var cmd2=GetVl("CMD2")
  var prm="w1scrprm.Submit;"+sug+"<<>>"+nom+"<<>>"+nm+"<<>>"+typ+"<<>>"+ln+"<<>>"+dr+"<<>>"+out+"<<>>"+must+"<<>>"+cmd1+"<<>>"+cmd2
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W1SCRPRM(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)

  if ( a == "1" )
  {
   var to=HrefWithoutFirst(parent)
   parent.location.replace(to)
   return
  }

  alert(a)
}

function Back()
{
}

function UnLoad()
{
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()" onUnload="UnLoad()" >
 <%@ include file="w1toltip.jsp" %>

 <m:exec expr='D ^W1SCRPRM($G(%ARG("SUG")),$G(%ARG("NOM")))' /> 

 <iframe name="cwindow" id="ifrcolor" class="ifr"></iframe>
</body>

</m:session>
</html>











































































