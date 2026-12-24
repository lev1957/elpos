<html>
<head>
<title>Groups table</title>
<!-- ---------------- W4GR --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

function FillChkTb(tb,vl)
{ 
  var i,Id,n
  for ( i=1 ; i < tb.rows.length ; i++ )
  {
    n=tb.rows[i].cells[0].id
    n=n.substr(2)
    //alert("n="+n)
    Id="chgr"+n
    GetId(Id).checked=vl
  } 
}

function ClickChkTbl(el)
{
  var tb=GetId("TblGr")
  if ( el.checked ) { FillChkTb(tb,true) }
  else { FillChkTb(tb,false) }
}

function OnLoad()
{
}
</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W4GR' />
</m:session>
</body>
</html>




