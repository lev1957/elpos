<html>
<head>
<!-- --------------------- W4COLORHD.JSP --------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS' />
<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>

function Stam()
{
 parent.bd.location.replace("w3stam.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
}

function TdChangeColor(nomtd)
{
 //alert("nomtd="+nomtd)
 var t=GetId("menu")
 var i
 if ( t== null || t== undefined) return ;
 for ( i=0 ; i < t.rows[0].cells.length ; i++ )
  {
   if ( i== nomtd)
    {
     t.rows[0].cells[i].style.borderBottom="2px solid <m:out expr='$$FRHDFLD^W3CSS($$COLOR^W3CSS)' />"
    }
    else
    {
     t.rows[0].cells[i].style.borderBottom="0px"
    }
  }
}

function Key()
{
 var prm="w3colorm.Key"
 var key=<m:serverExec expr='N A S A=$$GET^%W1PRM("W4SPVKEY") S:A="" A="<UNDEF>" D:(A["UNDEF")=0 PUT^%W1PRM("COLOR",A) W A' varName='PRM' varValue='prm' />
 //alert("KEY="+key)
 if ( key.indexOf("<UNDEF") > -1 ) key=''
 return ('&KEY='+key)
}

function DefHdColor()
{
 TdChangeColor(0)
 parent.bd.location.replace("w4spv.jsp?JB="+GetJB()+"&SCR=W4COLOR&GLOB=W4COLOR&FIRST=1"+Key())
} 

function DefGroupsPartitionColor()
{
 TdChangeColor(2)
 parent.bd.location.replace("w4spv.jsp?JB="+GetJB()+"&SCR=W4COLORG&GLOB=W4COLOR&FIRST=1"+Key())
} 

function DefItemsPartitionColor()
{
 TdChangeColor(4)
 parent.bd.location.replace("w4spv.jsp?JB="+GetJB()+"&SCR=W4COLORI&GLOB=W4COLOR&FIRST=1"+Key())
} 

function DefAddsPartitionColor()
{
 TdChangeColor(6)
 parent.bd.location.replace("w4spv.jsp?JB="+GetJB()+"&SCR=W4COLORA&GLOB=W4COLOR&FIRST=1"+Key())
} 

function DefOrdPartitionColor()
{
 TdChangeColor(8)
 parent.bd.location.replace("w4spv.jsp?JB="+GetJB()+"&SCR=W4COLORO&GLOB=W4COLOR&FIRST=1"+Key())
} 

function DefBotPartitionColor()
{
 TdChangeColor(10)
 parent.bd.location.replace("w4spv.jsp?JB="+GetJB()+"&SCR=W4COLORB&GLOB=W4COLOR&FIRST=1"+Key())
} 

function DefVwColor()
{
 TdChangeColor(12)
 parent.bd.location.replace("w4spv.jsp?JB="+GetJB()+"&SCR=W4COLORV&GLOB=W4COLOR&FIRST=1"+Key())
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

<body style="background-color:white;color:black" onLoad='OnLoad()'>
<div align="center" >

<table id="menu" dir="<m:out expr='$$^%W1DIR' />" width="99%" border="0" >
 
 <tr>
   <td onClick='DefHdColor()'
     <m:exec expr='D MENUCOLOR^%W1MN' />
   > 
    <m:out expr='$$^%W1DICT("HEADERSCOLORDEFINITION")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td onClick='DefGroupsPartitionColor()'
     <m:exec expr='D MENUCOLOR^%W1MN' />
   > 
    <m:out expr='$$^%W1DICT("GROUPSPARTITIONCOLORDEFINITION")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td onClick='DefItemsPartitionColor()'
     <m:exec expr='D MENUCOLOR^%W1MN' />
   > 
    <m:out expr='$$^%W1DICT("ITEMSPARTITIONCOLORDEFINITION")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td onClick='DefAddsPartitionColor()'
     <m:exec expr='D MENUCOLOR^%W1MN' />
   > 
    <m:out expr='$$^%W1DICT("ADDSPARTITIONCOLORDEFINITION")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td onClick='DefOrdPartitionColor()'
     <m:exec expr='D MENUCOLOR^%W1MN' />
   > 
    <m:out expr='$$^%W1DICT("ORDPARTITIONCOLORDEFINITION")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td onClick='DefBotPartitionColor()'
     <m:exec expr='D MENUCOLOR^%W1MN' />
   > 
    <m:out expr='$$^%W1DICT("BOTPARTITIONCOLORDEFINITION")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td onClick='DefVwColor()'
     <m:exec expr='D MENUCOLOR^%W1MN' />
   > 
    <m:out expr='$$^%W1DICT("VWCOLORDEFINITION")' />
   </td>

 </tr> 
</table>
</div>
</m:session>
</body>
</html>


