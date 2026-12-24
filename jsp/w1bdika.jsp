
<!-- -------------------- w1bdika.jsp ---------------- -->
<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S MSD=$$GETP^%W1PRM("MSD") D ^W3CSS' /> 

<script>
<%@ include file="w1prcg.jsp" %>

function OnKeyDown(ev)
{
 var cd=event.keyCode
 //alert("cd="+cd)
 var vl= document.getElementById("inp2").value
 document.getElementById("inp2").value = vl+cd+" "
}

function Clear()
{
 document.getElementById("inp1").value = ""
 document.getElementById("inp2").value = ""
 document.getElementById("inp1").focus()
}

function Back()
{
 BackHref("HRFB")
}
</script>

<body onLoad='document.getElementById("inp1").focus()' >
 <table class="hdvw" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />"
     style="font-size:<m:out expr='$$^W3FSZ(16)' />" 
   >
    <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
    <m:out expr='$$^%W1DICT("SCANERTEST")' />
   </td>
  </tr> 
 </table>

<p>
<input id="inp1" onKeyDown="OnKeyDown(event)" />
</p>
<p>
<input id="inp2" size="80" readonly="readonly">
</p> 
<button onClick="Clear()">Clear</button>
&nbsp;&nbsp;
<button onClick="Back()">Back</button>
</body>
</m:session>
</html>






