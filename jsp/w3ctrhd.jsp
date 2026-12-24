<html>
<head>
<!-- --------------------- W3CTRHD.JSP --------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS D PUT^%W1PRM("MSD",$G(%ARG("MSD"))) S %W1LNG=$$GET^%W1PRM("LNG") S:%W1LNG["UNDEF" %W1LNG="H"' />

<script>
<%@ include file="w1procg.jsp" %>

function TdChangeColor(nomtd)
{
 var t=GetId("menu")
 var i
 if ( t== null || t== undefined) return ;
 for ( i=0 ; i < t.rows[0].cells.length ; i++ )
 {
   if ( i== nomtd)
    {
     t.rows[0].cells[i].style.borderBottom="2px solid <m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />"
    }
    else
    {
     t.rows[0].cells[i].style.borderBottom="0px"
    }
 }
}

function ToCityTable(nomtd)
{
 parent.bd.location.replace("w3ctyed.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />")
 TdChangeColor(nomtd)
}

function ToCityDistrictsTable(nomtd)
{
 parent.bd.location.replace("w3azred.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />")
 TdChangeColor(nomtd)
}

function ToDistrictStreetsTable(nomtd)
{
 var to="w3azsed.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />"
 parent.bd.location.replace(to)
 TdChangeColor(nomtd)
}

function Back()
{
 parent.location.replace("w3msdrg.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&MSDR=<m:out expr='$$GET^%W1PRM("MSDR")' />")
}

var cnt=0
var sec=0 

function AddCnt()
{
 cnt=cnt+1
 return cnt
}

function OnLoad()
{
}
</script>

</head>

<body onLoad='OnLoad()'>
<div align="center" >

<table dir="<m:out expr='$$^%W1DIR' />" width="70%" border="0" >
 <tr>
   <td width="30%">&nbsp;</td>
   <td style="font-size:<m:out expr='$$^W3FSZ(18)'/>">
    <span><m:out expr='$$H2U^%L1FRM($$NAME^W3MSD(%ARG("MSD")))_" - "_$$^%W1DICT("DELIVERYDISTRICTS")' /></span>
   </td>
   <td width="20%">&nbsp;</td>
 </tr>
</table>


<table id="menu" dir="<m:out expr='$$^%W1DIR' />" width="70%" border="0" >
 
 <tr>
   <td>&nbsp;</td>
   <td onClick='ToCityTable(1)'
     style="cursor:pointer;color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)'/>;font-size:<m:out expr='$$^W3FSZ'/>"
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)'/>'"
   >
   <m:out expr='$$^%W1DICT("CITYTABLE")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToCityDistrictsTable(3)'
     style="cursor:pointer;color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)'/>;font-size:<m:out expr='$$^W3FSZ'/>"
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)'/>'"
   >
   <m:out expr='$$^%W1DICT("CITYDISTRICTSTABLE")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToDistrictStreetsTable(5)'
     style="cursor:pointer;color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)'/>;font-size:<m:out expr='$$^W3FSZ'/>"
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("DISTRICTSTREETSTABLE")' />
   </td>

   <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
 </tr>
</table>
</div>
</m:session>
</body>
</html>

