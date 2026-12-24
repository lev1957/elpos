<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ------------------- w3lkpmv.jsp ------------------- -->
<m:exec expr='S EEFROM="W3LKPMV" D ^%W1ARG,^W3CSS' />

<style>
img {
 width:<m:out expr='$$^W4KF(25)'/>px;
 height:<m:out expr='$$^W4KF(25)'/>px;
}
</style>

<script>

<%@ include file="w1proc.jsp" %>

function Move2LkP()
{
 var ifrprt=parent.prt
 var ifrlkp=parent.lkp
 if ( !ifrprt || !ifrlkp ) return

 setCookie("CHNLKP"+GetJB(),"1",1)

 //alert("ifrprt="+ifrprt+"  ifrlkp="+ifrlkp)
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

 cdmv="w3lkped.Move2LkP;"+GetLKH()+";"+cdmv
 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='S CDMV=$$^W4PRMSRV(CDMV) W $$MVPR2LK^W3PARLKH(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrlkp !== null && ifrlkp !== undefined ) 
  {
    //alert("MSD=<m:out expr='$G(%ARG("MSD"))' />&CDLK="+GetLKH()
    
    var lmam=GetId("lmam",ifrlkp)
    console.log("lmam.checked="+lmam.checked)
    if ( lmam.checked ) {
      var prm="0"
      var a=<m:serverExec expr='D:+PRM=0 PLUSMAM^W3PARLKH D PUT^%W1PRM("LMAM",PRM) W 1' varName='PRM' varValue='prm' />
    }

    setTimeout(function(){ 
     parent.ShowLkP(GetLKH())
     parent.ShowPrt(GetKV())
    },300)
  }

}

function Move2Prt()
{
 setCookie("CHNLKP"+GetJB(),"1",1)

 var ifrprt=parent.prt
 var ifrlkp=parent.lkp

 var tblkp=ifrlkp.document.getElementById("TblLkP")
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tblkp.rows.length; i++)
 {
   trid=tblkp.rows[i].id
   cd=trid.substr(5)
   chid="chlkp"+cd
   chlkp=ifrlkp.document.getElementById(chid)
   if (chlkp !== null && chlkp !== undefined )
    {
     if (chlkp.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)

 cdmv="w3lkpmv.Move2Prt;"+cdmv

 var a=<m:serverExec expr='S CDMV=$$^W4PRMSRV(CDMV) W $$MVLK2PR^W3PARLKH(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrlkp !== null && ifrlkp !== undefined ) 
  {
    //alert("MSD=<m:out expr='$G(%ARG("MSD"))' />")
    parent.ClearSrc()
    parent.ShowPrt(GetKV())
    parent.ShowLkP(GetLKH())
  }

}

function GetKV()
{
 return parent.document.getElementById("grprt").value
}

function GetLKH()
{
 return parent.document.getElementById("lkh").value
}

</script>
</head>


<body>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
<table class="tblmv">
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" < --- "' />" onClick="Move2LkP()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" --- >"' />" onClick="Move2Prt()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3save.jpg" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="parent.Save()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w4del.jpg" alt="<m:out expr='$$^%W1DICT("DELETE")' />" style="cursor:pointer" onClick="parent.DelLkP()" /> </td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3print.jpg" alt="<m:out expr='$$^%W1DICT("PRINT")' />" style="cursor:pointer" onClick="parent.Print()"/> </td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3close.jpg" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="parent.BackBO()"/> </td></tr>

</table>
</div>
</m:session>
</body>
</html>





