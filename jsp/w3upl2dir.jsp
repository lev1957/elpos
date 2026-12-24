

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />
<script>
 <m:exec expr='D PARSE^%W1JS' />
<%@ include file="w1procg.jsp" %>
</script>

<SCRIPT language="javascript">
  var alrt="OK=<m:out expr='$G(%ARG("OK"))' /> CD=<m:out expr='$G(%ARG("CD"))' />"
  alrt=alrt+" MSD=<m:out expr='$G(%ARG("MSD"))' /> PRE=<m:out expr='$G(%ARG("PRE"))' />"
  alrt=alrt+" ER=<m:out expr='$G(%ARG("ER"))' />"

  //alert(alrt)

  <m:if expr='$G(%ARG("OK"))="false"' >
   alert("Error :<m:out expr='$G(%ARG("ER"))' />")
  </m:if>

  <m:if expr='$G(%ARG("OK"))="true"' >
   var a=0
   var fl="<m:out expr='$G(%ARG("FL"))'/>"
     var prm="<m:out expr='$G(%ARG("OK"))' />;"+fl+";<m:out expr='%ARG("CD")' />;<m:out expr='%ARG("MSD")' />;<m:out expr='$G(%ARG("PRE"))' />"
     //alert("w3upload:prm="+prm)
     var er=<m:serverExec expr='W $$^W3UPLPIC(PRM)' varName='PRM' varValue='prm' />
     er=Trim(er)
     if (er=='0') {alert('Uploaded '+fl); }
     else { alert('Error '+er) }
   </m:if>

   if ( !BackHref("HRFBPIC"))
   {
    parent.location.reload()
   }

  //history.back(1)
</SCRIPT>
</m:session>






