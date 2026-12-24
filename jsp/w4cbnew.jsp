<html>
<!-- -------------------- w4lcb.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

var colst=10


function OnChangeSum(el)
{
   var idel=el.id
   GetId(elid).value=Format(GetVl(elid),2)
}

function Back()
{
  <m:if expr='+$G(%ARG("GROUP"))=0'>
   self.location.replace("w4lhb.jsp?JB="+GetJB()+"&LKH=<m:out expr='$G(%ARG("LKH"))' />&CB=1&COLMAX=100")
   return
  </m:if>
} 

function Submit(cust)
{
 var i;
 var prm="w4cbnew.Submit;"+cust+";<m:out expr='$G(%ARG("DAT"))' />;;"
 for ( i=1 ; i <colst ; i++ )
 {
  prm=prm+GetVl("cmnt"+i)+"~"+GetVl("bft"+i)+"~"+GetVl("aft"+i)+";"
 }

 //alert("prm="+prm)
 var Nom=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4LCBNEW(PRM)' varName='PRM' varValue='prm' />
 //alert("Nom="+Nom)
 if (isNaN(Nom))
 {
   MsgA(Nom);
   Back();return;
 }

 var divbut=GetId("divbut")
 divbut.style.visibility="hidden"
 GetId("invoicenumber").innerHTML="<m:out expr='$$^%W1DICT("RECEIPTNMB")' /> "+Nom
 GetId("makor").innerHTML="<m:out expr='$$^%W1DICT("ORIGINAL")' /> "
 self.print()

 var to="w4lcbvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&LKH="+cust+"&PRINT=1"
 ;
 var cmd="self.location.replace('"+to+"')"
 //alert("cmd="+cmd)
 setTimeout(cmd,PRINTDELAY)
 return 

}

function OnLoad()
{
 <m:if expr='$G(%ARG("GROUP"))' >
   Submit('<m:out expr='$G(%ARG("LKH"))' />')
 </m:if>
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

  <m:exec expr='D ^W4LCB' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































