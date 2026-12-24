<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ------------------- w4fastgrmv.jsp ------------------- -->
<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
img {
 width:<m:out expr='$$^W4KF(25)'/>px;
 height:<m:out expr='$$^W4KF(25)'/>px;
}
</style>

<script>

<%@ include file="w1prcg.jsp" %>

function Move2FastGr()
{
 setCookie("CHN"+GetJB(),"1",1)

 var ifrgr=parent.gr
 var ifrfastgr=parent.fastgr
 //alert("ifrgr="+ifrgr+"  ifrfastgr="+ifrfastgr)
 var tbgr=ifrgr.document.getElementById("TblGr")
 var trid,cd,chid,cdmv;
 cdmv=""
 for ( i=1; i<tbgr.rows.length; i++)
 {
   trid=tbgr.rows[i].id
   cd=trid.substr(4)
   chid="chgr"+cd
   chgr=ifrgr.document.getElementById(chid)
   if (chgr !== null && chgr !== undefined )
    {
     if (chgr.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEGROUP");return ;}

 cdmv=cdmv
 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='W $$MVGR2FAST^W4FASTGR(CDMV)' varName="CDMV" varValue="cdmv" />
 if ( a !=='1' )
 {
  var msg=ParseTxt(a,";",1,1)
  var dop=ParseTxt(a,";",2,2)
  MsgA(msg,dop)
  return
 }

 //alert("a="+a)
 if (+a===1 && ifrgr !== null && ifrgr !== undefined && ifrfastgr !== null && ifrfastgr !== undefined ) 
  {
    parent.ShowFastGr()
    parent.ShowGr()
  }

}

function Move2Gr()
{
 setCookie("CHN"+GetJB(),"1",1)

 var ifrgr=parent.gr
 var ifrfastgr=parent.fastgr

 var tbfastgr=ifrfastgr.document.getElementById("TblFastGr")
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbfastgr.rows.length; i++)
 {
   trid=tbfastgr.rows[i].id
   cd=trid.substr(6)
   chid="chfast"+cd
   chfastgr=ifrfastgr.document.getElementById(chid)
   if (chfastgr !== null && chfastgr !== undefined )
    {
     if (chfastgr.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEGROUP");return ;}

 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='W $$MVFAST2GR^W4FASTGR(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrgr !== null && ifrgr !== undefined && ifrfastgr !== null && ifrfastgr !== undefined ) 
  {
    parent.ShowGr()
    parent.ShowFastGr()
  }

}

</script>
</head>


<body>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
<table class="tblmv">
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" < --- "' />" onClick="Move2FastGr()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" --- >"' />" onClick="Move2Gr()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3save.jpg" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="parent.Save()" </td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3close.jpg" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="parent.BackBO()" </td></tr>

</table>
</div>
</m:session>
</body>
</html>





