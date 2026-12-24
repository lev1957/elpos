<html>
<!-- --------------------- W4MNSMALL ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4MENU" D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='D INIT^W4MENU' />

<frameset rows = "120px,600px,120px" frameborder="0" framespacing="0" >
   <frame scrolling="no" noresize="noresize" src ="w4menuhd.jsp?JB=<m:out expr='+$G(JB)' />&ITEMSHOW=<m:out expr='$G(ITEMSHOW)' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />"  name="hd" id="idhd" />

  <m:if expr='$$^W4SMSHOW="ORD"' > 
   <frame noresize="noresize" src ="w4hzord.jsp?JB=<m:out expr='+$G(JB)' />" name="tfr" id="idtfr"/>
  </m:if>

  <m:if expr='($$^W4SMSHOW="ORD")=0' > 

   <m:if expr='$G(ITEMSHOW)=""' >
      <m:if expr='(+$G(%ARG("CDKV"))=0!($G(%ARG("UR"))<2))&(+$$^W4AIN=0)' >
       <frame noresize="noresize" src ="w4hztfr.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1" name="tfr" id="idtfr"/>
      </m:if>

      <m:if expr='+$G(%ARG("CDKV"))&($G(%ARG("UR"))>1)&(+$$^W4AIN=0)' >
       <frame noresize="noresize" src ="w4hzprtn.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$G(%ARG("CDKV"))' />&FIRST=1" name="tfr" id="idtfr"/>
      </m:if>

      <m:if expr='$$^W4AIN' >
       <frame noresize="noresize" src ="w4hzai.jsp?JB=<m:out expr='+$G(JB)' />&TXT1=<m:out expr='$$^W4CLWTXT($$GETP^%W1PRM("TXT1"))' />&TXT2=<m:out expr='$$CLWEB^%L1FRM($$GETP^%W1PRM("TXT2"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="tfr" id="idtfr"/>
      </m:if>
   </m:if>

   <m:if expr='$L($G(ITEMSHOW))' >
      <frame noresize="noresize" src ="w4hztsf.jsp?JB=<m:out expr='+$G(JB)' />&TXT=<m:out expr='"0~"_$$^W4CLWTXT($P(ITEMSHOW,"!"))' />" name="tfr" id="idtfr"/>
   </m:if>

  </m:if>

  <frame noresize="noresize" src ="w4menubt.jsp?JB=<m:out expr='+$G(JB)' />" name="bot" id="idbot" />

 </frameset>
</m:session>
</html>







































































