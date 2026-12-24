<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ------------------- w4gremv.jsp ------------------- -->
<m:exec expr='S EEFROM="W4GREMV" D ^%W1ARG,^W3CSS' />

<style>
img {
 width:<m:out expr='$$^W4KF(25)'/>px;
 height:<m:out expr='$$^W4KF(25)'/>px;
}
</style>

<script>

<%@ include file="w1proc.jsp" %>

function Move2Gre()
{
 setCookie("CHNGRE"+GetJB(),"1",1)

 var ifremp=parent.emp
 var ifrgre=parent.gre
 //alert("ifremp="+ifremp+"  ifrgre="+ifrgre)
 var tbemp=ifremp.document.getElementById("TblEmp")
 var trid,cd,chid,cdmv;
 cdmv=""
 for ( i=1; i<tbemp.rows.length; i++)
 {
   trid=tbemp.rows[i].id
   cd=trid.substr(5)
   chid="chemp"+cd
   chemp=ifremp.document.getElementById(chid)
   if (chemp !== null && chemp !== undefined )
    {
     if (chemp.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 cdmv=GetCDKV()+";"+cdmv
 //alert("cdmv="+cdmv)

 cdmv="w4gremv.Move2Gre;"+cdmv
 var a=<m:serverExec expr='S CDMV=$$^W4PRMSRV(CDMV) W $$MVPR2GRE^W4GREMP(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifremp !== null && ifremp !== undefined && ifrgre !== null && ifrgre !== undefined ) 
  {
    //alert("MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV="+GetCDKV()
    parent.ShowGre(GetCDKV())
    setTimeout(function(){parent.ShowEmp()},300)
  }

}

function Move2Emp()
{
 setCookie("CHNGRE"+GetJB(),"1",1)

 var ifremp=parent.emp
 var ifrgre=parent.gre

 var tbgre=ifrgre.document.getElementById("TblGre")
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbgre.rows.length; i++)
 {
   trid=tbgre.rows[i].id
   cd=trid.substr(5)
   chid="chgre"+cd
   chgre=ifrgre.document.getElementById(chid)
   if (chgre !== null && chgre !== undefined )
    {
     if (chgre.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}


 cdmv="w4gremv.Move2Emp;"+cdmv
 var a=<m:serverExec expr='S CDMV=$$^W4PRMSRV(CDMV) W $$MVKV2EMP^W4GREMP(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifremp !== null && ifremp !== undefined && ifrgre !== null && ifrgre !== undefined ) 
  {
    //alert("MSD=<m:out expr='$G(%ARG("MSD"))' />")
    parent.ClearSrc()
    parent.ShowEmp()
    parent.ShowGre(GetCDKV())
  }

}

function GetCDKV()
{
 return parent.document.getElementById("grgre").value
}

</script>
</head>


<body>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
<table class="tblmv" >
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" < --- "' />" onClick="Move2Gre()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" --- >"' />" onClick="Move2Emp()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3save.jpg" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="parent.Save()" </td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3close.jpg" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="parent.Back()" </td></tr>

</table>
</div>
</m:session>
</body>
</html>





