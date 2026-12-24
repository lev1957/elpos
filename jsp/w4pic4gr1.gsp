<html>
<!-- -------------------- w4pic4gr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DLKP")' />
</m:if>
<m:exec expr='D ^W3CSS,^W4CSS' />

<head>
<script>
<%@ include file="w1proc.jsp" %>

function ShowPictures(gr)
{
 var to="w4pic4gr1.jsp?JB="+GetJB()+"&GR="+gr
 CallIfr(to,"ifr",self,10,"80%","80%","10%","10%")
}

function Back()
{
}

function OnLoad()
{
}

</script>
</head>
<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifr')" >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("PICTURES4GROUPS")' />

   </td>
  </tr>
  </table>
 </div>

 <m:exec expr='D ^W4PIC4GR' />


 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>

