
<html>
<!--  ----------- w1u.jsp ------------- -->      
<head>
<title>Utilities</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4SYSPRM" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1U")' />
</m:if>
<m:exec expr='S EEFROM="W4SYSPRMM" D ^W3CSS' /> 
<m:exec expr='S EEFROM="W4SYSPRMM" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W4SYSPRMM" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1procg.jsp" %>

function MyIP()
{
 MsgA("MYADDRESSIS","<m:out expr='%REM' />")
}

function BashCommands()
{
 Do("w1shell")
}

function MumpsCommands()
{
 Do("w1cmd")
}

function ProgrammEditor()
{
 Do("w1ed")
}

function JSPEditor()
{
Do("w1js")
}

function FileEditor()
{
Do("w1fled")
}

function GlbEditor1()
{
 Do("w1g")
}

function GlbEditor2()
{
 Do("w1gled")
}

function FindFiles()
{
 Do("w1fnd")
}

function LinuxCommands()
{
 Do("w1lincom")
}

function ReportGenerator()
{
 Do("w1pcz")
}

function TableGenerator()
{
 Do("w1t")
}

function ScreenEditor()
{
 Do("w1scr")
}

function Dictionary()
{
 Do("w1dict")
}

function RoutineRestore()
{
 Do("w2rr")
}

function GlobalRestore()
{
 Do("w1gr")
}

function GlobalSave()
{
 Do("w1gs")
}

function Do(to)
{
 var hrf=self.location.href
 if ( hrf.indexOf("?") < 0 ) hrf=hrf+"?JB="+GetJB()
 PutHrf("HRFB-S",hrf)
 to=to+".jsp?JB="+GetJB()
 self.location.replace(to)
}

function TomSt()
{
 Do("w1tomst")
}

function OnLoad()
{
}

</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <m:exec expr='D ^%W1HD("UTILITIES")' />
 <m:exec expr='D ^%W1WEBMN("UTI")' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>


</body> 
</html>


















































































