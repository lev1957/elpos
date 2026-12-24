

<!-- --------------------- W4MENUTSF ------------------ -->
 <m:if expr='+$$ITEMSHOW^W4PIZZA($G(ITEMSHOW))=0' >
  <m:if expr='$$^%W1DIR="RTL"&$L($G(ITEMSHOW))' >
    <frameset cols = "40%,60%" frameborder="0">
      <frame noresize="noresize" src ="w4hzord.jsp?JB=<m:out expr='+$G(JB)' />&SCRY=<m:out expr='$G(%ARG("SCRY"))' />" name="ord" id="idord"/>
      <frame noresize="noresize" noscrollx=1 src ="w4hztsf.jsp?JB=<m:out expr='+$G(JB)' />&TXT=<m:out expr='"0~"_$$^W4CLWTXT($P(ITEMSHOW,"!"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="tfr" id="idtfr"/>
    </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="LTR"&$L($G(ITEMSHOW))' >
    <frameset cols = "60%,40%" frameborder="0" >
      <frame noresize="noresize" src ="w4hztsf.jsp?JB=<m:out expr='+$G(JB)' />&TXT=<m:out expr='"0~"_$$^W4CLWTXT($P(ITEMSHOW,"!"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="tfr" id="idtfr"/>
      <frame noresize="noresize" src ="w4hzord.jsp?JB=<m:out expr='+$G(JB)' />&SCRY=<m:out expr='$G(%ARG("SCRY"))' />"  name="ord" id="idord"/>
    </frameset>
  </m:if>
 </m:if>


 <m:if expr='$$ITEMSHOW^W4PIZZA($G(ITEMSHOW))' >
  <frame noresize="noresize" src ="w4hztsf.jsp?JB=<m:out expr='+$G(JB)' />&TXT=<m:out expr='"0~"_$$^W4CLWTXT($P(ITEMSHOW,"!"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="tfr" id="idtfr"/>
 </m:if>



































































