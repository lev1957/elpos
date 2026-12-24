<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr="'$G(JB)" >
  <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<m:exec expr='D ^%W1ARG S MSD=$$GET^%W1PRM("MSD")' />
<m:exec expr='D KILL^%W3DEB("W3ORD") D PUT^%W3DEB("W3MENU","JB=JB & MSD=MSD & ARG=[%ARG")' />
<m:if expr='$G(MSD)' > 
 <m:exec expr='S $ZGBLDIR=$$^W3UCI(MSD)' />
</m:if>

<frameset rows = "15%,75%,10%">
  <frame src ="w3menuhd.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='MSD'/>"  name="hd" id="idhd" />
  <frameset cols = "34%, 33%,33%">
    <frame src ="w3hztsf.jsp" name="tsf" id="idtsf"/>
    <frame src ="w3hzprt.jsp" name="prt" id="idprt"/>
    <frame src ="w3hztfr.jsp?NMB=00000" name="tfr" id="idtfr"/>
  </frameset>
  <frame src ="w3menubt.jsp" name="bot" id="idbot" />
</frameset>

</m:session>
</html>



























































