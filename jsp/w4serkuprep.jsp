<html>
<!-- -------------------- w4serkuprep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CPZREP")' />
</m:if>
<m:exec expr='S EEFROM="W4CPZREP" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<%@ include file="w3dhtml.jsp" %>

<style>
td,span { 
 white-space:normal;
 word-wrap:break-word;
 word-break: break-word
}
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4search.jsp" %>

function Print()
{
   var divbut=GetId("divbut")

   if ( divbut !== null && divbut !== undefined ) 
    { divbut.style.visibility = "hidden" }

   self.print()
   //setTimeout("Back()",2000)
} 

function Print2Small()
{
 var prm='w4serkuprep.Print;<m:out expr='$G(%ARG("DAT"))' />;<m:out expr='$G(%ARG("OPT"))' />'
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PRINT^W4SERKUP(PRM) W 1' varName='PRM' varValue='prm' />

 MsgA("REPORTSENDED2PRINTER")
} 

function Back()
{
   //self.location.replace("w4serkup.jsp?JB="+GetJB()+"&IND=<m:out expr='$P($G(%ARG("DAT")),";",2)' />")
  parent.Close()
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' style='background-color:white;user-select:none' >

 <div align="center">

  <m:exec expr='D ^%W1HD("SERKUPREPORT")' />
  <br />

  <m:exec expr='D ^W4SERKUP($G(%ARG("DAT")))' />
<script>
   var mrq=GetId("mrq",parent)
   if (mrq) mrq.style.visibility="hidden"
  </script> 
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































