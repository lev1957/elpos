<!-- --------------------- W4MENUHZMH ------------------ -->
  <m:if expr='$$^%W1DIR="RTL"' >
    <frameset cols = "42%, 58%">

      <frame noresize="noresize" src ="w3hzord.jsp?JB=<m:out expr='$G(JB)' />&BACK=<m:out expr='$G(BACK)' />&NMB=<m:out expr='$$GETP^%W1PRM("NMB")'/>&MENU=1&HZMH=<m:out expr='$G(%ARG("HZMH"))' />&W6=<m:out expr='$$^W6ARG' />" name="ord" id="idord"/>

      <frame noresize="noresize" src ="w3mnp.jsp?JB=<m:out expr='$G(JB)' />&NMB=<m:out expr='$$GETP^%W1PRM("NMB")' />&MENU=1&CDKV=<m:out expr='$G(CDKV)' />&SCRY=<m:out expr='$G(SCRY)' />&NEWPAGE=<m:out expr='$G(%ARG("NEWPAGE"))' />" name="mnp" id="idmnp"/>

    </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="LTR"' >
    <frameset cols = "58% ,42%">

      <frame noresize="noresize" src ="w3mnp.jsp?JB=<m:out expr='$G(JB)' />&NMB=<m:out expr='$$GETP^%W1PRM("NMB")' />&MENU=1&CDKV=<m:out expr='$G(CDKV)' />&SCRY=<m:out expr='$G(SCRY)' />&NEWPAGE=<m:out expr='$G(%ARG("NEWPAGE"))' />" name="mnp" id="idmnp"/>

     <frame noresize="noresize" src ="w3hzord.jsp?JB=<m:out expr='$G(JB)' />&BACK=<m:out expr='$G(BACK)' />&NMB=<m:out expr='$$GETP^%W1PRM("NMB")' />&MENU=1&HZMH=<m:out expr='$G(%ARG("HZMH"))' />&W6=<m:out expr='$$^W6ARG' />" name="ord" id="idord"/>
    </frameset>
  </m:if>

