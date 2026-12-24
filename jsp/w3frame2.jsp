<!-- -------------------- w3frame2.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<script>

var myFrame = top.frames[0];
myFrame.onkeydown = keyboardHandler;

function keyboardHandler(e) {
    if (!e && event) {
        e = event; //For handling the event in IE
    }
    if (!e && myFrame.contentWindow.event) {
        e = myFrame.contentWindow.event; //For handling event in IE6 from insid
     }

     if (e) {
      //alert("e="+e)
     }
}
 </script>
</head>

<body onKeyDown="keyboardHandler(event)" >
<table>
 <tr>
  <td>BOTTOM</td>
 </tr>
</table> 
</body>
</m:session>



