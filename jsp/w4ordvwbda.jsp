
<html>
<!-- -------------- w4ordvwbda.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4HZORDVWBDA" S:$G(%ARG("COMPRADD"))="" %ARG("COMPRADD")=(+$$OPENADD^W4PRM=0!($G(%ARG("VIEW"))=2))' />
<m:exec expr='S EEFROM="W4HZORDVWBDA" S:$G(%ARG("COMPRDEL"))="" %ARG("COMPRDEL")=1 D ^%W1ARG,^W4CSS D TMPS^W4MENU K @TMPS@(2) S @TMPS@(2,"LAST")=1' />

<%@ include file="w3dhtml.jsp" %>

<script type="text/javascript" >

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4soadim.jsp" %>

function ShowMenu()
{
 var to="w4ordvwfn.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />"
 parent.fn.location.replace(to)
}

function OpenAdd()
{
 self.location.replace("w4ordvwbda.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />&COMPRADD=0&COMPRDEL=<m:out expr='$G(%ARG("COMPRDEL"))' />")
}

function CloseAdd()
{
 self.location.replace("w4ordvwbda.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />&COMPRADD=1&COMPRDEL=<m:out expr='$G(%ARG("COMPRDEL"))' />")
}

function OpenDel()
{
 var to="w4ordvwbda.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />&COMPRDEL=0&COMPRADD=<m:out expr='$G(%ARG("COMPRADD"))' />"
 //alert("w4ordvwbda.CloseDel: to="+to)
 self.location.replace(to)
}

function CloseDel()
{
 var to="w4ordvwbda.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />&COMPRDEL=1&COMPRADD=<m:out expr='$G(%ARG("COMPRADD"))' />"
 //alert("w4ordvwbda.CloseDel: to="+to)
 self.location.replace(to)
}

function LineDown()
{
 var prm="w4ordvwbda.LineDown"
 var a=<m:serverExec expr='W $$LNDN^W4ORDVW' varName='PRM' varValue='prm' />
 if ( a== '0' ) { return ;}
 var ifr=document.getElementById("ifrbd")
 frsrc(ifr)
}

function LineUp()
{
 var prm="w4ordvwbda.LineUp"
 var a=<m:serverExec expr='W $$LNUP^W4ORDVW' varName='PRM' varValue='prm' />
 if ( a== '0' ) { return ;}
 var ifr=document.getElementById("ifrbd")
 frsrc(ifr)
} 

function PageDown()
{
 var prm="w4ordvwbda.PageDown"
 var a=<m:serverExec expr='W $$PGDN^W4ORDVW' varName='PRM' varValue='prm' />
 if ( a== '0' ) { return ;}
 var ifr=document.getElementById("ifrbd")
 frsrc(ifr)
}

function PageUp()
{
 var prm="w4ordvwbda.PageUp"
 var a=<m:serverExec expr='W $$PGUP^W4ORDVW' varName='PRM' varValue='prm' />
 if ( a== '0' ) { return ;}
 var ifr=document.getElementById("ifrbd")
 frsrc(ifr)
} 

function ShowDisc()
{
  var to="w4payvw.jsp?JB="+GetJB()+"&VT=6&VZ=SHOWONLY&SHOW=1&ORDVW=1"
  CallIfr(to,"ifr",self,100,"70%","60%","15%","10%")
}

function OnLoad()
{
}

function frsrc(fr)
{
 fr.src="w4ordvwbd.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />&COMPRADD=<m:out expr='$G(%ARG("COMPRADD"))' />&COMPRDEL=<m:out expr='$G(%ARG("COMPRDEL"))' />"
}

</script>
</head>

<body onLoad="OnLoad()">

<%@ include file="w1toltip.jsp" %>

<iframe name="cwindow" id="ifrbd" class="ifr" 
 style="width:98%;height:75%;top:12px;left:1%;background-color:white;visibility:visible"
 src="w4ordvwbd.jsp?JB=<m:out expr='+$G(JB)' />&ORD=<m:out expr='$G(%ARG("ORD"))' />&COMPRADD=<m:out expr='$G(%ARG("COMPRADD"))' />&COMPRDEL=<m:out expr='$G(%ARG("COMPRDEL"))' />"
> 
</iframe>

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

<m:exec expr='D KB^W4ORDVW' />

</m:session>
</body>
</html>

































































































































































































































































































































































































