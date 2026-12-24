
<html>
<!--  ----------- w4sysprmc.jsp ------------- -->      
<head>
<title>Queries And Reports</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4SYSPRM" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SYSPRM")' />
</m:if>
<m:exec expr='D ^W3CSS' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1procg.jsp" %>

function SvHrf()
{
 PutHrf("HRFPRMDEF","w4sysprmc.jsp?JB="+GetJB())
}

function SvHrfB()
{
 PutHrf("HRFB","w4sysprmc.jsp?JB="+GetJB())
}

function PasswordsDefinition()
{
 var to="w4siscc.jsp?JB="+GetJB()
 self.location.replace(to)
}

function WorkClockDefinition()
{
 SvHrf()
 self.location.replace("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4LEVIN&HD=WORKCLOCKDEFINITION&FIRST=1")
}

function MapParameters()
{
 SvHrfB()
 //self.location.replace("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMMAP&HD=MAPPARAMETERS&FIRST=1")
 var to="w4sp.jsp?JB="+GetJB()+"&GLOB=W4MAPPRM&SCR=W4MAPPRM&FIRST=1"
 self.location.replace(to)
}

function MyAddress()
{
 MsgA("MYADDRESSIS","<m:out expr='%REM' />")
}

function DevicesDefinition()
{
 PutHrf("HRFBACK-S","w4sysprmc.jsp?JB="+GetJB())
 self.location.replace("w4sp.jsp?JB="+GetJB()+"&SCR=W4DEV&GLOB=[W4MAIN]TMPDEV&FIRST=1")
}

function PosDefinition()
{
 PutHrf("HRFBACK-S","w4sysprmc.jsp?JB="+GetJB())
 self.location.replace("w4sp.jsp?JB="+GetJB()+"&GLOB=PLUK&FIRST=1")
}

function BusinessParameters()
{
 SvHrfB()
 self.location.replace("w4lkhprm.jsp?JB="+GetJB())
}

function BusinessWorkTime()
{
 SvHrfB()
 self.location.replace("w4resttime.jsp?JB="+GetJB())
}

function PswOk(lvl)
{
 //alert("LVL="+lvl) 

 if ( lvl == "ADMINPSW" )
 {
  self.location.replace("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMADM&HD=ADMINPARAMETERS&FIRST=1")
  return
 }

 self.location.replace("w4rpr.jsp?JB="+GetJB())
}

function Back(opt)
{
 self.location.replace("w3stam.jsp?JB="+GetJB())
}

function OnLoad()
{
}


</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
    <m:out expr='$$^%W1DICT("SYSTEMPARAMETERS")' />
   </td>
  </tr> 
 </table>

  <m:exec expr='D ^%W1WEBMN("SYSPRMC")' />
</m:session>

</body> 
</html>


















































































