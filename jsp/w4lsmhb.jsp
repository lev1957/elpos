<html>
<!-- -------------------- w4lsmhb.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LSMHB")' />
</m:if>
<m:exec expr='D INIT^W4LSMHB' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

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
 var prm="w4hzghsb.ClickChkBox;"+NomHb+";"+tot
 //alert("prm="+prm)

 var el=GetId("chk"+NomHb)

 if (el.checked) 
  {
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$OPEN^W4LSMHB(PRM)' varName='PRM' varValue='prm' />
  }


 if (!el.checked) 
  {
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLOSE^W4LSMHB(PRM)' varName='PRM' varValue='prm' />
  }

  GetId("totalopened").innerHTML=Format(OpenSum(),2)
} 

function OpenSum()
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

function Cust()
{
 return GetHTML("lkh")
}

function Print()
{
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&PRINT")
  self.location.replace(hrf+"&PRINT=1")
  /*
  GetId("divbut").style.visibility="hidden"
  self.print()
  setTimeout(function(){Back()},PRINTDELAY)
  */
}

function Back()
{
 BackHref("HRFB")
} 

function Submit()
{
 var cust=GetVl("custcd")

 var prm="w4hzgshb.Submit;"

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4LSMHB(PRM)' varName='PRM' varValue='prm' />

 //alert("a="+a)
 setTimeout(function(){Back()},PRINTDELAY)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))' >
  self.print()
  setTimeout(function(){Back()},PRINTDELAY)
  return
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' ">

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : 
     <m:out expr='$$^%W1DICT("INVOICESCLOSINGLIST")' />
     </span>
   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4LSMHB' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































