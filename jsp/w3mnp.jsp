<html>
<!-- --------------------- W3MNP.JSP ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<%@ include file="w800.jsp" %>

<m:exec expr='S EEFROM="W3MNP" D ^%W1ARG S ITEMSHOW=$$^W4CLWTXT($G(ITEMSHOW))' />
<m:exec expr='I $L(ITEMSHOW) D PUT^%W1PRM("STPAR",$$CNWEB^%L1FRM("0~"_ITEMSHOW))' />
<m:exec expr='I $L(ITEMSHOW)=0 D KILL^%W1PRM("STPAR")' />

  <m:if expr='$$^%W1DIR="RTL"&($G(ITEMSHOW)="")' >
   <frameset cols = "75%, 25%" frameborder="0" framespacing="0" >

     <m:if expr='$L($G(%ARG("SRCH")))' >
      <frame noresize="noresize" src ="w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=<m:out expr='$G(%ARG("NMB"))' />&MENU=1&CDKV=<m:out expr='$G(CDKV)' />&SRCH=<m:out expr='$G(%ARG("SRCH"))' />&SCRY=<m:out expr='$G(SCRY)' />&SHOW=<m:out expr='+$G(CDKV)' />" name="prt" id="idprt"/>
     </m:if>
     <m:if expr='$L($G(%ARG("SRCH")))=0' >
      <frame noresize="noresize" src ="w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=<m:out expr='$G(%ARG("NMB"))' />&MENU=1&SHOW=0" name="prt" id="idprt" style="border-left:1px solid grey" />
     </m:if>
      <frame noresize="noresize" src ="w3hztfr.jsp?JB=<m:out expr='$G(JB)' />&NMB=<m:out expr='$G(%ARG("NMB"))' />&MENU=1&W6=<m:out expr='$$^W6ARG' />" style="border-left:1px solid grey" name="tfr" id="idtfr" />

    </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="LTR"&($G(ITEMSHOW)="")' >
    <script>
     var b=navigator.appName;
     var bord='border="2px"'
     if (b.indexOf("Explorer")>-1) { bord="" }

     <m:if expr='$$NOBORD^W3CSS!$$W^W6ARG' >
     bord=""
     </m:if>

     frbrd=1
     <m:if expr='$$NOBORD^W3CSS!$$W^W6ARG' >
     frbrd="0"
     </m:if>

     document.write('<frameset cols = "25%, 75%" frameborder="'+frbrd+'" framespacing="0" '+bord+' >')
    </script> 

      <frame noresize="noresize" src ="w3hztfr.jsp?JB=<m:out expr='$G(JB)' />&NMB=<m:out expr='$G(%ARG("NMB"))' />&MENU=1" name="tfr" id="idtfr" />
      <frame noresize="noresize" src ="w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=<m:out expr='$G(%ARG("NMB"))' />&MENU=1&CDKV=<m:out expr='$G(CDKV)' />&SCRY=<m:out expr='$G(SCRY)' />&SHOW=0&SRCH=<m:out expr='$G(%ARG("SRCH"))' />" name="prt" id="idprt"/>
    </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="RTL"&$L($G(ITEMSHOW))' >
     <script>
      var b=navigator.appName;
      var bord='border="2px"'
      if (b.indexOf("Explorer")>-1) { bord="" }

      frbrd=1
      <m:if expr='$$NOBORD^W3CSS' >
      frbrd="0"
      </m:if>

      document.write('<frameset id="w3mnpfrit" cols = "60%, 40%" frameborder="'+frbrd+'" framespacing="0" '+bord+' >')
     </script> 

      <frame noresize="noresize" src ="w3hztsf.jsp?JB=<m:out expr='$G(JB)' />&NMB=<m:out expr='$G(%ARG("NMB"))' />&MENU=1&TXT=<m:out expr='"0~"_ITEMSHOW' />&SHID=<m:out expr='$G(%ARG("SHID"))' />&W6=<m:out expr='$$^W6ARG' />&FIRST=1" style="border-left:1px solid grey" name="tsf" id="idtsf" />
      <frame scrolling="no" noresize="noresize" src ="w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=<m:out expr='$G(%ARG("NMB"))' />&MENU=1&ITEMSHOW=<m:out expr='$G(ITEMSHOW)' />&CDKV=<m:out expr='$G(CDKV)' />&SHID=<m:out expr='$G(%ARG("SHID"))' />" name="prt" id="idprt" />
    </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="LTR"&$L($G(ITEMSHOW))' >
     <script>
       var b=navigator.appName;
       var bord='border="2px"'
       if (b.indexOf("Explorer")>-1) { bord="" }
       frbrd=1
       <m:if expr='$$NOBORD^W3CSS' >
        frbrd="0"
       </m:if>
       document.write('<frameset id="w3mnpfrit" cols = "40%, 60%" frameborder="'+frbrd+'" framespacing="0" '+bord+' >')
     </script> 

      <frame noresize="noresize" src ="w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=<m:out expr='$G(%ARG("NMB"))' />&MENU=1&ITEMSHOW=<m:out expr='$G(ITEMSHOW)' />&CDKV=<m:out expr='$G(CDKV)' />&SHID=<m:out expr='$G(%ARG("SHID"))' />"
          name="prt" id="idprt" />
      <frame noresize="noresize" src ="w3hztsf.jsp?JB=<m:out expr='$G(JB)' />&NMB=<m:out expr='$G(%ARG("NMB"))' />&MENU=1&TXT=<m:out expr='"0~"_ITEMSHOW' />&SHID=<m:out expr='$G(%ARG("SHID"))' />&FIRST=1" name="tsf" id="idtsf"/>
    </frameset>
  </m:if>

</m:session>
</html>







































































