
<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ------------------ w4ezmmv.jsp   ---------------- -->
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function Move2Ezm()
{
 parent.SetChn()
 var ifrprt=parent.prt
 var ifrezm=parent.ezm
 if (ifrprt==null || ifrprt==undefined) return;
 if (ifrezm==null || ifrezm==undefined) return;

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

 parent.ShowEzm(GetJB(),'&CDMV2EZM='+cdmv)
 setTimeout(function(){parent.ShowPrt(GetJB(),'&CDMV2EZM='+cdmv)},500)

}

function GetTblPrt()
{
 return parent.prt.document.getElementById("TblPrt")
}

function GetTblEzm()
{
 return parent.ezm.document.getElementById("TblEzm")
}

function Move2Prt()
{
 //alert(0)
 parent.SetChn()
 var ifrprt=parent.prt
 var ifrezm=parent.ezm
 //alert(1)
 var tbezm=GetTblEzm()
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbezm.rows.length; i++)
 {
   trid=tbezm.rows[i].id
   cd=trid.substr(5)
   chid="chezm"+cd
   chezm=ifrezm.document.getElementById(chid)
   if (chezm !== null && chezm !== undefined )
    {
     if (chezm.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)

 cdmv=parent.GetMain()+";"+cdmv
 parent.ShowEzm(<m:out expr='$G(JB)' />,"&CDMV2PR="+cdmv)
 parent.SetKV(0)
 parent.ClearSrcPrt()
 parent.ShowPrt(<m:out expr='$G(JB)' />,"&CDMV2PR="+cdmv)

}

</script>
</head>


<body>
<div align="center" >
<table dir="<m:out expr='$$^%W1DIR' />" class="tblmv">
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" style="width:100%" value="<m:out expr='" < --- "' />" onClick="Move2Ezm()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" style="width:100%" value="<m:out expr='" --- >"' />" onClick="Move2Prt()" /></td></tr>
 <tr> <td align="center">&nbsp;</td></tr>
 <tr> <td align="center">&nbsp;</td></tr>
 <tr> <td align="center"><img src="w3save.jpg" alt="Save" onClick="parent.SaveEzm(true)" style="cursor:pointer" /></td></tr>
 <tr> <td align="center"><img src="w4del.jpg" alt="Delete" onClick="parent.DelEzm()" style="cursor:pointer" /></td></tr>
 <tr> <td align="center"><img src="w3calc.jpg" alt="Calculator" onClick="parent.BOCalc('25','60')" style="cursor:pointer" /></td></tr>
 <tr> <td align="center"><img src="w3close.jpg" alt="Close" onClick="parent.Back()" style="cursor:pointer" /></td></tr>
</table>
</div>
</m:session>
</body>
</html>





