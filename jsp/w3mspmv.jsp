<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ------------------- w3mspmv.jsp ------------------- -->
<m:exec expr='S EEFROM="W3MSPMV" D ^%W1ARG,^W3CSS' />

<style>
img {
 width:<m:out expr='$$^W4KF(25)'/>px;
 height:<m:out expr='$$^W4KF(25)'/>px;
}
</style>

<script>

<%@ include file="w1proc.jsp" %>

function Move2MsP()
{
 setCookie("CHNMSP"+GetJB(),"1",1)

 var ifrprt=parent.prt
 var ifrlkp=parent.msp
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

 cdmv="w3msped.Move2MsP;"+cdmv
 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='S CDMV=$$^W4PRMSRV(CDMV) W $$MVPR2MS^W3PARMSL(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrlkp !== null && ifrlkp !== undefined ) 
  {
    parent.ShowMsP()
    parent.ShowPrt(GetKV())
  }

}

function Move2Prt()
{
 setCookie("CHNMSP"+GetJB(),"1",1)

 var ifrprt=parent.prt
 var ifrmsp=parent.msp

 var tbmsp=ifrmsp.document.getElementById("TblMsP")
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbmsp.rows.length; i++)
 {
   trid=tbmsp.rows[i].id
   cd=trid.substr(5)
   chid="chmsp"+cd
   chmsp=ifrmsp.document.getElementById(chid)
   if (chmsp !== null && chmsp !== undefined )
    {
     if (chmsp.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)

 cdmv="w3mspmv.Move2Prt;"+cdmv

 var a=<m:serverExec expr='S CDMV=$$^W4PRMSRV(CDMV) W $$MVMS2PR^W3PARMSL(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrmsp !== null && ifrmsp !== undefined ) 
  {
    //alert("MSD=<m:out expr='$G(%ARG("MSD"))' />")
    parent.ClearSrc()
    parent.ShowPrt(GetKV())
    parent.ShowMsP()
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
 <tr> <td align="center"><input type="button" value="<m:out expr='" < --- "' />" onClick="Move2MsP()" /></td></tr>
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





