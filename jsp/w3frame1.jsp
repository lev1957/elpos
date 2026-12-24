<!-- -------------------- w3frame1.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<script>
var event = top.frames.BOTTOM.event;

function OnLoad()
{
 document.getElementById("inp").focus()
}
</script>
</head>

<body onKeyDown="keyboardHandler(event)" onLoad="OnLoad()">
<table>
 <tr>
  <td>TOP</td>
 </tr>
</table> 
<input trpe="text" id="inp"> 
</body>
</m:session>


