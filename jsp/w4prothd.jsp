<!-- -------------------- w4protrhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=P1DZ' />

<script>

<%@ include file="w1proc.jsp" %>

function ShowSndProt()
{
   if ( DatVld("DAT")===false ) return ; 

   var to="<m:out expr='$G(%ARG("BODY"))' />.jsp?JB="+GetJB()+"&DAT="+Dat("DAT")+"&ORD="+GetVl("ORD")+"&MZSM=<m:out expr='$G(%ARG("MZSM"))' />&GLPROT=<m:out expr='$G(%ARG("GLPROT"))' />&NMPROT=<m:out expr='$G(%ARG("NMPROT"))' />&SHOW=1"
   //alert("to="+to)
   var Wait="<br><br><p style='text-align:center;font-size=<m:out expr='$$^W3FSZ(22)' />'>Wait ...</p>"
   parent.rep.document.writeln(Wait)
   setTimeout(function(){parent.rep.location.replace(to)},300)
} 

function Back()
{
   if ( BackHref("HRFB",parent) ) return ;
   parent.location.replace("w4memshakim.jsp?JB="+GetJB())
} 

function OnLoad()
{
 ShowSndProt()
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

  <m:exec expr=''/>

 <m:if expr='$G(%ARG("BODY"))="w4tvpr"'>
  <m:exec expr='D ^%W1HD("TEAVPROT")' />
 </m:if>

 <m:if expr='$G(%ARG("BODY"))="w4emvnpr"'>
  <m:exec expr='D ^%W1HD("EMVNPR")' />
 </m:if>

 <m:if expr='$G(%ARG("BODY"))="w4hbmaspr"'>
  <m:exec expr='D ^%W1HD("HBMASPROT")' />
 </m:if>

 <m:if expr='$L($G(%ARG("NMPROT")))'>
  <m:exec expr='D ^%W1HD(%ARG("NMPROT"))' />
 </m:if>

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td dir="LTR"" width="25%"><m:exec expr='D ^%W1DAT("DAT",$G(DTZ),$$^%W1DICT("DATE"))' /> </td>
      <td width="5%">&nbsp;</td>
     <m:if expr='+$G(%ARG("NOORD"))=0'>
      <td width="15%"><m:out expr='$$^%W1DICT("ORDER")' />&nbsp; <input id="ORD" size="7" onFocus="this.select()"></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("showord",$$^%W1DICT("SHOW"),"w1procViewWinOrd(\'ORD\')","color:blue","wh,22")' /></td>
      <td>&nbsp;</td>
     </m:if>
      <td><m:exec expr='D ROUNDBUT^%W1JS("show",$$^%W1DICT("SHOWSNDPROT"),"ShowSndProt()","color:blue","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 
  </table>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































