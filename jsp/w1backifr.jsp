
 <m:if expr='($G(%ARG("WIN"))="")=0'>
  to=to+"&WIN=<m:out expr='%ARG("WIN")' />"
 </m:if>

 <m:if expr='($G(%ARG("MYID"))="")=0'>
  to=to+"&MYID=<m:out expr='%ARG("MYID")' />"
 </m:if>

