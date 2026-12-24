<html>
<!-- -------------------- w4pcbigtm.jsp --------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function OnLoad()
{
  var prm="w4pcbigtm.OnLoad"
  var next=<m:serverExec expr='S NX=$O(@$$^W4MAIN("TMPBIGTM")@("")) S:NX="" NX="<PUSTO>" W NX' varName='PRM' varValue='prm' />
  next=Trim(next)
  //alert("w4pcbigtm.OnLoad.next="+next)
  if ( next == "<PUSTO>" )
  {
   setTimeout('BackHref("HRFBACK")',6000)
   return
  }

  setTimeout('self.location.reload()',6000)
}

</script>
</head>

<body onLoad='OnLoad()' >
 <m:exec expr='D ^W4BIGTM' />
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































