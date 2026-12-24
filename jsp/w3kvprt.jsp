<html>
<head>
<title>Create & update groups table</title>
<!-- ---------------- W3KVPRT --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3KVPRT" D ^%W1ARG,^W3CSS' />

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
    Id="chprt"+n
    GetId(Id).checked=vl
  } 
}

function ClickChkTbl(el)
{
  var tb=GetId("TblPrt")
  if ( el.checked ) { FillChkTb(tb,true) }
  else { FillChkTb(tb,false) }
}

function OnLoad()
{
 var checkboxes = document.querySelectorAll('input[type="checkbox"][id^="chn"]');

 checkboxes.forEach(checkbox => {
  checkbox.addEventListener("click", function(event) {
    ClickCheckBox(event);
  });
 });
}
</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3KVPRT' />
</m:session>
</body>
</html>











