<html>
<!-- -------------------- w4sgmhb.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SGMHB")' />
</m:if>
<m:exec expr='D INIT^W4SGMHB' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function Do()
{
 var len=GetVl("who").length
 if ( len<2 )
 {
   MsgA("OPERATORNAMEISWRONG")
   GetId("who").focus()
   return
 }
 var to=HrefWithoutFirst(self)
 to=HrefWithoutPrmS(to,"WHO")
 to=to+"&WHO="+ClrVl("who")

 self.location.replace(to)
}

function TblInvoices()
{
 return GetId("listinvoices")
}

function GetHbNom(nomst)
{
  var hb
  var tbl=TblInvoices()
  if ( isNaN(nomst)) return ""
  if ( nomst <1 || nomst > ( tbl.rows.length -1) ) { return "" }
  hb=tbl.rows[nomst].cells[0].innerHTML;
  hb=hb.replace(/\&nbsp;/gi,"")
  return hb
}

function ClickChkBox(sh,NomHb)
{
 var tot=GetNumHTML("tot"+sh)
 var prm="w4sgmhb.ClickChkBox;"+NomHb+";"+tot
 //alert("prm="+prm)

 var el=GetId("chk"+NomHb)

 if (el.checked) 
  {
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLOSE^W4SGMHB(PRM)' varName='PRM' varValue='prm' />
  }

 if (!el.checked) 
  {
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$OPEN^W4SGMHB(PRM)' varName='PRM' varValue='prm' />
  }

  GetId("totalclosed").innerHTML=Format(ClosedSum(),2)
} 

function ClosedSum()
{
 var i,hb,sum;
 sum=0
 var tbl=TblInvoices()
 var tblrows=tbl.rows.length
 //alert("tblrows="+tblrows)
 for ( i=1 ; i<tblrows ; i++ )
 {
  hb=GetHbNom(i)
  if ( GetId("chk"+hb).checked )
  {
   sum=+sum+(+GetNumHTML("tot"+i))
  }
 }
 return sum
} 

function CloseInvoices()
{
   var cdvl=GetVl("custcd")
   /*
   var len= GetVl("who").length
   //alert("len="+ len )
   if ( len < 2 )
   { 
    MsgA("OPERATORNAMEISWRONG")
    GetId("who").focus()
    return
   }
   */
   if ( !CheckData() ) { return;  }

   var to="w4sgmhb.jsp?JB="+GetJB()+"&LKH="+cdvl+"&WHO=<m:out expr='$G(%ARG("WHO"))' />&FIRST=1"
   self.location.replace(to)
}

function Cust()
{
 return "<m:out expr='$G(%ARG("LKH"))' />"
}

function Print()
{
  GetId("divbut").style.visibility="hidden"
  self.print()
  setTimeout(function(){Back()},PRINTDELAY)
}

function Back()
{
 BackHref("HRFB")
} 

function Submit()
{
 var cust=GetVl("custcd")

 var who="<m:out expr='$G(%ARG("WHO"))' />"
 //who=ClrRkv(who)
 var prm="w4sgmhb.Submit;"+cust+";"+who
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4SGMHB(PRM)' varName='PRM' varValue='prm' />

 setTimeout(function(){Back()},PRINTDELAY)
}

function OnLoad()
{
  var who=GetId("who")
  if ( who !== null && who !== undefined ) { who.focus(); return }

  var custcd=GetId("custcd")
  if ( custcd !== null && custcd !== undefined ) { custcd.focus() ; return }


}

</script>
</head>

<body onLoad='OnLoad()' ">

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : 
     <m:out expr='$$^%W1DICT("INVOICESCLOSING")' />
     </span>
   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4SGMHB($G(%ARG("LKH")))' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































