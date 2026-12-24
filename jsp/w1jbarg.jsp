
<m:if expr='$G(%ARG("JB"))' >
  <m:setSessionId expr='%ARG("JB")' />
</m:if>  

<m:if expr='$$^W4SMALL!$$^W4TABLET'>
 <m:if expr='$$^W4SMALL'>
  <meta name="viewport" content="user-scalable=no, width=device-width, initial-scale=1.0, maximum-scale=1.0">
 </m:if>
 <m:if expr='($$^W4TABLET=1&($$GETP^%W1PRM("WDSCR")<1100))'>
  <meta name="viewport" content="user-scalable=no, width=device-width, initial-scale=0.8, maximum-scale=0.8">
 </m:if>
 <m:if expr='($$^W4TABLET=1&($$GETP^%W1PRM("WDSCR")>1099))'>
  <meta name="viewport" content="user-scalable=no, width=device-width, initial-scale=1.0, maximum-scale=1.0">
 </m:if>
 <m:if expr='$$^W4TABLET=2&(+$$GETP^%W1PRM("W4BO")=0)'>
  <meta name="viewport" content="user-scalable=no, width=device-width, initial-scale=.25,maximum-scale=.25">
 </m:if>
 <m:if expr='$$^W4TABLET=2&$$GETP^%W1PRM("W4BO")'>
  <meta name="viewport" content="user-scalable=no, width=device-width, initial-scale=.32,maximum-scale=.32">
 </m:if>
</m:if>

<m:if expr='($$GETP^%W1PRM("DLVWEB")="")=0' >
 <meta name="viewport" content="user-scalable=no, width=device-width, initial-scale=.8,maximum-scale=.8">
</m:if>





