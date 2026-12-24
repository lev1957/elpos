<html>
<head>
<title>Create & update table</title>
<!-- ---------------- W4ADDPAY --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4RPRABS1" D ^%W1ARG,^W3CSS' />

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1proc.jsp" %>

function ColJ()
{
 return Tbl().rows[0].cells.length
}

function Tbl()
{
 return GetId("Tbl")
}

function GetNom(i)
{
 var tb=Tbl()
 var tr=tb.rows[i]
 if ( tr == null || tr == undefined ) return ""
 if ( tr.id == null || tr.id == undefined ) return ""
 var trid=tr.id
 return trid.substr(4)
}

function Back()
{
 if ( BackHref("HRFAP") ) return

 var to="w4addpayask.jsp?JB="+GetJB()
 self.location.replace(to)
}

function Save()
{
 var tbl=Tbl()
 var cause,prm="" 
 for ( i=1 ; i < tbl.rows.length ; i++ ) 
 {
   oved=tbl.rows[i].id
  if ( oved !== "" && oved !==" " )
  { 
   prm=prm+oved+"~"+GetVl("mkdm"+oved)+"~"+GetVl("bonus"+oved)+"~"+GetVl("shon"+oved)+";"+GetVl("cmnt"+oved)
  }
 }
 prm=prm.substr(0,prm.length-1)
 //alert("prm="+prm)
 var a=<m:serverExec expr='D SAVE^W4ADDPAY W 1' varName='PRM' varValue='prm' />
 MsgA("SAVED")
 Back()
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W4ADDPAY' />
</m:session>
</body>
</html>





