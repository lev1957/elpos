<html>
<!-- -------------------- w4lsrvcr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

var noIfrHide=0;
var colst=10


function Back()
{
  //alert("Back")
  var prm='w4lsrvcr.Back';
  if ( BackHref("HRFSRV") ) return;

  self.location.replace("w4lhb.jsp?JB="+GetJB()+"&SRVC=1");
  return;
} 

function NomSrv()
{
 return "<m:out expr='$G(%ARG("NOM"))' />"
}

function Comment()
{
 return GetVl("comment")
}

function Descr()
{
 return GetVl("descr")
}

function Cust()
{
 return "<m:out expr='$G(%ARG("LKH"))' />"
}

function CustName()
{
 return GetVl("custname")
}

function Addr()
{
 return GetVl("addr")
}

function Pele()
{
 return GetVl("tel2")
}

function Dev()
{
 return GetVl("dev")
}

function Model()
{
 return GetVl("model")
}

function Serial()
{
 return GetVl("serial")
}

function Dop1()
{
 return GetVl("dop1")
}

function Dop2()
{
 return GetVl("dop2")
}

function Dop3()
{
 return GetVl("dop3")
}

function WarrantyDocNmb()
{
 return GetVl("warrdoc")
}

function FlagWarr()
{
 var i,vl ; 
 vl=""
 var rads=document.getElementsByName("warrflag")
 if ( rads[0].checked) return '1' 
 return '0'
}

function Submit(cust)
{
 SaveSrvCard(cust) 
}

function Hb(txt)
{
 return ClWeb(U2L(txt))
}

function SaveSrvCard()
{
 var prm="w4lsrvcr.SaveReceipt;"+NomSrv()+";"
 prm=prm+Cust()+";"
 prm=prm+Hb(Dev())+";"
 prm=prm+Model()+";"
 prm=prm+Serial()+";"
 prm=prm+Hb(Dop1())+";"
 prm=prm+Hb(Dop2())+";"
 prm=prm+Hb(Dop3())+";"
 prm=prm+WarrantyDocNmb()+";"
 prm=prm+FlagWarr()+";"
 prm=prm+Hb(Descr())
 ;
 //alert("prm="+prm)
 var Nom=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4LSRVCR(PRM)' varName='PRM' varValue='prm' />
 //alert("Nom="+Nom)

 if (isNaN(Nom))
 {
   MsgA(Nom);
   //alert(1)
   Back();
   return false ;
 }

 var divbut=GetId("divbut")
 divbut.style.visibility="hidden"

 Print(Nom)
 return true;
}

function Print(Nom)
{
 var to="w4lsrvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&PRINT=1"
 self.location.replace(to)
}

function ShowSrvCard(Nom)
{
 var to="w4lsrvw.jsp?JB="+GetJB()+"&NOM="+Nom
 self.location.replace(to)
}


function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))' >
  self.print()

  setTimeout(function(){Back()},PRINTDELAY)
  return 
 </m:if>

 FocSelID("custcd")
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$MYNAME^W4KOTHSB)' /></span>

   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4LSRVCR' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































