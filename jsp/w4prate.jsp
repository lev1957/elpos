<html>
<!-- -------------------- w4prate.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("DLKPCUR")' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4PRATE")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<head>
<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4procl.jsp" %>

function OnClickTr(trid) 
{
 //alert("trid="+trid)
 var prm="w4dlkp.OnclickTr-c;"+trid
 var c=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DLKPCUR",PRM) W 1' varName='PRM' varValue='prm' />
 
 var lkh=ParseTxt(trid,"n",1,1)
 var sugd=ParseTxt(trid,"n",2,2)
 var nomd=ParseTxt(trid,"n",3,3)
 
 var hrf=HrefWithoutFirst(self)
 //alert("hrf="+hrf)
 prm="w4dlkp.OnclickTr;"+escape(hrf)

 SaveScrollY(self,"SCRY")

 if ( sugd == '2' ) // HESB AUTO
  {
   PutHrf("HRFHB-S",hrf)
   var to="w4lhbvw.jsp?JB="+GetJB()+"&NOM="+nomd+"&LKH="+lkh+"&SHOW=1"
   self.location.replace(to)
   return
  }
 else if ( sugd == '3' )
  {
   PutHrf("HRFCB-S",hrf)
   var to="w4lcbcr.jsp?JB="+GetJB()+"&NOM="+nomd+"&LKH="+lkh+"&FIRST=1&SHOW=1"
   self.location.replace(to)
   return
  }
 else if ( sugd == '4' )  // HESB YAD
  {
   PutHrf("HRFHB-S",hrf)
   var to="w4hsbyvw.jsp?JB="+GetJB()+"&NOM="+nomd+"&LKH="+lkh+"&SHOW=1"
   self.location.replace(to)
   return
  }
 else if ( sugd == '5' ) // HESB MEFURET
  {
   PutHrf("HRFHB-S",hrf)
   var to="w4docvw.jsp?JB="+GetJB()+"&NUMBER="+nomd+"&DOC=HBW&SHOW=1"
   self.location.replace(to)
   return
  }
 else if ( sugd == '6' ) // HESB ZIC YAD
  {
   PutHrf("HRFHB-S",hrf)
   var to="w4hsbyvw.jsp?JB="+GetJB()+"&NOM="+nomd+"&LKH="+lkh+"&VD=HBZ&SHOW=1"
   self.location.replace(to)
   return
  }
 else if ( sugd == '7' ) // HESB ZIC MEFURET
  {
   PutHrf("HRFHB-S",hrf)
   var to="w4docvw.jsp?JB="+GetJB()+"&NUMBER="+nomd+"Z&LKH="+lkh+"&DOC=HBW&SHOW=1"
   self.location.replace(to)
   return
  }
 else if ( sugd == '15' ) // HESB SAPAK
  {
   ShowSupplInvoice(lkh,nomd,self,"IHB","1")
   return
  }
 else if ( sugd == '16' ) // HESB SAPAK ZICUY
  {
   ShowSupplInvoice(lkh,nomd,self,"IHBZ","1")
   return
  }
 else if ( sugd == '17' ) // HESB SAPAK
  {
   ShowPayment(nomtd,"1")
   return
  }
}

function Print()
{
 GetId("divbut").style.visibility="hidden"
 self.print()

 setTimeout(function(){Back()},PRINTDELAY)
}

function Back()
{
 if ( BackHref("HRFDM") ) return ;
}

function OnLoad()
{
 SetScrollY("SCRY")
}

</script>
</head>
<body onLoad="OnLoad()" >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("PROFITANDRATEREPORT")' />

   </td>
  </tr>
  </table>
 </div>

 <m:exec expr='D ^W4PRATE' />

</body>
</m:session>
</html>


















































































































































































