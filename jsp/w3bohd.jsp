<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS S %W1LNG=$$GET^%W1PRM("LNG") S:%W1LNG["UNDEF" %W1LNG="H"' />
<%@ include file="w1jbarg.jsp" %>

<script>
function ToItems()
{
  var it=document.getElementById("items")
  if (it.selectedIndex==1)
   {
    parent.bd.location.replace("w3prted.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />")
   }
  else if (it.selectedIndex==2)
   {
    parent.bd.location.replace("w3kvzed.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />")
   }
  else if (it.selectedIndex==3)
   {
    parent.bd.location.replace("w3kvped.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />")
   }
  else if (it.selectedIndex==4)
   {
    parent.bd.location.replace("w3kvsded.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />")
   }
  else if (it.selectedIndex==5)
   {
    parent.bd.location.replace("w3prsded.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />")
   }
  else if (it.selectedIndex==6)
   {
    parent.bd.location.replace("w3ptsed.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />")
   }
  else if (it.selectedIndex==0)
   {
    parent.bd.location.replace("w3stam.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />")
   }
}

function ToReceivedOrders()
{
 parent.bd.location.replace("w3rcv.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />")
}

function ToSendOrders()
{
 parent.bd.location.replace("w3snd.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />")
}


</script>

</head>
</head>

<body>
<div align="center" >
<table dir="<m:out expr='$$^%W1DIR' />" style="position:absolute;top:0" >
 <tr>
  <td onClick='ToReceivedOrders()'
    style="cursor:pointer;color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)'/>;font-size:<m:out expr='$$^W3FSZ'/>"
     onMouseOver="this.style.color='blue'" onMouseOut="this.style.color='<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)'/>'"
  > 
    <m:out expr='$$^%W1DICT("RECEIVEDORDERS")' />
  </td>
  <td>&nbsp;|&nbsp;</td>
  <td onClick='ToSendOrders()'
     style="cursor:pointer; color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ'/>"
     onMouseOver="this.style.color='blue'" onMouseOut="this.style.color='<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />'"
  >
    <m:out expr='$$^%W1DICT("SENDORDERSPROTOCOL")' />
  </td>
  <td>&nbsp;|&nbsp;</td>
  <td style="color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ' />" valign="top" ><m:out expr='$$^%W1DICT("ITEMSYSTEM")' /></td>
 </tr>
 <tr>
  <td>&nbsp;</td>
  <td>&nbsp;</td>
  <td>&nbsp;</td>
  <td>&nbsp;</td>
  <td><select id="items" onChange="ToItems()">
       <option><m:out expr='$$^%W1DICT("CHOICEOPTION")' /></option>
       <option><m:out expr='$$^%W1DICT("ITEMSTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("ITEMSGROUPTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("GROUPITEMSTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("ITEMSGROUPORDERING")' /></option>
       <option><m:out expr='$$^%W1DICT("ITEMSORDERING")' /></option>
       <option><m:out expr='$$^%W1DICT("ITEMADDSTABLE")' /></option>
      </select>
  </td>
 </tr> 
</table>
</div>
</m:session>
</body>
</html>

