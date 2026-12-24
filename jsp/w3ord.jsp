
<html>
<!-- ----------------------  W3ORD ----------------- -->
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='D ^%W1ARG' />

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S FULLWIN0=$G(%ARG("FULLWIN")) S MSD=$$GET^%W1PRM("MSD")' />
<m:exec expr='D KILL^%W3DEB("W3ORD") D PUT^%W3DEB("W3ORD","JB=JB & CODE=CODE & MSD=MSD & ARG=[%ARG")' />


<m:if expr='$G(CODE)' > 
 <m:exec expr='D PUT^%W1PRM("CODE",CODE)' />
</m:if>

<m:if expr='$G(BACK)=2&($$D^W3TMPORD(JB)#2)' >  <!-- COPY ORDER -->
 <m:exec expr='D COPY^W3HZORD(JB)' />
</m:if>

<script>
function FrameBorder()
{
 if (Browser()=="IE") return 0; 
 return 1;
}
</script>

<m:if expr='$$^%W1LNG="H"'>
<frameset rows = "95pt,69%,16%" >
</m:if>

<m:if expr='($$^%W1LNG="H")=0'>
<frameset rows = "120pt,62%,15%" >
</m:if>
  <frame src ="w3ordhd.jsp?JB=<m:out expr='$G(JB)' />&CODE=<m:out expr='$G(%ARG("CODE"))' />&BACK=<m:out expr='$G(%ARG("BACK"))' />" name="hd" id="idhd" />
  <m:if expr='$$^%W1DIR="RTL"' >
    <frameset cols = "31%,24%,30%,15%">
      <frame src ="w3hzord.jsp?JB=<m:out expr='$G(JB)' />&BACK=<m:out expr='$G(BACK)' />" name="ord" id="idord"/>
      <frameset rows ="65pt,80%" >
        <frame scrolling="no" src ="w3hzdsc.jsp?JB=<m:out expr='$G(JB)' />" name="dsc" id="iddsc"/>
        <frame src ="w3hztsf.jsp?JB=<m:out expr='$G(JB)' />" name="tsf" id="idtsf"/>
      </frameset>
      <frameset rows ="65pt,80%" >
        <frame src ="w3hzhip.jsp?JB=<m:out expr='$G(JB)' />&SHOW=1" name="hip" id="idhip"/>
        <frame src ="w3hzprt.jsp?JB=<m:out expr='$G(JB)' />" name="prt" id="idprt"/>
      </frameset>
      <frame src ="w3hztfr.jsp?JB=<m:out expr='$G(JB)' />" name="tfr" id="idtfr"/>
    </frameset>
  </m:if>
  <m:if expr='$$^%W1DIR="LTR"' >
    <frameset cols = "15%,31%,22%,32%">
      <frame src ="w3hztfr.jsp?JB=<m:out expr='$G(JB)' />" name="tfr" id="idtfr"/>
      <frameset rows ="65pt,80%" >
        <frame src ="w3hzhip.jsp?JB=<m:out expr='$G(JB)' />&SHOW=1" name="hip" id="idhip"/>
        <frame src ="w3hzprt.jsp?JB=<m:out expr='$G(JB)' />" name="prt" id="idprt"/>
      </frameset>
      <frameset rows ="65pt,80%" >
        <frame src ="w3hzdsc.jsp?JB=<m:out expr='$G(JB)' />" name="dsc" id="iddsc"/>
        <frame src ="w3hztsf.jsp?JB=<m:out expr='$G(JB)' />&FIRST=1" name="tsf" id="idtsf"/>
      </frameset>
      <frame src ="w3hzord.jsp?JB=<m:out expr='$G(JB)' />&BACK=<m:out expr='$G(BACK)' />" name="ord" id="idord"/>
    </frameset>
  </m:if>
  <frame src ="w3ordbt.jsp?JB=<m:out expr='$G(JB)' />" name="bot" id="idbot" />
</frameset>

</m:session>
</html>




































































































