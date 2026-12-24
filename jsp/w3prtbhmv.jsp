<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ------------------- w3prtbhmv.jsp ------------------- -->
<m:exec expr='S EEFROM="W3PRTMV" D ^%W1ARG,^W3CSS' />

<style>
img {
 width:<m:out expr='$$^W4KF(25)'/>px;
 height:<m:out expr='$$^W4KF(25)'/>px;
}
</style>

<script>

<%@ include file="w1proc.jsp" %>

function Move2PrtBH()
{
 setCookie("CHN"+GetJB(),"1",1)

 var ifrprt=parent.prt
 var ifrprtbh=parent.prtbh
 //alert("ifrprt="+ifrprt+"  ifrprtbh="+ifrprtbh)
 var tbprt=ifrprt.document.getElementById("TblPrt")
 var trid,cd,chid,cdmv;
 cdmv=""
 for ( i=1; i<tbprt.rows.length; i++)
 {
   trid=tbprt.rows[i].id
   cd=trid.substr(5)
   chid="chprt"+cd
   chprt=ifrprt.document.getElementById(chid)
   if (chprt !== null && chprt !== undefined )
    {
     if (chprt.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 cdmv=cdmv
 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='W $$MVPR2BH^W3PRTBH(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrprtbh !== null && ifrprtbh !== undefined ) 
  {
    parent.ShowPrtBH()
    parent.ShowPrt(GetKV())
  }

}

function Move2Prt()
{
 setCookie("CHN"+GetJB(),"1",1)

 var ifrprt=parent.prt
 var ifrprtbh=parent.prtbh

 var tbprtbh=ifrprtbh.document.getElementById("TblPrtBH")
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbprtbh.rows.length; i++)
 {
   trid=tbprtbh.rows[i].id
   cd=trid.substr(5)
   chid="chprtbh"+cd
   chprtbh=ifrprtbh.document.getElementById(chid)
   if (chprtbh !== null && chprtbh !== undefined )
    {
     if (chprtbh.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='W $$MVBH2PR^W3PRTBH(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrprtbh !== null && ifrprtbh !== undefined ) 
  {
    parent.ClearSrc()
    parent.ShowPrt(GetKV())
    parent.ShowPrtBH()
  }

}

function GetKV()
{
 return parent.document.getElementById("grprt").value
}

</script>
</head>


<body>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
<table class="tblmv">
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" < --- "' />" onClick="Move2PrtBH()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" --- >"' />" onClick="Move2Prt()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3save.jpg" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="parent.Save()" </td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3close.jpg" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="parent.BackBO()" </td></tr>

</table>
</div>
</m:session>
</body>
</html>





