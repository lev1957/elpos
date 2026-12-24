<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<!-- ------------------ w3azsmv.jsp   ---------------- -->
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function Move2Azs()
{
 var ifrstr=parent.GetStrIfr()
 var ifrazs=parent.GetAzsIfr()
 if (ifrstr==null || ifrstr==undefined) return;
 if (ifrazs==null || ifrazs==undefined) return;

 SaveScrollY(parent.azs,"AZS")
 SaveScrollY(parent.str,"STR")

 var tbstr=parent.GetTblStr()
 //alert("tbstr="+tbstr)
 if (tbstr==null || tbstr==undefined) return;

 var trid,cd,chid,cdmv;
 cdmv=""
 for ( i=1; i<tbstr.rows.length; i++)
 {
   trid=tbstr.rows[i].id
   cd=trid.substr(5)
   chid="chstr"+cd
   chstr=ifrstr.document.getElementById(chid)
   if (chstr !== null && chstr !== undefined )
    {
     if (chstr.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
  { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)

 parent.ShowStr(GetJB(),"&SHOW=0")

 parent.ShowAzs(GetJB(),'&MV2AZOR='+cdmv)
 //parent.ShowStr(GetJB(),'&MV2AZOR='+cdmv)

/* 
 var prm=parent.GetCityVl()+";"+cdmv
 a=<m:serverExec expr='D NEWTMP^W3AZSSTR(PRM) W 1' varName='PRM' varValue='prm' />

 for ( i=1; i<tbstr.rows.length; i++)
 {
   trid=tbstr.rows[i].id
   cd=trid.substr(5)
   chid="chstr"+cd
   chstr=ifrstr.document.getElementById(chid)
   if (chstr !== null && chstr !== undefined )
    {
     if (chstr.checked)
      { //alert(i)
       tbstr.deleteRow(i) ; }
    }
  }
 */
}


function Move2Str()
{
 var ifrstr=parent.GetStrIfr()
 var ifrazs=parent.GetAzsIfr()
 if (ifrstr==null || ifrstr==undefined) return;
 if (ifrazs==null || ifrazs==undefined) return;

 SaveScrollY(parent.azs,"AZS")
 SaveScrollY(parent.str,"STR")

 var tbazs=parent.GetTblAzs()
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbazs.rows.length; i++)
 {
   trid=tbazs.rows[i].id
   cd=trid.substr(5)
   chid="chazs"+cd
   chazs=ifrazs.document.getElementById(chid)
   if (chazs !== null && chazs !== undefined )
    {
     if (chazs.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)
 var prm=""
 var a=<m:serverExec expr='D TMPSV^W3AZSIDK W 1' varName='PRM' varValue='prm' />
 parent.ShowStr(<m:out expr='+$G(JB)' />,"&SHOW=0")

 parent.ShowAzs(<m:out expr='+$G(JB)' />,"&MV2STR="+cdmv)
 //parent.ShowStr(<m:out expr='+$G(JB)' />,"&MV2STR="+cdmv)

}

</script>
</head>


<body>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
<table class="tblmv" >
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" style="width:100%" value="<m:out expr='" < --- "' />" onClick="Move2Azs()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" style="width:100%" value="<m:out expr='" --- > "' />" onClick="Move2Str()" /></td></tr>
 <tr> <td align="center">&nbsp;</td></tr>
 <tr> <td align="center">&nbsp;</td></tr>
 <tr> <td align="center"><img src="w3save.jpg" alt="Save" onClick="parent.SaveAzs(1)" style="cursor:pointer" /></td></tr>
 <tr> <td align="center">&nbsp;</td></tr>
 <tr> <td align="center"><img src="w3close.jpg" alt="Close" onClick="parent.Back()" style="cursor:pointer" /></td></tr>

</table>
</div>
</m:session>
</body>
</html>





