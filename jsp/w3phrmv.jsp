<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ------------------ w3phrmv.jsp   ---------------- -->
<m:exec expr='D ^%W1ARG,^W3CSS' />
<style>
img {
 width:<m:out expr='$$^W4KF(25)'/>px;
 height:<m:out expr='$$^W4KF(25)'/>px;
}
</style>

<script>

<%@ include file="w1procg.jsp" %>

function Move2Phr()
{
 parent.SetChn()
 var ifrcmn=parent.cmn
 var ifrphr=parent.phr
 if (ifrcmn==null || ifrcmn==undefined) return;
 if (ifrphr==null || ifrphr==undefined) return;

 var tbcmn=GetTblCmn()
 if (tbcmn==null || tbcmn==undefined) return;

 var trid,cd,chid,cdmv;
 cdmv=""
 for ( i=1; i<tbcmn.rows.length; i++)
 {
   trid=tbcmn.rows[i].id
   cd=trid.substr(5)
   chid="chcmn"+cd
   chcmn=ifrcmn.document.getElementById(chid)
   if (chcmn !== null && chcmn !== undefined )
    {
     if (chcmn.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
  { MsgA("CHOICECOMMENT");return ;}

 cdmv=parent.GetMain()+";"+cdmv
 //alert("cdmv="+cdmv)

 parent.ShowPhr(GetJB(),'&CDMV2HR='+cdmv)
 parent.ShowCmn(GetJB(),'&CDMV2HR='+cdmv)
}

function GetTblCmn()
{
 return parent.cmn.document.getElementById("TblCmn")
}

function GetTblPhr()
{
 return parent.phr.document.getElementById("TblPhr")
}

function Move2Cmn()
{
 //alert(0)
 parent.SetChn()
 var ifrcmn=parent.cmn
 var ifrphr=parent.phr
 //alert(1)
 var tbphr=GetTblPhr()
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbphr.rows.length; i++)
 {
   trid=tbphr.rows[i].id
   cd=trid.substr(5)
   chid="chphr"+cd
   chphr=ifrphr.document.getElementById(chid)
   if (chphr !== null && chphr !== undefined )
    {
     if (chphr.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)

 cdmv=parent.GetMain()+";"+cdmv
 parent.ShowPhr(GetJB(),"&CDMV2CM="+cdmv)
 parent.ClearSrcCmn()
 parent.ShowCmn(GetJB(),"&CDMV2CM="+cdmv)

 //alert("reload")
 //Sleep(.5)
 parent.phr.location.reload()
}

</script>
</head>


<body>
<div align="center" dir="<m:out expr='$$^%W1DIR' />">
<table clas="tblmv">
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" style="width:100%" value="<m:out expr='" < --- "' />" onClick="Move2Phr()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" style="width:100%" value="<m:out expr='" --- > "' />" onClick="Move2Cmn()" /></td></tr>
 <tr> <td align="center">&nbsp;</td></tr>
 <tr> <td align="center">&nbsp;</td></tr>
 <tr> <td align="center"><img src="w3save.jpg" alt="Save" onClick="parent.SavePhr(1)" style="cursor:pointer" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr> <td align="center"><img src="w4del.jpg" alt="Delete" onClick="parent.DelPhr()" style="cursor:pointer" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr> <td align="center"><img src="w3close.jpg" alt="Close" onClick="parent.Back()" style="cursor:pointer" /></td></tr>
</table>
</div>
</m:session>
</body>
</html>





