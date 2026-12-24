
<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function Move2Set()
{
 parent.SetChn()
 var ifrprt=parent.prt
 var ifrset=parent.set

 qnmax =ifrset.document.getElementById("qnmax")

 if ( qnmax == null  ||  qnmax  == undefined ) { col = 0 }
 else { col = qnmax.value }
 //alert("ifrprt="+ifrprt+"  ifrset="+ifrset)
 var tbprt=ifrprt.document.getElementById("TblPrt")
 if (tbprt == null || tbprt == undefined ) return ;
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

 cdmv=GetSET()+";"+col+";"+cdmv
 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='W $$MVPR2KV^W3SETIDK(CDMV)' varName="CDMV" varValue="cdmv" />
 a=Trim(a)
 var er=a.substr(0,1)
 if (er == '0' )
 {
  var er1=ParseTxt(a,";",2,2)
  var er2=ParseTxt(a,";",3,300)
  if ( er1 == 'CONFLICT' ) 
  { 
   parent.set.ShowConflict(er2)
   return
  }
 }
 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrset !== null && ifrset !== undefined ) 
  {
    var srcprt="w3kvprt.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SET="+GetSET()+"&KV="+GetKV()+"&SRCH="+U2L(parent.GetSRCH())
    //alert("srcprt="+srcprt)
    parent.document.getElementById("idprt").src=srcprt
    parent.document.getElementById("idset").src="w3setidk.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SET="+GetSET()
  }

}

function Move2Prt()
{
 parent.SetChn()
 var ifrprt=parent.prt
 var ifrset=parent.set

 var tbset=ifrset.document.getElementById("TblSet")
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbset.rows.length; i++)
 {
   trid=tbset.rows[i].id
   cd=trid.substr(5)
   chid="chset"+cd
   chset=ifrset.document.getElementById(chid)
   if (chset !== null && chset !== undefined )
    {
     if (chset.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='W $$MVKV2PR^W3SETIDK(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrprt !== null && ifrprt !== undefined && ifrset !== null && ifrset !== undefined ) 
  {
    //alert("MSD=<m:out expr='$G(%ARG("MSD"))' />")
    parent.ClearSrc()
    parent.document.getElementById("idprt").src="w3kvprt.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SET="+GetSET()+"&KV="+GetKV()
    parent.document.getElementById("idset").src="w3setidk.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SET="+GetSET()
  }

}

function GetKV()
{
 return parent.document.getElementById("grprt").value
}

function GetSET()
{
 return parent.document.getElementById("grset").value
}

</script>
</head>


<body>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
<table class="tblmv">
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='"< --- "' />" onClick="Move2Set()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" --- > "' />" onClick="Move2Prt()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3save.jpg" name="save" id="saveid" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="parent.Save()" /></td><tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w4del.jpg" id="delid" alt="<m:out expr='$$^%W1DICT("DELETE")' />" style="cursor:pointer" onClick="parent.DelSet()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3close.jpg" id="backid" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="parent.BackBO()" /></td></tr>

</table>
</div>
</m:session>
</body>
</html>





