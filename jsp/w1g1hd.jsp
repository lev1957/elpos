<html>
<!-- -------------------- w1g1hd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function Error(msg)
{
 //alert("Error.msg="+msg)
 var ind=ParseTxt(msg,"~",4,4)
 ind=ind.replace(/0g/g,"")
 var msg1=ParseTxt(msg,",",1,3)+"<br>I="+ParseTxt(msg,"~",3,3)+" "+ind //+" CONT="+ParseTxt(msg,"\\",5)

 var elmsg=GetId("msg")
 if ( !elmsg ) return 

 elmsg.style.display="block"

 elmsg.innerHTML=msg1
 var to=parent.ed.location.href
 parent.ed.location.replace(to)
}

function Back()
{
   BackHref("REPBACK",parent)
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> </span>
     Global : <m:out expr='$$GLOB^%W1G($G(%ARG("GLOB")))' />

   </td>
  </tr>
  </table>
<!--
  <div id="msg" style="display:none;font-size:<m:out expr='$$^W3FSZ(9)' />" >
  </div>
-->
 </div>

</m:session>
</body>
</html>


















































































































































































