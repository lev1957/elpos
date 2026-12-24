%W1JSPID(%PKG) ; [ 09.04.07 14:57 ] [
 W "<m:if expr='$D(%ARG(""JB""))' >",!
 W "  <m:setSessionId expr='%ARG(""JB"")' />",!
 W "  <m:set varName=""JB"" varValue='%ARG(""JB"")' />",!
 W "</m:if>",!
 W "<m:if expr=""'$D(JB)"" >",!
 W "   <m:set varName=""JB"" varValue='$$^%W1SsID("""_%PKG_""")' />",!
 W "   <m:setSessionId expr='JB' />",!
 W "</m:if>",!
 W "<br>",!
 W "<m:out expr='""Session ID=""_JB' />",!
 Q
