<html>
<!--   ------------------- w4ordvwbt.jsp -------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4ORDVWBT" D ^%W1ARG,^W4CSS' />
<%@ include file="w3dhtml.jsp" %>

<script>

<m:exec expr="D FORMAT^%W1JS" />
<%@ include file="w1procg.jsp" %>

function Set(Vl,ID)
 { 
  Vl=Vl+"";
  var sum=document.getElementById(ID);
  if (sum===null) {return;}
  if (sum===undefined) {return;}
  sum.readOnly=true
  sum.value=Format(Vl,2);
 }

function ShowMenu()
{
 //alert("ShowMenu")
 var hrf=HrefWithoutFirst(parent)
 //alert("hrf="+hrf)
 parent.location.replace(hrf)
}

function ShowDisc()
{
  var pord=parent.ord
  if ( pord !== null && pord !== undefined ) pord.ShowDisc()
}

function OnLoad()
{
}

</script>
</head>

<body class="hdord" onLoad="OnLoad()" >
<%@ include file="w1toltip.jsp" %>

<m:exec expr='H .1 D ^W4ORDVBT' />
</m:session>

</body>
</html>























