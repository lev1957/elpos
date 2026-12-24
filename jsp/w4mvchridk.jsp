<html>
<head>

<title>Items Groups Houer Discounts table</title>

<!-- ---------------- W4MVCHRIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS K ^TMPLAST(JB)" />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>

var COLGR=11

function SetMod()
{
 setCookie("MOD"+GetJB(),'1',1)
}

function GetTblMvc()
{ 
 return document.getElementById("TblMvc")
} 

function OnChange(cd)
{
 var chn=document.getElementById("chn"+cd)
 if (chn==null || chn== undefined ) return;
 chn.checked=true
 GetId("tr"+cd).style.backgroundColor="lightblue"
}

function SelGroup()
{
 var a='<m:out expr='$$SELGROUP^W4MVCHR("","")' />'
 return a
}

function SelDay()
{
 var a='<m:out expr='$$SELDAY^W4MVCHR("","")' />'
 return a
}

function SelHouerFrom()
{
 var a='<m:out expr='$$SELSHAA^W4MVCHR("","from")' />'
 return a
}

function SelHouerTo()
{
 var a='<m:out expr='$$SELSHAA^W4MVCHR("","to")' />'
 return a
}

function SelKindTable()
{
 var a='<m:out expr='$$SELKINDTABLE^W4MVCHR("","")' />'
 return a
}

function SelCustGroup()
{
 var a='<m:out expr='$$SELCUSTGROUP^W4MVCHR("","")' />'
 return a
}

function SelDiap()
{
 var a='<m:out expr='$$SELDIAP^W4MVCHR("","")' />'
 return a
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
 if (typeof cdfrom == 'undefined' ) cdfrom='';
 var tb=GetTblMvc()
 var tr=tb.rows[sh]

 //alert("newn="+newn)

 var tdi=0
 tr.cells[tdi].style.textAlign="center"
 
 var prm="w4mvchridk.NewLine;"+newn

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$OPER^W4MVCHR(PRM)' varName='PRM' varValue='prm' />
 tr.cells[tdi].innerHTML=a

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 tr.cells[tdi].innerHTML='<select id="grfrom'+newn+'\">'+SelGroup()

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"

 tr.cells[tdi].innerHTML='<select id="grto'+newn+'\">'+SelGroup()

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 tr.cells[tdi].innerHTML='<select id="dayfrom'+newn+'\">'+SelDay()

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 tr.cells[tdi].innerHTML='<select id="dayto'+newn+'\">'+SelDay()

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 tr.cells[tdi].innerHTML='<select id="hrfrom'+newn+'\">'+SelHouerFrom()

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 tr.cells[tdi].innerHTML='<select id="hrto'+newn+'\">'+SelHouerTo()

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 tr.cells[tdi].innerHTML='<select id="sugs'+newn+'\">'+SelKindTable()

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 tr.cells[tdi].innerHTML='<select id="grcust'+newn+'\">'+SelCustGroup()

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 tr.cells[tdi].innerHTML='<select id="diap'+newn+'\">'+SelDiap()

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 tr.cells[tdi].innerHTML=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPDISC^W4MVCHR(PRM,"")' varName='PRM' varValue='prm' />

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
   BackHref('HRFMVCHR',parent)
  }
 }
}

</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W4MVCHR' />
</m:session>
</body>
</html>




