<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<!-- --------------- W4MSDLST.JSP ----------- -->

<title>Restaurants list</title>

<m:exec expr='D ^W3CSS,^%W1ARG' />

<style>

 body {
   <m:exec expr='D ^W4BGBODY D KILL^%W1PRM("NMB"),KILL^%W1PRM("HZM")' />
   <m:out expr='$$BG^W4BGBODY' />
 }

.tdmsd1 {
    <m:if expr='$$^%W1DIR="LTR"' >
     padding-left:<m:out expr='$$KF^W3CSM(21)' />px
    </m:if>

    <m:if expr='$$^%W1DIR="RTL"' >
     padding-right:<m:out expr='$$KF^W3CSM(21)' />px
    </m:if>
   }

   <m:exec expr='D ^W3CSM' />
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3dlvbut.jsp" %>

var winent=null ;

function Back2Menu()
{
 BackHref("HRFOP")
}
 
function OnLoad()
{
 UpdateTime()
 var ifr=GetId("ifrmsd")
 var to="w5msd.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
 to=to+"&MKBL=<m:out expr='$G(%ARG("MKBL"))' />"
 to=to+"&CALLCENTER=2"

 ifr.style.left="5%"
 ifr.style.top="15%"
 ifr.style.width="90%"
 ifr.style.height="82%"
 ;
 ifr.src=to
 ifr.style.visibility="visible"
}
</script>
</head>

<body onLoad="OnLoad()" >

<m:exec expr='D HDCC^W3MSD' />

<table dir="<m:out expr='$$^%W1DIR' />" cellspacing="5px" cellpadding="2px"
>
 <tr>
  <m:exec expr='N W4MSDLST S W4MSDLST="" D BTNSRV^W3ORDDET' />
  <m:exec expr='D BTNBACK^W3ORDDET' />
 </tr> 
 
</table>
<iframe id="ifrmsd" class="ifr" />

</m:session>
</html>


































