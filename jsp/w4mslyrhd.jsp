<html>
<!-- -------------------- w4mslyrhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$S($$GET^%W1PRM("W4LKH"):+$H,1:P1DZ)' />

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
   PutHrf("REPBACK",parent.location.href)
   var prm="w4deprephd.Submit;"
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","DLVREPYEARMONTH") W 1' varName='PRM' varValue='prm' />

   var mkrdat=document.getElementsByName("mkrdat")
   var mkrd=""
   if (mkrdat[0].checked) mkrd=0
   if (mkrdat[1].checked) mkrd=1
   if (mkrdat[2].checked) mkrd=2

   var to="w4mslyrrep.jsp?JB="+GetJB()+"&YY="+GetVl("YY")+"&MM1="+GetVl("MM1")+"&MM2="+GetVl("MM2")+"&MKRDAT="+mkrd+"&SHOW=.5"

   parent.rep.location.replace(to)

   var to=self.location.href+"&WAIT=1"
   //alert("to="+to)
   self.location.replace(to)
} 

function Print()
{
 var hrf=parent.rep.location.href
 hrf=HrefWithoutPrmS(hrf,"&PRINT")
 hrf=hrf+"&PRINT=1"
 parent.rep.location.replace(hrf)
}

function Back()
{
   if ( BackHref("HRFB",parent) ) return ;
   parent.location.replace("w4reports.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center" dir="<m:out expr='$$^%W1DIR' />" > 

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("DLVREPYEARMONTH")' />

   </td>
  </tr>
  </table>

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="90%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>

      <td ><m:exec expr='D SELYY^W4DEPREP' /> </td>
      <td ><m:exec expr='S %ARG("MM")=$G(%ARG("MM1")) D SELMM^W4DEPREP("MM1","FROMMONTH")' /> </td>
      <td ><m:exec expr='S %ARG("MM")=$G(%ARG("MM2")) D SELMM^W4DEPREP("MM2","TOMONTH")' /> </td>
      <td width=""5%"">
       &nbsp;
      </td>
      <td>
       <m:out expr='$$^%W1DICT("PERPAYDATE")'/>
       <input type="radio" name="mkrdat" <m:out expr='$S(+$G(%ARG("MKRDAT"))=0:"checked=""checked""",1:"")'/> />
      </td>
      <td>
       <m:out expr='$$^%W1DICT("PERDLVDATE")' />
       <input type="radio" name="mkrdat" <m:out expr='$S(+$G(%ARG("MKRDAT"))=1:"checked=""checked""",1:"")'/> />
      </td>
      <td>
       <m:out expr='$$^%W1DICT("PERAUTHDATE")' />
       <input type="radio" name="mkrdat" <m:out expr='$S(+$G(%ARG("MKRDAT"))=2:"checked=""checked""",1:"")'/> />
      </td>
      <td>&nbsp;</td> 
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <m:if expr='$G(%ARG("SHOW"))=1'>
       <td><m:exec expr='D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:blue","wh,22")' /></td>
      </m:if> 
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
 </m:if>

 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































