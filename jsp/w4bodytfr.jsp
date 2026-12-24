
      <m:exec expr='D KILL^%W1PRM("SHOWRCPT")' />

      <m:if expr='$$GRITVW^W4PRM&(+$$^W4AIN=0)' >
       <frame noresize="noresize" src ="w4grit.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1" scrolling="<m:out expr='$S($G(@$$^W4MAIN("TMPIZZA")):"yes",1:"no")' />" name="tfr" id="idtfr"/>
      </m:if>


      <m:if expr='(+$$GRITVW^W4PRM=0)&(+$G(%ARG("CDKV"))=0!($G(%ARG("UR"))<2))&(+$$^W4AIN=0)' >

        <m:if expr='+$$TLMTN^W4L($$GETP^%W1PRM("NMB"))=0'>
         <frame noresize="noresize" scrolling="yes" src ="w4hztfr.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1" name="tfr" id="idtfr"/>
        </m:if>
 
        <m:if expr='$$TLMTN^W4L($$GETP^%W1PRM("NMB"))'>
         <frame noresize="noresize" src ="w4gcoup.jsp?JB=<m:out expr='+$G(JB)' />&VP=<m:out expr='$$VP^W4GCOUP'/>&VZ=PAY&FIRST=1" name="tfr" id="idtfr"/>
        </m:if>
 
      </m:if>


      <m:if expr='$$TLMTN^W4L($$GETP^%W1PRM("NMB"))'>
        <frame noresize="noresize" src ="w4gcoup.jsp?JB=<m:out expr='+$G(JB)' />&VP=<m:out expr='$$VP^W4GCOUP'/>&VZ=PAY&FIRST=1" name="tfr" id="idtfr"/>
      </m:if>

       <m:if expr='+$$TLMTN^W4L($$GETP^%W1PRM("NMB"))=0'>
        <m:if expr='(+$$GRITVW^W4PRM=0)&(+$G(%ARG("CDKV"))&($G(%ARG("UR"))>1)&(+$$^W4AIN=0))' >
         <frame noresize="noresize" scrolling="yes" src ="w4hzprtn.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$G(%ARG("CDKV"))' />&FIRST=1" name="tfr" id="idtfr"/>
        </m:if>

       <m:if expr='$$^W4AIN' >
        <frame noresize="noresize" src ="w4hzai.jsp?JB=<m:out expr='+$G(JB)' />&TXT1=<m:out expr='$$^W4CLWTXT($$GETP^%W1PRM("TXT1"))' />&TXT2=<m:out expr='$$^W4CLWTXT($$GETP^%W1PRM("TXT2"))' />&FIRST=1" name="tfr" id="idtfr"/>
       </m:if>
      </m:if>



