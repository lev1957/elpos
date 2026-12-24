<html>
<!-- -------------------- wmrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 .wmrep {
   height:40px;
   font-family:Tahoma,Arial;
   font-size:14pt;
   color:blue; 
   cursor:pointer; 
 }
</style>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="wmproc.jsp" %>

function ClickRep(n)
{
 var to="wmrepvw.jsp?JB="+GetJB()+"&INDEX="+n+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
} 

function Back()
{
  //alert("wmrep.Back()")
  BackHref("HRFMP")
}

function OnUnload()
{
 var prm="wmshowcb.Unload"
 var a=<m:serverExec expr='K @$$^W4MAIN("VRM") W 1' varName='PRM' varValue='prm' /> 
}

</script>

</head>

<body onUnload="OnUnload()" >

 <m:exec expr='D ^WMREP' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































