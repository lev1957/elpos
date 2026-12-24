<html>
<head>
<!-- ---------------- W3LKHSRV --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG" />

<m:exec expr="D ^%W1ARG,^W3CSS" />
<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1proc.jsp" %>
<%@ include file="w1tbl.jsp" %>

function ClickDlvFree(custnmb)
{
 var elid="dlv"+custnmb
 var el=GetId(elid)
 if ( el== null || el == undefined ) return ;
 if (el.checked) { vl='1' ;}
 else { vl = '0' }
 var prm="w3lkhsrv.ClickDlvFree;"+custnmb+";"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETDLVFREE^W3LKHSRV(PRM) W 1 ' varName='PRM' varValue='prm' />
 Changed(custnmb)
}

function ClickCredPerm(custnmb)
{
 var elid="cred"+custnmb
 var el=GetId(elid)
 if ( el== null || el == undefined ) return ;
 if (el.checked) { vl='1' ;}
 else { vl = '0' }
 var prm="w3lkhsrv.ClickCredPerm;"+custnmb+";"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETCREDIT^W3LKHSRV(PRM) W 1 ' varName='PRM' varValue='prm' />
 Changed(custnmb)
}

function ClickHbMail(custnmb)
{
 var elid="hbmail"+custnmb
 var el=GetId(elid)
 if ( el== null || el == undefined ) return ;
 if (el.checked) { vl='1' ;}
 else { vl = '0' }
 var prm="w3lkhsrv.ClickHbMail;"+custnmb+";"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETHBMAIL^W3LKHSRV(PRM) W 1 ' varName='PRM' varValue='prm' />
 Changed(custnmb)
}

function Changed(custnmb)
{
 var elid="cng"+custnmb
 var el=GetId(elid)
 if ( el== null || el == undefined ) return ;
 el.checked=true
}

function Vsv()
{
 var to="w3lkhsrv.jsp?JB=<m:out expr="$G(JB)" />&MSD=<m:out expr='$G(%ARG("MSD"))' />"
 parent.par.location.replace(to)
}

function OnLoad()
{
 InputClickListener("LKHSRV")
} 
</script>
</head>

<body onLoad="OnLoad()" >
<m:exec expr='D ^W3LKHSRV' />
</m:session>
</body>
</html>




