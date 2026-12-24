<html>
<!-- -------------------- w4shvrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SHVREP")' />
</m:if>
<m:exec expr='S EEFROM="W4SHVREP" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S:+$G(MSD)=0 MSD=$$GET^%W1PRM("MSD")' />

<script>

<%@ include file="w1proc.jsp" %>

var bgold=""

function ShowDetails(el,asm)
{
 var tb=GetId("tbshd")
 var i
 
 for ( i=1 ; i< tb.rows.length-1 ; i++ )
 { tb.rows[i].style.backgroundColor=bgold }

 bgold=el.style.backgroundColor
 el.style.backgroundColor="eeeeee" // "lightblue"

 var to="w4repshv.jsp?JB="+GetJB()+"&ASM="+asm+"&FIRST=1"
 //alert("ShowDetails: to="+to)
 CallIfr(to,"ifr",self,1000,"90%","90%")
}

function Print()
{
   var divbut=GetId("divbut")

   if ( divbut !== null && divbut !== undefined ) 
    { divbut.style.visibility = "hidden" }

   self.print()
   setTimeout(function(){Back()},PRINTDELAY)
} 

function Back()
{
   self.location.replace("w4shv.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />")
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown="ifrHide('MUST')" >

 <div align="center">

 <m:exec expr='D ^%W1HD("SHVAREPORTS")' />
  <br />
  <m:exec expr='D ^W4SHVREP($G(%ARG("MEDAT")),$G(%ARG("ADDAT")))' />

 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































