<html>
<head>
<title>Create & update groups table</title>
<!-- ---------------- W3MSGIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3MSGIDK" D ^%W1ARG,^W3CSS' />
<m:if expr="$G(MSD)" >
  <m:exec expr='S EEFROM="W3MSGIDK" D PUT^%W1PRM("MSD",$G(MSD))' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>

function VldDD()
{
}

function VldMM()
{
}

function VldYY()
{
}

function FocSel(El)
{
  MsgA("INVALIDDATE")
  if (El === null ) return ;
  if (El === undefined ) return ;
  if (El.disabled ) return;
  El.focus()
  El.select();
}

function SetCur(sh)
{
 //alert("SetCur:sh="+sh)
 var prm="w3msgidk.SetCur;"+sh
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETCUR^W3MSGIDK(PRM) W 1' varName='PRM' varValue='prm' />

}

function OnChangeMsg(vl,sh)
{
 //alert("vl="+vl)
 var prm="w3msgidk.OnChangeMsg;"+sh+";"+ClWeb(U2L(vl))
 //alert("OnChangeMsg:prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETMSG^W3MSGIDK(PRM) W 1' varName='PRM' varValue='prm' />
}

function InsertRow(sh)
{
 var tb=document.getElementById("TblMsg")
 if ( tb.rows[sh] === null ) return;
 var colj=tb.rows[sh].cells.length
 InsRowSh(+sh+1,colj)
}
 //alert("colj="+colj) 

function InsRowSh(sh1,colj)
{ 
 //alert("InsRowSh:sh1="+sh1+"  colj="+colj)
 var tb=document.getElementById("TblMsg")
 var tr=tb.insertRow(sh1)
 var td;
 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 for (var j=0; j<colj; j++)
 { tr.cells[j].innerHTML="&nbsp;" }
 ;
 NewLine(sh1)
}

function OnKeyPress(sh1,event)
{

}

function OnKeyPressNm(sh1,event)
{
}

var newname

function NewLine(sh1)
{
 var tb=document.getElementById("TblMsg")
 var tr=tb.rows[sh1]
 tr.cells[0].style.textAlign="center"
 var a='<span style="font-size:<m:out expr='$$^W3FSZ' />;color:green;cursor:pointer" onClick="InsertRow('+sh1+')" > + </span><br /><span style="color:red;cursor:pointer;font-size:<m:out expr='$$^W3FSZ(18)' />" onClick="DeleteRow('+sh1+')" > - </span>'
 tr.cells[0].innerHTML=a
 tr.cells[1].style.textAlign="center"
 tr.cells[1].innerHTML='<input type="text" size="80" maxlength="80" onChange="OnChangeMsg(this.value,'+sh1+')" onKeyPress="OnKeyPressNm('+sh1+',event)" />'
 tr.cells[2].style.textAlign="center"
 tr.cells[2].style.direction="LTR"
 tr.cells[2].innerHTML='<m:exec expr='S %W1DAT("CHANGE")="ChangeDat(this)" W $$STDTRP^%W1DAT("","","","","","")' />'
 var prm="w3msgidk.NewLine;"+sh1
 //alert("NewLine: prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D NEWLINE^W3MSGIDK(PRM) W 1' varName='PRM' varValue='prm' />

}

function DeleteRow(sh)
{
 var tb=document.getElementById("TblMsg")
 if ( tb.rows[sh] === null ) return;
 var bgclr=Parse("<m:out expr='$$BGTB^W3CSS($$COLOR^W3CSS)' />",":",2,2)

 for ( var j=1; j< tb.rows[sh].cells.length ; j++ )
 { if ( tb.rows[sh].cells[j].style.backgroundColor=="red" )
    {
      tb.rows[sh].cells[j].style.backgroundColor=bgclr
    }
   else { tb.rows[sh].cells[j].style.backgroundColor="red" ; }
 }
 var a=<m:serverExec expr='D DELROW^W3MSGIDK(SH) W 1' varName='SH' varValue='sh' />
} 

function ChangeDat(el)
 {
    var elid=el.id
    if ( elid.indexOf("IDdd") > -1 )
     {
      var ddvl=el.value
      //alert("ddvl="+ddvl) 
      if (ddvl==='') {return false;}
      if (isNaN(ddvl)) {FocSel(el);return false;}
      if (ddvl<1 || ddvl>31) {FocSel(el);return false;}
      var prm="w3msgidk.ChangeDate;"+ddvl
      var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETDATE^W3MSGIDK("DD",PRM) W 1' varName='PRM' varValue='prm' />
      return true
    }

    if ( elid.indexOf("IDmm") > -1 )
     {
      var mmvl=el.value
      //alert("mmvl="+mmvl) 
      if (mmvl===null) {return false;}
      if (mmvl==='') { return false;}
      if (isNaN(mmvl)) {FocSel(el) ;return false;}
      if (mmvl<1 || mmvl>12) {FocSel(el);return false;}
      var prm="w3msgidk.ChangeDatMM;"+mmvl
      var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETDATE^W3MSGIDK("MM",PRM) W 1' varName='PRM' varValue='prm' />
      return true
      }

    if ( elid.indexOf("IDyy") > -1 )
     {
      var yyvl=el.value
      //alert("yyvl="+yyvl) 
      if (yyvl===null) {return false;}
      if (yyvl==='') {return false;}
      if (isNaN(yyvl)) {MsgA("WRONG");FocSel(el);return false;}
      var prm="w3msgidk.ChangeDatYY;"+yyvl
      var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETDATE^W3MSGIDK("YY",PRM) W 1' varName='PRM' varValue='prm' />
      return true
     }
 }
function OnLoad()
{
 SetScrollY()
}

</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3MSGIDK' />
</m:session>
</body>
</html>




