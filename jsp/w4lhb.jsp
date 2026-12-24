<html>
<!-- -------------------- w4lhb.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LHB")' />
</m:if>

<m:exec expr='D ^W3CSS,^W4CSS D INIT^W4LHB' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4lkadr.jsp" %>


function NewInvoice()
{
   <m:if expr='$$^W4LKHCSR' >
    if ( NoClosedDay() ) return ;
   </m:if>

   var cdvl=GetVl("custcd")
   if ( !CheckData() ) { return;  }
   
   var lkhr=LkhR(cdvl)
   if ( lkhr !=="" && lkhr !== cdvl )
   {
     var lkhr1=ParseTxt(lkhr,";~;",2)
     lkhr=ParseTxt(lkhr,";~;",1,1)
     MsgA("CUSTHASMAIN",cdvl+";"+lkhr+";"+lkhr1)
     return
   }

   var dat=GetVl("DAT")
   if ( dat == "" )
   {
     dat='<m:out expr='$ZD($H,"DD.MM.YY")' />'
   }
  
   var prm="w4lhb.NewInvoice;"+CustDetails(cdvl)+";"+dat
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHKDAT^W4LHB(PRM)' varName='PRM' varValue='prm' />

   PutHrf("HRFHB",HrefWithoutFirst(self))

   var to="w4lhbchc.jsp?JB="+GetJB()+"&LKH="+cdvl+"&VD=<m:out expr='$G(%ARG("VD"))' />&FIRST=1"
   to=to+"&DAT="+dat

   self.location.replace(to)
}



function NewReceipt()
{
   <m:if expr='$$^W4LKHCSR' >
    if ( NoClosedDay() ) return ;
   </m:if>

   var cdvl=GetVl("custcd")
   var chk =CheckData()
   //alert("chk="+chk) 
   if ( !chk ) { return ; }
   
   var lkhr=LkhR(cdvl)
   if ( lkhr !=="" && lkhr !== cdvl )
   {
     var lkhr1=ParseTxt(lkhr,";~;",2)
     lkhr=ParseTxt(lkhr,";~;",1,1)
     MsgA("CUSTHASMAIN",cdvl+";"+lkhr+";"+lkhr1)
     return
   }

   PutHrf("HRFCB",HrefWithoutFirst(self))

   var prm="w4lhb.NewReceipt;"+CustDetails(cdvl)

   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D IFNEWLKH^W4LHB(PRM) W 1' varName='PRM' varValue='prm' />

   var to="w4lcbcr.jsp?JB="+GetJB()+"&LKH="+cdvl+"&FIRST=1"

   self.location.replace(to)
} 

function NewPrcOfr()
{
   var cdvl=GetVl("custcd")
   var chk =CheckData()
   //alert("chk="+chk) 
   if ( !chk ) { return ; }
   
   PutHrf("HRFBC",HrefWithoutFirst(self))

   var prm="w4lhb.NewPrcOfr;"+CustDetails(cdvl)
   //alert("prm="+prm)

   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D IFNEWLKH^W4LHB(PRM) W 1' varName='PRM' varValue='prm' />

   var to="w4hzmhc.jsp?JB="+GetJB()+"&LKH="+cdvl+"&FIRST=1"

   self.location.replace(to)
}

function NewSrvCard()
{
   PutHrf("HRFSRV",HrefWithoutFirst(self))
   
   var cdvl=GetVl("custcd")
   if ( !CheckData() ) { return ; }

   var prm="w4lhb.NewSrvCard;"+CustDetails(cdvl)

   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D IFNEWLKH^W4LHB(PRM) W 1' varName='PRM' varValue='prm' />

   var to="w4lsrvcr.jsp?JB="+GetJB()+"&LKH="+cdvl+"&FIRST=1"

   self.location.replace(to)
} 

function ShowCorr(nomhb)
{
  var hrf=parent.location.href
  PutHrf("HREF-S",hrf)

  var to="w4detnotes.jsp?JB="+GetJB()+"&ORD=H"+nomhb
  CallIfr(to,"ifr",self,10,"90%","98%","5%","1%")

}

function Back()
{
   if ( BackHref("HRFB") ) { return ; }

   self.location.replace("w4cust.jsp?JB="+GetJB())
} 

function OnLoad()
{
 setCookie("CSRcvPrint"+GetJB(),0,0)
 setCookie("CBCSR"+GetJB(),0,0)

 IfrUrClear()

 <m:if expr='$G(%ARG("PRINT"))' >
 self.print()
 setTimeout("Back()",10000)
 return
 </m:if>

 var prm='w4spdoc.OnLoad'
 var a=<m:serverExec expr='W $$EXCEL^W4EX' varName='PRM' varValue='prm' />
 a=Trim(a) 
 GetId("excel").innerHTML=a

 KillChangeCd()
 <m:if expr='$G(%ARG("ER"))'>
   //alert("Load")
   FocSelID("custcd")
   return
 </m:if>

 var min=2 
 <m:if expr='$G(%ARG("CODE"))' >
 min=3
 </m:if>

 var dlvdoc=GetId("listdlvdoc")

 if ( dlvdoc !== null && dlvdoc !== undefined ) 
 {
  if ( dlvdoc.rows.length< min )
  {
    GetId("dlvdochd").style.visibility="collapse"
    GetId("listdlvdoc").style.visibility="collapse"
    GetId("dlvfoot").style.visibility="collapse"
  } 
 }

 var scry=SetScrollY("SCRY")
 //alert("scry="+scry)
 if ( !scry )
 {
  var cont=GetId("content")
  if ( cont !== null && cont !== undefined )
  {
   //alert("vis="+cont.style.visibility)
   if ( cont.style.visibility !== "hidden" ) 
   {
    cont.focus()
    return
   }
  }

  <m:if expr='$$GET^%W1PRM("W4LKH")&$G(%ARG("LKH"))'>
   FocSelID("custnm")
   return;
  </m:if>

  FocSelID("custcd")
 }
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown="ifrHide()">

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:exec expr='D HEAD^W4LHB' /> 

   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4LHB' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































