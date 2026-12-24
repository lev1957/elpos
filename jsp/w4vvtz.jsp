<html>
<!-- -------------------- w4vvtz.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<style>
 <m:exec expr='D PUT^%W1PRM("SIMUL",1) D ^W3CSM' />
</style>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function OnKeyPress(ev)
{
 var vl=ev.keyCode
 if ( vl == null || vl == undefined || vl == 0 ) vl=ev.which
 if ( vl == null || vl == undefined ) return

 if ( EnterPressed(vl) )
 {
  Sbm()
  return
 }
}

function Sbm()
{
    var Nom="<m:out expr='$G(%ARG("HB"))' />"
    var coddoc="<m:out expr='$G(%ARG("CODDOC"))'/>"

    var prm="w4vvtz.Submit;"+Nom+";"+coddoc+";"+GetVl("rkvid")
    //alert("w4vvtz.Sbm;prm="+prm)
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4VVTZ(PRM)' varName='PRM' varValue='prm' />
    //alert("w4vvtz.Sbm;a="+a)

    parent.ifrHide("MUST")

    <m:if expr='$G(%ARG("VVHBMS"))'>
     parent.ifrHide("MUST")
     return
    </m:if>

    ShowInvoice(Nom,coddoc)
}

function ShowInvoice(Nom,coddoc,notz)
{
  if ( typeof notz == "undefined" ) notz="0"

  if ( coddoc == "HMK" )
  {
    parent.location.reload()
    return
  }

  if ( coddoc == "H" || coddoc == "TZ" )
  {
    var cust="<m:out expr='$G(%ARG("CUST"))' />"
    var prn="<m:out expr='$G(%ARG("PRN"))' />"
    var csr="<m:out expr='$G(%ARG("CSR"))' />"
    var group="<m:out expr='$G(%ARG("GROUP"))' />"
    var dat="<m:out expr='$G(%ARG("DAT"))' />"

    <m:if expr='+$G(%ARG("YAD"))=0'>
      parent.ShowInvoice(Nom,cust,prn,group,dat,notz)
     </m:if>

     <m:if expr='+$G(%ARG("YAD"))'>
       parent.ShowYadInvoice(Nom,coddoc,cust,csr,notz)
     </m:if>

     return
   }
}

function Cnc()
{
 parent.ifrHide("MUST")
 var Nom="<m:out expr='$G(%ARG("HB"))' />"
 var coddoc="<m:out expr='$G(%ARG("CODDOC"))'/>"

 ShowInvoice(Nom,coddoc,"1")
}

</script>

</head>

<body>

 <m:exec expr='D ^W4VVTZ' />

</body>
</m:session>
</html>


















































































































































































