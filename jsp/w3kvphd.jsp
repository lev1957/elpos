<html>
<!-- ----------------------- W3KVPHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3KVPHD" D ^%W1ARG,^W3CSS' /> 

<script>

<%@ include file="w1proc.jsp" %>

function Select(ID)
{
 var el=document.getElementById(ID);
 el.select();
}

function SearchDisable()
{
 var el=document.getElementById("SearchTbl");
 //alert("SubmDisable: el="+el)
 if (el===null) return;
 if (el===undefined) return;
 el.style.visibility="hidden"
}

function SearchEnable()
{
 var el=document.getElementById("SearchTbl");
 if (el===null) return;
 if (el===undefined) return;
 el.style.visibility="visible"
}

function KeyPress(VL)
{
 if (event.keyCode===13)
  {Search(VL);}
}

function ClickSrch()
{
 var VL;
 VL=document.getElementById("srcid");
 if (VL===null ) return;
 if (VL===undefined ) return;
 Search(VL.value);
}

function Search(VL)
{
  VL=U2L(VL)
  //alert("VL="+VL)
  parent.kvp.location.replace("w3kvpidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=&SRCH="+VL) 
}

function ShowKvp(VL)
{
  AskSave(false)
  parent.kvp.location.replace("w3kvpidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV="+VL) 
}

function OnLoad()
{
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="100%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />">
<tr>
<td width="25%" >
  <m:exec expr='S EEFROM="W3KVPHD" N FIRSTGR S FIRSTGR="" D GROUP^W3KVPIDK K FIRSTGR' />
</td> 
<td width="45%" style="font-size:<m:out expr='$$^W3FSZ(18)' />;text-align:left" >
 <m:exec expr='S EEFROM="W3KVPHD" W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("MENU")' />
</td>
<td>&nbsp;</td>
</tr></table>
</m:session>
</body>
</html>




