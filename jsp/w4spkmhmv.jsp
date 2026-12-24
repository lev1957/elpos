<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ------------------- w4spkmhmv.jsp ------------------- -->
<m:exec expr='S EEFROM="W4SPKMHMV" D ^%W1ARG,^W3CSS' />

<%@ include file="w4spkmhsize.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>

function Move2SpP()
{
 setCookie("CHNSPKMH"+GetJB(),"1",1)

 var ifrprt=parent.prt
 var ifrspmh=parent.spmh
 //alert("ifrprt="+ifrprt+"  ifrspmh="+ifrspmh)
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

 cdmv="w3spmhed.Move2SpP;"+GetSPK()+";"+cdmv
 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='S CDMV=$$^W4PRMSRV(CDMV) W $$MVPR2SPMH^W4SPKMH(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrspmh !== null && ifrspmh !== undefined ) 
  {
    //alert("MSD=<m:out expr='$G(%ARG("MSD"))' />&CDSP="+GetSPK()
    parent.ShowSpP(GetSPK())
    parent.ShowPrt(GetKV())
  }

}

function Move2Prt()
{
 setCookie("CHNSPKMH"+GetJB(),"1",1)

 var ifrprt=parent.prt
 var ifrspmh=parent.spmh

 var tbspmh=ifrspmh.document.getElementById("TblSpP")
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbspmh.rows.length; i++)
 {
   trid=tbspmh.rows[i].id
   cd=trid.substr(7)
   chid="chspmh"+cd
   chspmh=ifrspmh.document.getElementById(chid)
   if (chspmh !== null && chspmh !== undefined )
    {
     if (chspmh.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)

 cdmv="w3spmhmv.Move2Prt;"+cdmv

 var a=<m:serverExec expr='S CDMV=$$^W4PRMSRV(CDMV) W $$MVSPMH2PR^W4SPKMH(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrspmh !== null && ifrspmh !== undefined ) 
  {
    //alert("MSD=<m:out expr='$G(%ARG("MSD"))' />")
    parent.ClearSrc()
    parent.ShowPrt(GetKV())
    parent.ShowSpP(GetSPK())
  }

}

function GetKV()
{
 return parent.document.getElementById("grprt").value
}

function GetSPK()
{
 return parent.document.getElementById("spk").value
}

</script>
</head>


<body>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
<table class="tblmv">
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" < --- "' />" onClick="Move2SpP()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" --- >"' />" onClick="Move2Prt()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3save.jpg" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="parent.Save()" </td></tr>
 <tr><td align="center"><img src="w4del.jpg" alt="<m:out expr='$$^%W1DICT("DELETE")' />" style="cursor:pointer" onClick="parent.DelSpP()" </td></tr>
 <tr><td align="center"><img src="w3calc.jpg" alt="Calculator" onClick="parent.BOCalc('25','60')" style="cursor:pointer" /></td></tr>
 <tr><td align="center"><img src="w3close.jpg" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="parent.BackBO()" </td></tr>

</table>
</div>
</m:session>
</body>
</html>





