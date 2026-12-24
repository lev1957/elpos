<html>
<!-- ----------- w4detnotvw.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<link rel="stylesheet" href="./jqw/styles/jqx.base.css" type="text/css" />
<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
<meta name="viewport" content="width=device-width, initial-scale=1 maximum-scale=1 minimum-scale=1" />

<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>
 <m:exec expr='D BTNRND^W3CSS' />
</style>

<script>
<%@ include file="w1prcg.jsp" %>

function Print()
{
 GetId("divbut").style.visibility="hidden"
 self.print()
 Close()
}

function Close()
{
  parent.ifrHide("MUST")
}

function OnLoad()
{
} 

function OnUnload()
{ 
} 
</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" >

 <m:exec expr='D SHOW^W4DETNOT($G(%ARG("ORD")))' />

</m:session>
</body>
</html>



