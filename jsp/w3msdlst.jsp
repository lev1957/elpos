<html>
<head>
<!-- ---------------- W3MSDLST --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG" />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3MSDLST")' />
</m:if>
<m:exec expr="D ^W3CSS,^W4CSS" />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4sort.jsp" %>

function Sort()
{
  var abc=GetVl("abcsort")
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&ABC")
  hrf=hrf+"&ABC="+abc
  self.location.replace(hrf)
}

function Print()
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&PRINT")
  hrf=hrf+"&PRINT=1"
  self.location.replace(hrf)
}

function ShowRest(msd)
{
  SaveScrollY(self,"HZGMSD")
  var prm="w3msdlst.ShowRest;"+msd
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CURMSD",PRM) W 1' varName='PRM' varValue='prm' /> 
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w3msdrg.jsp?JB="+GetJB()+"&FIRST=1&CODE="+msd+"&BACK=1"
  //alert("to="+to) 
  //CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
  self.location.replace(to)
  return
}

function Submit()
{
 var i,Id,prm
 var t=GetId("TblMsd")
 for ( i=1 ; i< t.rows.length ; i++ )
 {
   Id=t.rows[i].cells[0].id
   msd=Id.substr(3)
   prm="w3msdlst.Submit;"+msd+"~"
   prm=prm+GetVl("tel"+msd)+"~"
   prm=prm+GetVl("pele"+msd)+"~"
   prm=prm+GetVl("fax"+msd)+"~"
   prm=prm+GetVl("faxcopy"+msd)+"~"
   prm=prm+GetVl("mail"+msd)+"~"
   prm=prm+GetVl("sndto"+msd)+"~"
   prm=prm+GetVl("zic"+msd)+"~"
   prm=prm+GetVl("faxkind"+msd)+"~"
   prm=prm+GetVl("amala"+msd)+"~"
   prm=prm+GetVl("amalaca"+msd)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W3MSDLST(PRM)' varName='PRM' varValue='prm' />
 } 

 MsgA("DONE")
 Back()
}

function Back()
{
 if ( BackHref("HRFB") ) return
}

function OnLoad()
{
  <m:if expr='$G(%ARG("PRINT"))'>
   ChangeFontSize(-2)
   self.print()
   //Sleep(2)
   var hrf=self.location.href
   hrf=HrefWithoutPrmS(hrf,"&PRINT")
   self.location.replace(hrf)
  </m:if> 
} 

</script>
</head>

<body onLoad="SetScrollY('HZGMSD');OnLoad()" >
<m:exec expr='D ^W3MSDLST' />
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>




