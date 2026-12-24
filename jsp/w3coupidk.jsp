<html>
<head>

<title>Sale table</title>

<!-- ---------------- W3COUPIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS K ^TMPLAST(JB)" />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1proc.jsp" %>

var COLGR=9

function SetMod()
{
 setCookie("MOD"+GetJB(),'1',1)
}


function GetTblMvc()
{ 
 return document.getElementById("TblMvc")
} 

function InsertRow(n)
{
 SetMod()
 var idst="tr"+n
 //alert("idst="+idst)
 var tr=GetId(idst)
 //alert("tr="+tr)
 if ( tr == null || tr == undefined ) return
 var sh=tr.rowIndex+1
 //alert("sh="+sh)
 InsRowSh(sh,COLGR)
}

function InsRowSh(sh,colj)
{ 
 var tb=GetTblMvc()
 var tr=tb.insertRow(sh)

 var newn,idp,idpn,idn,idnn

 idp=tb.rows[sh-1].id
 idpn=idp.substr(2)

 //alert("idpn="+idpn)

 //alert("rows="+tb.rows.length)

 if ( sh==tb.rows.length-1)
 {
  newn=+idpn+1
 }
 else
 {
  idn=tb.rows[sh+1].id
  idnn=idn.substr(2) 
  //alert("idnn="+idnn)
  newn=+idpn+(idnn-idpn)/2
 }

 //alert("newn="+newn)

 AddLine(tr,newn,sh,colj)
}

function AddLine(tr,newn,sh,colj)
{
 tr.id="tr"+newn

 var td;
 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 for (var j=0; j<colj; j++)
 { tr.cells[j].innerHTML="&nbsp;" }
 ;
 NewLine(sh,newn)
}

function NewLine(sh,newn)
{
 var tb=GetTblMvc()
 var tr=tb.rows[sh]

 var tdi=0
 tr.cells[tdi].style.textAlign="center"
 var prm="w3coupidk.NewLine;"+newn
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$OPER^W3COUP(PRM))' varName='PRM' varValue='prm' />
 tr.cells[tdi].innerHTML=unescape(a)

 tr.cells[1].style.textAlign="center"
 var prm="w3coupidk.NewLine-1;"+newn
 var tdsale=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$TDSALE^W3COUP(PRM))' varName='PRM' varValue='prm' />
 tr.cells[1].innerHTML=unescape(tdsale)

 tr.cells[2].style.textAlign="center"
 tr.cells[2].style.direction="ltr"
 var prm="w3coupidk.NewLine-2;"+newn
 var medat=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$TDMEDAT^W3COUP(PRM))' varName='PRM' varValue='prm' />
 tr.cells[2].innerHTML=unescape(medat)

 tr.cells[3].style.textAlign="center"
 tr.cells[3].style.direction="ltr"
 var prm="w3coupidk.NewLine-3;"+newn
 var addat=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$TDADDAT^W3COUP(PRM))' varName='PRM' varValue='prm' />
 tr.cells[3].innerHTML=unescape(addat)

 tr.cells[4].style.textAlign="center"
 var prm="w3coupidk.NewLine-4;"+newn
 var tdsum=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$TDCD^W3COUP(PRM))' varName='PRM' varValue='prm' />
 tr.cells[4].innerHTML=unescape(tdsum)

 tr.cells[5].style.textAlign="center"
 var prm="w3coupidk.NewLine-5;"+newn
 var tdcd=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$TDASK^W3COUP(PRM))' varName='PRM' varValue='prm' />
 tr.cells[5].innerHTML=unescape(tdcd)

 var prm="w3coupidk.NewLine-6;"+newn
 var name1=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$TDAHHNH^W3COUP(PRM))' varName='PRM' varValue='prm' />
 tr.cells[6].id="name"+newn
 tr.cells[6].innerHTML=unescape(name1)+"&nbsp;"

 tr.cells[7].style.textAlign="center"
 var prm="w3coupidk.NewLine-7;"+newn
 var tdqn=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$TDMAX^W3COUP(PRM))' varName='PRM' varValue='prm' />
 tr.cells[7].innerHTML=unescape(tdqn)

 tr.cells[8].style.textAlign="center"
 tr.cells[8].id="cost"+newn
 var prm="w3coupidk.NewLine-8;"+newn
 var tdcost=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$TDMHMIN^W3COUP(PRM))' varName='PRM' varValue='prm' />
 tr.cells[8].innerHTML=unescape(tdcost)+"&nbsp;"

}

function DelRow(cd)
{
 SetMod()
 var tb=GetTblMvc()
 var tr=GetId("tr"+cd)
 if ( tr == null || tr == undefined ) return
 
 var sh=tr.rowIndex

 //alert("sh="+sh)
 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;
 var bgclr=Parse("<m:out expr='$$BGTB^W3CSS($$COLOR^W3CSS)' />",":",2,2)
 for ( var j=1; j< tb.rows[sh].cells.length ; j++ )
 { if ( tb.rows[sh].cells[j].style.backgroundColor=="red" )
    {
      tb.rows[sh].cells[j].style.backgroundColor=bgclr
    }
   else { tb.rows[sh].cells[j].style.backgroundColor="red" }
 }

 cd=cd+""
 var a=<m:serverExec expr="D DELROW^W3COUP(CD) W 1" varName="CD" varValue="cd" />

} 

function OnLoad()
{
 //alert("load")
 var tb=GetTblMvc()
 if (tb===null || tb===undefined) return;
 if (tb.rows.length >1 )
 { 
  SetScrollY()
 }

 if (tb.rows.length == 1 )
 {
  var add=confirm(Txt4Msg("ADDFIRSTLINE2TABLE"))
  if (add)
  {
   var tb=GetTblMvc()
   var tr=tb.insertRow(1)
   AddLine(tr,'1','1',COLGR)
  }
  else
  { 
   BackHref('HRFCOUP',parent)
  }
 }
}

function Find(idel,glb)
{
 //alert("el="+el)
 if ( typeof glb == 'undefined' ) { glb = "PAR" }
 noIfrHide=0;
 var elv=GetVl(idel)
 
 //alert("elv="+elv)
 if ( !isNaN(elv) && elv !== "" ) return
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL="+glb
 //alert("to="+to)

 fr.src=to

 fr.style.left="210px"
 fr.style.width="320px"
 fr.style.height="320px"
 fr.style.top="100px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ChangeCd(nomst,vl)
{
 var prm="w3coupidk.ChangeCd;"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$H2U^%L1FRM($$SHEM^W3P(PRM))_"~0" W $$CLWEB^%L1FRM(A)' varName='PRM' varValue='prm' />
 a=unescape(a)
 //alert("a="+a)
 var itname=ParseTxt(a,"~",1,1)
 GetId("name"+nomst).innerHTML="&nbsp;"+itname
}

function Par2Tbl(ID,par)
{
 //alert("ID="+ID+" par="+par )
 var nomst = ID.substr(2)
 ChangeCd(nomst,par)
}

</script>
</head>

<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST')">
<m:exec expr='D ^W3COUP' />
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>




