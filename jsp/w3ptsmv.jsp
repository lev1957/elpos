
<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ------------------ w3ptsmv.jsp   ---------------- -->
<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
img {
 width:<m:out expr='$$^W4KF(25)'/>px;
 height:<m:out expr='$$^W4KF(25)'/>px;
}
</style>

<script>

<%@ include file="w1procg.jsp" %>

function Move2Pts()
{
 parent.SetChn()
 var ifrprt=parent.prt
 var ifrpts=parent.pts
 if (ifrprt==null || ifrprt==undefined) return;
 if (ifrpts==null || ifrpts==undefined) return;

 var tbprt=GetTblPrt()
 if (tbprt==null || tbprt==undefined) return;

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

 cdmv=parent.GetMain()+";"+cdmv
 //alert("cdmv="+cdmv)

 parent.ShowPts(GetJB(),'&CDMV2AD='+cdmv)
 parent.ShowPrt(GetJB(),'&CDMV2AD='+cdmv)

}

function GetTblPrt()
{
 return parent.prt.document.getElementById("TblPrt")
}

function GetTblPts()
{
 return parent.pts.document.getElementById("TblPts")
}

function Move2Prt()
{
 //alert(0)
 parent.SetChn()
 var ifrprt=parent.prt
 var ifrpts=parent.pts
 if (ifrprt==null || ifrprt==undefined) return;
 if (ifrpts==null || ifrpts==undefined) return;
 //alert(1)
 var tbpts=GetTblPts()
 if (tbpts==null || tbpts==undefined) return;

 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbpts.rows.length; i++)
 {
   trid=tbpts.rows[i].id
   cd=trid.substr(5)
   chid="chpts"+cd
   chpts=ifrpts.document.getElementById(chid)
   if (chpts !== null && chpts !== undefined )
    {
     if (chpts.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 cdmv=parent.GetMain()+";"+cdmv
 //alert("cdmv="+cdmv)

 parent.ShowPts(GetJB(),"&CDMV2PR="+cdmv)
 //parent.SetKV(0)
 parent.ClearSrcPrt()
 parent.ShowPrt(GetJB(),"&CDMV2PR="+cdmv)

}

</script>
</head>


<body>
<div align="center" >
<table dir="<m:out expr='$$^%W1DIR' />" class="tblmv">
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" style="width:100%" value="<m:out expr='" < --- "' />" onClick="Move2Pts()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" style="width:100%" value="<m:out expr='" --- >"' />" onClick="Move2Prt()" /></td></tr>
 <tr> <td align="center">&nbsp;</td></tr>
 <tr> <td align="center">&nbsp;</td></tr>
 <tr> <td align="center"><img src="w3save.jpg" alt="Save" onClick="parent.SavePts(true)" style="cursor:pointer" /></td></tr>
 <tr> <td align="center">&nbsp;</td></tr>
 <tr> <td align="center"><img src="w4del.jpg" alt="Delete" onClick="parent.DelPts()" style="cursor:pointer" /></td></tr>
 <tr> <td align="center">&nbsp;</td></tr>
 <tr> <td align="center"><img src="w3close.jpg" alt="Close" onClick="parent.Back()" style="cursor:pointer" /></td></tr>
</table>
</div>
</m:session>
</body>
</html>





