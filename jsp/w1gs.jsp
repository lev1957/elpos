<html>
<!--  ----------- w1gs.jsp ------------- -->      
<head>
<title>Programm editor</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W1ED" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1GR")' />
</m:if>
<m:exec expr='D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1procg.jsp" %>

function OnKeyPress(ev)
{
 if ( ev.keyCode == 13 ) Edit()
 if ( ev.which == 13 ) Edit()
}

function Save()
{
 var glob=GetVl("glob")
 if ( glob == "" )
 {
  alert("Global must be filled !") 
  return
 }

 var file=GetVl("file")
 if ( file == "" )
 {
  alert("File must be filled !") 
  return
 }

 file=file.replace(/\%/g,"_")
 GetId("msg").innerHTML="Wait ..."

 setTimeout(function(){Save1(glob,file)},500)
}

function Save1(glob,file)
{
 var prm="w1gs.Save;"+glob+";"+file
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S W1GS("GLOB")=$P(PRM,";"),W1GS("FILE")=$P(PRM,";",2) D ^W1GS W !!,"Done"' varName='PRM' varValue='prm' />
 //alert(a)
 GetId("msg").innerHTML=""
}

function Back()
{
 if (BackHref("HRFB")) return
 var to="w1u.jsp?JB="+GetJB() 
 self.location.replace(to)
}

function OnLoad()
{
 SaveScrSize()
 GetId("glob").focus()
}

</script>

</head>

<body class="bodybg" onLoad="OnLoad()" onKeyPress="OnKeyPress(event)" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />;border:double 4px lightgrey" width="100%" >
  <tr>
   <td dir="LTR">
    Global to save ( if Set then 'S-' before ) : <input id="glob" type="text" maxlength="12" onKeyUp="EnglishOnly(event,'glob')" >
    &nbsp;&nbsp;&nbsp;&nbsp;

    Save to File : <input id="file" type="text" size="30" onKeyUp="EnglishOnly(event,'file')" >

    &nbsp;&nbsp;&nbsp;&nbsp;
    <input type="button" value="Save" onClick="Save()" >
   </td>
   <td width="20%" ></td> 
   <td>
    <input type="button" value="Back" onClick="Back()" >
   </td>
  </tr> 
 </table>
 <br><br><br> 
 <div id="msg" style="text-align:center;font-size:<m:out expr='$$^W3FSZ(16)' />" >
 </div>
</m:session>

</body> 
</html>


















































































