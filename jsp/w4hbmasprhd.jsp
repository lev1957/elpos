<!-- -------------------- w4hbmasprhd.jsp ---------------- -->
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

   var to="w4hbmaspr.jsp?JB="+GetJB()+"&DAT="+Dat("DAT")+"&HB="+GetVl("HB")+"&ORD="+GetVl("ORD")+"&SHOW=1"
   //alert("to="+to)
   parent.rep.location.replace(to)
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

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td dir="LTR""><m:exec expr='D ^%W1DAT("DAT",$G(DTZ),$$^%W1DICT("DATE"))' /> </td>
      <td width="10%">&nbsp;</td>
      <td><m:out expr='$$^%W1DICT("INVOICE")' />&nbsp; <input id="HB" size="7"></td>
      <td><m:out expr='$$^%W1DICT("ORDER")' />&nbsp; <input id="ORD" size="7"></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("show",$$^%W1DICT("SHOWSNDPROT"),"ShowSndProt()","color:blue","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 
  </table>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































