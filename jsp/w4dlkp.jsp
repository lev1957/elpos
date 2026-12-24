<html>
<!-- -------------------- w4dlkp.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("DLKPCUR")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DLKP")' />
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
 var prm="w4dlkp.OnclickTr-c;"+trid
 var c=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DLKPCUR",PRM) W 1' varName='PRM' varValue='prm' />
 
 var lkh=ParseTxt(trid,"n",1,1)
 var sugd=ParseTxt(trid,"n",2,2)
 var nomd=ParseTxt(trid,"n",3,3)
 
 var hrf=HrefWithoutFirst(self)
 //alert("sugd="+sugd)
 prm="w4dlkp.OnclickTr;"+escape(hrf)

 SaveScrollY(self,"SCRY")

 if ( sugd == '1' ) // - HAZMANA
  {
   PutHrf("HRF-S",hrf)
   var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+nomd+"&FIRST=1"
   ShowDoc(to)
   return;
  }
 else if ( sugd == '2' || sugd== '11' ) // HESB AUTO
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
 else if ( sugd == '8' || sugd=='9' ) // HMK
  {
   SaveBack(hrf)
   var to="w4hmkvw.jsp?JB="+GetJB()+"&NOM="+nomd+"&LKH="+lkh+"&SHOW=1"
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

function CSRPrint()
{
 MsgI("PRINTOK")
 var prm="w4dlkp.CSRPrint"
 var a=<m:serverExec expr='D PCCSR^W4DLKP W 1' varName='PRM' varValue='prm' />
 setTimeout(function(){Back()},PRINTDELAY)
}

function Back()
{
 <m:if expr='$G(%ARG("WIN"))="IFR"'>
  parent.ifrHide("MUST","ifr")
  return
 </m:if>

 if ( BackHref("HRFDM") ) return ;

 //self.location.replace("w4dlkpask.jsp?JB="+GetJB())
}

function OnLoad()
{
 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  CompReport("W4DLKP")
 </m:if>

 /*
 <m:if expr='$G(%ARG("SHOW"))=1'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
 </m:if>
 */

 SetScrollY("SCRY")
}

</script>
</head>
<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifr')" >

 <m:if expr='$G(%ARG("SHOW"))=.5' >

  <m:exec expr='D PUT^%W1PRM("W4DLKP",0) J FRM^W4DLKP(JB,$G(%ARG("MEDAT")),$G(%ARG("ADDAT")),$G(%ARG("MELKH")),$G(%ARG("ADLKH")),$G(%ARG("MEKVZ")),$G(%ARG("ADKVZ")),$G(%ARG("ASONLY")),$G(%ARG("DEBT")))' />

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
     <m:out expr='$$^%W1DICT("CUSTOMSREPORT")' />

   </td>
  </tr>
  </table>
 </div>

 <m:exec expr='D ^W4DLKP' />

 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>

