<html>
<!-- -------------------- w4dlvnonhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$$^W4DZ' />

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

   var tkfo=GetVl("TKFO")
   var minords=GetVl("MINORDS")
   PutHrf("REPBACK",parent.location.href)

   var prm="w4dlvnohd.Submit;"+GetVl("MSD")
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D:+PRM=0 KILL^%W1PRM("MSD") D PUT^%W1PRM("REPNAME","DLVNONREPORT") W 1' varName='PRM' varValue='prm' />

   var to="w4dlvnonrep.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&TKFO="+tkfo+"&MINORDS="+minords+"&MSD="+GetVl("MSD")

   parent.rep.location.replace(to)
   self.location.replace(self.location.href+"&WAIT=1")
} 

function Back()
{
   //if ( BackHref("HRFB",parent) ) return ;
   var win=parent
   parent.location.replace("w3stam.jsp?JB="+GetJB())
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

   <span style="color:white">
   <m:out expr='$$^%W1DICT("DLVNONREPORT")' />

   </td>
  </tr>
  </table>

 <m:if expr='$G(%ARG("WAIT"))' >
  <table dir="<m:out expr='$$^%W1DIR' />" style="font-size:<m:out expr='$$^W3FSZ(14)' />">
   <tr><td id="wait"><m:out expr='$$^%W1DICT("WAIT")' /></td></tr>
  </table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td width="7%"><m:out expr='$$^%W1DICT("NOORDSINPERIOD")' /></td>
      <td dir="LTR" width="<m:out expr='$S($$1024^W4WDSCR:18,1:12)'/>%"><m:exec expr='D ^%W1DAT("MEDAT",+$H-91,$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR" width="<m:out expr='$S($$1024^W4WDSCR:25,1:15)'/>%"><m:exec expr='D ^%W1DAT("ADDAT",+$H,$$^%W1DICT("UNTILDATE"))' /> </td>

      <td><m:out expr='$$^%W1DICT("BUTORDEREDINPERIOD")' />
       <m:exec expr='D ASKSEL^W4DLVNON' />
      </td>
      <td width="<m:out expr='$S($$1024^W4WDSCR:10,1:18)'/>%">
        <m:exec expr='D MINORDS^W4DLVNON' />
      </td>

      <td>
       <m:exec expr='D ASKMSD^W4DLVNON' />
      </td> 

      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
 </m:if>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































