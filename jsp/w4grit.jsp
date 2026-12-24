
<html>
<!-- --------------------- W4GRIT ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
 <m:exec expr='D CLRUR^W4MENU' />

<head>

<m:exec expr='D INIT^W4GRIT'  />

<script>
<%@ include file="w1prcg.jsp" %>
<%@ include file="w4proc.jsp" %>

function OnLoad()
{
 //alert("w4grit.ifrtsf="+GetId("ifrtsf"))
}

</script>
</head>

<body onLoad="OnLoad()" > 

<table id="TblGrIt" align="center" cellspacing=0 style="position:absolute;left:0;top:0;width:100%;height:100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr style="height:41%" >
  <td>
   <iframe style="width:99%;height:99%;border:1px" scrolling="no" name="tfr" id="idtfr"
    src ="w4hztfr.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$$^W4CDKV' />&SRCH=<m:out expr='$G(%ARG("SRCH"))'/>&FIRST=1"
   > 
   </iframe>
  </td>
 </tr>

 <tr>
  <td>
   <iframe style="width:99%;height:99%;border:1px" scrolling="no"
    name="prt" id="idprt"
   >
   </iframe>
  </td>
 </tr>
</table>

<iframe name="ifrtsf" id="ifrtsf" class="ifr"></iframe>
<iframe name="ifrcmnt" id="ifrcmnt" class="ifr"></iframe>

</body>
</m:session>
</html>





































































