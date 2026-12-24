<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<!-- ------------------- w3ctymv.jsp ------------------- -->
<m:exec expr='S EEFROM="W3CTYMV" D ^%W1ARG,^W3CSS' />

<style>
 <m:if expr='$$^W4TABLET=2' >
 img {
  width:<m:out expr='$$^W4KF(25)'/>px;
  height:<m:out expr='$$^W4KF(25)'/>px;
 }
</m:if>
</style>

<script>

<%@ include file="w1proc.jsp" %>

function Move2Ir()
{
 var ifrcty=parent.cty
 var ifrir=parent.ir
 var tbcty=ifrcty.document.getElementById("TblCty")
 var trid,cd,chid,cdmv,nmcty;
 cdmv=""

 for ( i=1; i<tbcty.rows.length; i++)
 {
   trid=tbcty.rows[i].id
   chid="chcty"+i
   chcty=ifrcty.document.getElementById(chid)
   if (chcty !== null && chcty !== undefined )
    {
     if (chcty.checked)
      { cdmv=cdmv+i+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICECITY");return ;}

 //alert("cdmv="+cdmv)
 var a=<m:serverExec expr='S SEFROM="W3CTYMV" W $$MVCT2IR^W3CTYIDK(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrcty !== null && ifrcty !== undefined && ifrir !== null && ifrir !== undefined ) 
  {
    parent.ShowIr()
    parent.ShowCity()
  }

}

function Move2Cty()
{
 var ifrcty=parent.cty
 var ifrir=parent.ir

 var tbir=ifrir.document.getElementById("TblIr")
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbir.rows.length; i++)
 {
   trid=tbir.rows[i].id
   chid="chir"+i
   chir=ifrir.document.getElementById(chid)
   if (chir !== null && chir !== undefined )
    {
     if (chir.checked)
      { cdmv=cdmv+i+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICECITY");return ;}

 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='S SEFROM="W3CTYMV" W $$MVIR2CT^W3CTYIDK(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrcty !== null && ifrcty !== undefined && ifrir !== null && ifrir !== undefined ) 
  {
    parent.ShowCity()
    parent.ShowIr()
  }

}

function Print()
{
 parent.frames[0].Print()
}
</script>
</head>


<body>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
<table class="tblmv">
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" < --- "' />" onClick="Move2Ir()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" --- >"' />" onClick="Move2Cty()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr> <td align="center"><img src="w3save.jpg" alt="Save" onClick="parent.Save(0);parent.BackBO(false)" style="cursor:pointer" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3print.jpg" alt="<m:out expr='$$^%W1DICT("PRINT")' />" style="cursor:pointer" onClick="Print()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center">
 <m:exec expr='D EXCEL^W3CTYIDK'/>
 </td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3close.jpg" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="parent.BackBO()" /></td></tr>

</table>
</div>
</m:session>
</body>
</html>





