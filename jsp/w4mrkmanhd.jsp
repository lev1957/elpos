<!-- -------------------- w4mrkmanhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$S($$GETP^%W1PRM("W4LKH"):+$H,1:P1DZ)' />
<m:if expr='$G(%ARG("FIRST"))'>
 <m:exec expr='K @$$^W4MAIN("S111") D PUT^%W1PRM("MRKMANEND",0)' />
</m:if>

<script>

<%@ include file="w1proc.jsp" %>

function MeDat()
{
}

function AdDat()
{
}

function Submit()
{
   if ( DatVld("MEDAT")===false ) return ; 
   if ( DatVld("ADDAT")===false ) return ; 

   PutHrf("REPBACK",parent.location.href)
   var prm="w4mrkmanhd.Submit;"

   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","MRKMAN") W 1' varName='PRM' varValue='prm' />

   var to="w4mrkmanrep.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&SHOW=1"
   //alert("to="+to)
   parent.rep.location.replace(to)

   var hrf=HrefWithoutFirst(self)
   self.location.replace(hrf+"&WAIT=1")
} 

function ShowSndProt()
{
 var to="w4mrkmanprot.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&FIRST=1"
 //alert("to="+to)
 parent.rep.location.replace(to)
}

function Back()
{
   if ( BackHref("HRFB",parent) ) return ;
   parent.location.replace("w4bo.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("MRKMAN")' />

   </td>
  </tr>
  </table>

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
    <m:if expr='+$G(%ARG("WAIT"))=0' >
      <td dir="LTR""><m:exec expr='D ^%W1DAT("MEDAT",$G(DTZ),$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR"><m:exec expr='D ^%W1DAT("ADDAT",$G(DTZ),$$^%W1DICT("UNTILDATE"))' /> </td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SEND"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("show",$$^%W1DICT("SHOWSNDPROT"),"ShowSndProt()","color:blue","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
    </m:if>

    <m:if expr='+$G(%ARG("WAIT"))' >
     <td style="text-align:center;color:green;font-weight:bold">
      <m:out expr='$$^%W1DICT("WAIT")'/>
     </td>
    </m:if>
   </tr> 
  </table>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































