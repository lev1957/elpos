<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ------------------- w3mhpmv.jsp ------------------- -->
<m:exec expr='S EEFROM="W3MHPMV" D ^%W1ARG,^W3CSS' />

<style>
img {
 width:<m:out expr='$$^W4KF(25)'/>px;
 height:<m:out expr='$$^W4KF(25)'/>px;
}
</style>

<script>

<%@ include file="w1proc.jsp" %>

function Move2MhP()
{
 parent.SetChn()

 var ifrprt=parent.prt
 var ifrmhp=parent.mhp
 //alert("ifrprt="+ifrprt+"  ifrmhp="+ifrmhp)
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

 cdmv="w3mhped.Move2MhP;"+GetMHP()+";"+cdmv
 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='S CDMV=$$^W4PRMSRV(CDMV) W $$MVPR2MHP^W3MHPSHA(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrmhp !== null && ifrmhp !== undefined ) 
  {
    parent.ShowMhP(GetMHP())
    parent.ShowPrt(GetKV())
  }

}

function Move2Prt()
{
 parent.SetChn()

 var ifrprt=parent.prt
 var ifrmhp=parent.mhp

 var tbmhp=ifrmhp.document.getElementById("TblMhP")
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbmhp.rows.length; i++)
 {
   trid=tbmhp.rows[i].id
   cd=trid.substr(5)
   chid="chmhp"+cd
   chmhp=ifrmhp.document.getElementById(chid)
   if (chmhp !== null && chmhp !== undefined )
    {
     if (chmhp.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)

 cdmv="w3mhpmv.Move2Prt;"+cdmv

 var a=<m:serverExec expr='S CDMV=$$^W4PRMSRV(CDMV) W $$MVMHP2PR^W3MHPSHA(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrmhp !== null && ifrmhp !== undefined ) 
  {
    //alert("MSD=<m:out expr='$G(%ARG("MSD"))' />")
    parent.ClearSrc()
    parent.ShowPrt(GetKV())
    parent.ShowMhP(GetMHP())
  }

}

function GetKV()
{
 return parent.document.getElementById("grprt").value
}

function GetMHP()
{
 return parent.document.getElementById("mhp").value
}

</script>
</head>


<body>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
<table class="tblmv">
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" < --- "' />" onClick="Move2MhP()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" --- >"' />" onClick="Move2Prt()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3save.jpg" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="parent.Save();parent.PageReload('&MHP=<m:out expr='$G(%ARG("MHP"))' />')" </td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w4del.jpg" alt="<m:out expr='$$^%W1DICT("DELETE")' />" style="cursor:pointer" onClick="parent.DelMhP()" </td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3close.jpg" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="parent.BackBO()" </td></tr>

</table>
</div>
</m:session>
</body>
</html>





