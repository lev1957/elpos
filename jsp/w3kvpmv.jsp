<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ------------------- w3kvpmv.jsp ------------------- -->
<m:exec expr='S EEFROM="W3KVPMV" D ^%W1ARG,^W3CSS' />

<style>
img {
 width:<m:out expr='$$^W4KF(25)'/>px;
 height:<m:out expr='$$^W4KF(25)'/>px;
}
</style>

<script>

<%@ include file="w1proc.jsp" %>

function Move2Kvp()
{
 setCookie("CHNKVP"+GetJB(),"1",1)

 var ifrprt=parent.prt
 var ifrkvp=parent.kvp
 //alert("ifrprt="+ifrprt+"  ifrkvp="+ifrkvp)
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

 <m:if expr='+$$MSDPRT^W3KVPIDK=0'>
 cdmv=GetCDKV()+";"+cdmv
 </m:if>

 <m:if expr='$$MSDPRT^W3KVPIDK'>
  <m:if expr='$$MSDPRTN^W3KVPIDK=0'>
   MsgA("CHOICEREST")
   return
  </m:if>
  cdmv='<m:out expr='$$MSDPRTN^W3KVPIDK' />;'+cdmv
 </m:if>

 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='S SEFROM="W3KVPMV" W $$MVPR2KV^W3KVPIDK(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrkvp !== null && ifrkvp !== undefined ) 
  {
    parent.ShowKvp(GetCDKV())
    parent.ShowPrt(GetKV())
  }

}

function Move2Prt()
{
 setCookie("CHNKVP"+GetJB(),"1",1)

 var ifrprt=parent.prt
 var ifrkvp=parent.kvp

 var tbkvp=ifrkvp.document.getElementById("TblKvp")
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbkvp.rows.length; i++)
 {
   trid=tbkvp.rows[i].id
   cd=trid.substr(5)
   chid="chkvp"+cd
   chkvp=ifrkvp.document.getElementById(chid)
   if (chkvp !== null && chkvp !== undefined )
    {
     if (chkvp.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='S SEFROM="W3KVPMV" W $$MVKV2PR^W3KVPIDK(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrkvp !== null && ifrkvp !== undefined ) 
  {
    //alert("MSD=<m:out expr='$G(%ARG("MSD"))' />")
    parent.ClearSrc()
    //parent.document.getElementById("idprt").src="w3kvprt.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV="+GetCDKV()+"&KV="+GetKV()
    //parent.document.getElementById("idkvp").src="w3kvpidk.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV="+GetCDKV()
    parent.ShowPrt(GetKV())
    parent.ShowKvp(GetCDKV())
  }

}

function GetKV()
{
 <m:if expr='$$MSDPRT^W3KVPIDK'>
  return GetCDKV()
 </m:if>

 return parent.document.getElementById("grprt").value
}

function GetCDKV()
{
 return parent.document.getElementById("grkvp").value
}

function Back()
{
 var prm="w3kvpmv.Back"
 var a=<m:serverExec expr='K ^[$$^W3MAIN]TMPPAR($$^%W1JB) W 1' varName='PRM' varValue='prm' />
 parent.BackBO()
}

</script>
</head>


<body>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
<table class="tblmv">
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" < --- "' />" onClick="Move2Kvp()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" --- >"' />" onClick="Move2Prt()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3save.jpg" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="parent.Save()" </td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3close.jpg" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="Back()" </td></tr>

</table>
</div>
<%@ include file="w4msgdlg.jsp" %>
</m:session>
</body>
</html>





