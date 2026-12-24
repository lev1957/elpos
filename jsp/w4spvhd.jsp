<html>
<!-- ----------------------- W4SPVHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4SPVHD" D ^%W1ARG,^W3CSS K @$$^W4MAIN("TMPLAST") '/>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 BackBO()
}

function Print()
{
}

function Tbl()
{
 var tb=parent.bd.Tbl()
 return tb
} 

function bdId(ID)
{  return parent.bd.document.getElementById(ID) }

function Save(ShowGr)
{
}

function OnLoad()
{
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3PRM)' />;position:absolute;top:2pt">
<tr>
<td width="25%">&nbsp;</td>
<td width="50%" style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
<m:if expr='$$GET^%W1PRM("MSD")'>
 <m:exec expr='S EEFROM="W3SPVHD" N MSD S MSD=$$GET^%W1PRM("MSD") W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$H2U^%L1FRM($$TBLNAME^W4SPVIDK)' />
</m:if> 
</td>
<td width="12%"></td>
<td><img src="w3print.jpg" name="print" id="printd" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("PRINT")' />" onClick="Print()" /></td>
<td><img src="w3close.jpg" name="back" id="back" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




