<html>
<!-- -------------------- w4dspp.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("DSPPCUR")' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DSPP")' />
</m:if>

<m:exec expr='D ^W3CSS' />

<head>
<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

function SaveBack(hrf)
{
 PutHrf("HRFHB-S",hrf)
} 

function ShowDoc(to)
{
 //self.location.replace(to)
 ShowIfr("ifr",to) 
}

function OnClickTr(trid) 
{
 //alert("trid="+trid)
 var prm="w4dspp.OnclickTr-c;"+trid
 var c=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DSPPCUR",PRM) W 1' varName='PRM' varValue='prm' />
 
 var spk=ParseTxt(trid,"n",1,1)
 var sugd=ParseTxt(trid,"n",2,2)
 var nomd=ParseTxt(trid,"n",3,3)
 
 var hrf=HrefWithoutFirst(self)
 //alert("sugd="+sugd)
 prm="w4dlkp.OnclickTr;"+escape(hrf)

 SaveScrollY(self,"SCRY")

 if ( sugd == '2' ) // HESB AUTO
  {
   SaveBack(hrf)
   if ( sugd == '11' ) nomd="-"+nomd
   var to="w4lhbvw.jsp?JB="+GetJB()+"&NOM="+nomd+"&LKH="+lkh+"&SHOW=1"
   ShowDoc(to)
   return
  }
 else if ( sugd == '4' )  // HESB YAD
  {
   SaveBack(hrf)
   var to="w4hsbyvw.jsp?JB="+GetJB()+"&NOM="+nomd+"&LKH="+lkh+"&SHOW=1"
   //alert("to="+to)
   ShowDoc(to)
   return
  }
 else if ( sugd == '5' ) // HESB MEFURET
  {
   SaveBack(hrf)
   var to="w4docvw.jsp?JB="+GetJB()+"&NUMBER="+nomd+"&DOC=HBW&SHOW=1"
   ShowDoc(to)
   return
  }
 else if ( sugd == '6' ) // HESB ZIC YAD
  {
   SaveBack(hrf)
   var to="w4hsbyvw.jsp?JB="+GetJB()+"&NOM="+nomd+"&LKH="+lkh+"&VD=HBZ&SHOW=1"
   ShowDoc(to)
   return
  }
 else if ( sugd == '7' ) // HESB ZIC MEFURET
  {
   SaveBack(hrf)
   var to="w4docvw.jsp?JB="+GetJB()+"&NUMBER="+nomd+"Z&LKH="+lkh+"&DOC=HBW&SHOW=1"
   ShowDoc(to)
   return
  }
 else if ( sugd == '10' ) // TM
  {
   SaveBack(hrf)
   var to="w4docvw.jsp?JB="+GetJB()+"&NUMBER="+nomd+"T&LKH="+lkh+"&DOC=HBW&SHOW=1"
   ShowDoc(to)
   return
  }
 else if ( sugd == '3' )
  {
   PutHrf("HRFCB-S",hrf)
   var to="w4lcbcr.jsp?JB="+GetJB()+"&NOM="+nomd+"&LKH="+lkh+"&FIRST=1&SHOW=1"
   ShowDoc(to)
   return
  }
}

function Print()
{
 GetId("divbut").style.visibility="hidden"
 ChangeFontSize(-1)
 self.print()

 setTimeout(function(){Back()},PRINTDELAY)
}

function Back()
{
 <m:if expr='$G(%ARG("WIN"))="IFR"'>
  parent.ifrHide("MUST","ifr")
  return
 </m:if>

 if ( BackHref("HRFDM") ) return ;

}

function OnLoad()
{
 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  CompReport("W4DSPP")
 </m:if>

 SetScrollY("SCRY")
}

</script>
</head>
<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifr')" >

 <m:if expr='$G(%ARG("SHOW"))=.5' >

  <m:exec expr='D PUT^%W1PRM("W4DSPP",0) J FRM^W4DSPP(JB,$G(%ARG("MEDAT")),$G(%ARG("ADDAT")),$G(%ARG("MELKH")),$G(%ARG("ADLKH")))' />

  <div align="center">
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
  </div>
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1' >
 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("SUPPLIERSREPORT")' />

   </td>
  </tr>
  </table>
 </div>

 <m:exec expr='D ^W4DSPP' />

 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>




