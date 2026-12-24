<html>
<head>
<title>Create & update "supplier-items" prices list</title>
<!-- ---------------- W4SPKMHR --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4SPKMHR" D ^%W1ARG K ^TMPLAST(JB)' />

<m:exec expr='S EEFROM="W4SPKMHR" D ^W3CSS' />

<%@ include file="w4spkmhsize.jsp" %>

<style>
 #dhtmltooltip{
   position: absolute;
   width: 180px;
   height: 20px;
   border: 1px solid #B30101;
   padding: 0px;
   background-color: White;
   visibility: hidden;
   z-index: 100;
   font-family: Arial;
   font-size: "_$$^W3FSZ(11)_";
   text-decoration: none;
   color: #000000;
   filter: progid:DXImageTransform.Microsoft.Shadow(color=gray,direction=135);
  }

 #dhtmlpointer{
   position:absolute;
   left: -10px;
   z-index: 101;
   visibility: hidden;
  }

</style>
<script>

<m:exec expr='D PARSE^%W1JS,FORMAT^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>
<%@ include file="w4itcard.jsp" %>

function OpenPrice(cd,prc,disc,pr)
{
  if ( typeof pr == 'undefined' ) pr=""

  if ( pr == 'I' )
  {
   var prcvl=GetNumHTML(prc+cd)
   var discvl=GetNumHTML(disc+cd)
   var a=Format(prcvl*(100-discvl)*.01,2)
  }
  else
  {
   var prcvl=GetVl(prc+cd)
   var discvl=GetVl(disc+cd)
   var a=Format(prcvl*(100-discvl)*.01,2)
  }
  //alert("disc="+disc+"  discvl="+discvl)
  a=" "+Txt4Msg("PRICEAFTERDISCOUNT")+" : "+a
  ddrivetip(a)
}

function ClosePrice()
{
 hideddrivetip()
}

function OnClickActive(cd)
{
 var vl=GetVl("lopail"+cd)
 var prm="w4spkmhr.OnClickActive;"+cd+";"+vl
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETACT^W4SPKMH(PRM) W 1' varName='PRM' varValue='prm' /> 
 setCookie("CHNSPKMH"+GetJB(),'1','1')
}

function OnLoad()
{
}
</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='S %ARG("OFFSETXPOINT")=-90' />
<m:exec expr='S %ARG("OFFSETYPOINT")=+15' />

<%@ include file="w1toltip.jsp" %>

<m:exec expr='D ^W4SPKMH' />
</m:session>
</body>
</html>




