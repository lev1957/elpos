<html>
<!-- -------------------- w4spdoc.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SPDOC")' />
</m:if>

<m:exec expr='D ^W3CSS,^W4CSS D INIT^W4SPDOC' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4lkadr.jsp" %>

function NewPayment(sugt)
{
   if ( typeof sugt=='undefined' ) sugt = '1'

   var cdvl=GetVl("supplcd")
   var chk =CheckData("supplcd","supplnm")
   //alert("chk="+chk) 
   if ( !chk ) { return ; }

   if ( sugt == '1' )
   { 
    PutHrf("HRFPY",HrefWithoutFirst(self))
   }
   var prm="w4spdoc.NewPayment;"+CustDetails(cdvl,"supplnm")

   //alert("prm="+prm)

   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D IFNEWSPK^W4SPDOC(PRM) W 1' varName='PRM' varValue='prm' />

   var to="w4hbpy.jsp?JB="+GetJB()+"&SPK="+cdvl+"&FIRST=1"

   if ( sugt == '2' ) // --- TASHLUM MIROSH
   {
     PutHrf("HRFHBPY",HrefWithoutFirst())
     var to="w4sppy.jsp?JB="+GetJB()+"&SPK=<m:out expr='$G(%ARG("SPK"))' />&ADV=1"

    <m:if expr='+$D(@$$^W4GL("W4ACNT"))<10' >
     PutHrf("HRFB-S",to)
     var to="w4sp.jsp?JB="+GetJB()+"&SCR=W4ACNT&GLOB=W4ACNT&TMP=TMP&FIRST=1"
     self.location.replace(to)
     return
    </m:if>
   }

   self.location.replace(to)
} 


function NewInvoice(VD,how)
{
   
   var cdvl=GetVl("supplcd")
   if ( !CheckData("supplcd","supplnm") ) { return ; }

   var nom=GetVl("docnumber")
   var dat=GetVl("DAT:D")
 
   <m:if expr='$$HB^W4SPDOC!$$HBZ^W4SPDOC!$$TM^W4SPDOC' >
   if ( nom == "" || isNaN(nom) || +nom == 0 )
   {
    MsgA("DOCNUMBERISWRONG")
    GetId("docnumber").select()
    GetId("docnumber").focus()
    return
   }
   </m:if>

   prm="w4spdoc.NewInvoice;"+cdvl+";"+VD+";"+nom
   //alert("prm="+prm)
   a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DOCEXIST^W4SPDOC(PRM)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   a=Trim(a) 
   if ( a=='1' )
   {
    MsgA("DOCEXIST",nom )
    GetId("docnumber").select()
    return
   }

   var prm="w4spdoc.NewInvoice;"+CustDetails(cdvl,"supplnm")

   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D NEWINVOICE^W4SPDOC(PRM) W 1' varName='PRM' varValue='prm' />

   <m:if expr='$G(%ARG("ARM"))' >
    var to="w4sphby.jsp?JB="+GetJB()+"&VD="+VD+"&SPK="+cdvl+"&NOM="+nom+"&FIRST=1"
   </m:if>

   <m:if expr='+$G(%ARG("ARM"))=0' >
    var href=HrefWithoutFirst(self)
    PutHrf("HRFHBY",href)
    if ( !DatVld("DAT") || dat== "" ) 
    {
      MsgA("DATENOTVALID")
      return
    }
      
    var to
    //alert("VD="+VD+" DAT="+dat )
    if ( VD == "IHBTM" || VD == "IHBZTM" )
    {
     to="w4ihbtm.jsp?JB="+GetJB()+"&VD="+VD+"&SPK="+cdvl+"&NUMBER="+GetVl("docnumber")+"&DAT="+dat+"&FIRST=1"
    }

    else
    { 
     prm="w4spdoc.NewInvoice-1;"+cdvl+";"+VD+";"+nom
     a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$OFINVC^W4SPDOC(PRM)' varName='PRM' varValue='prm' />
     a=Trim(a)
     if ( a !=='0')
     {
      MsgA("INVOICEDOCNOTUPDATED",a)
      return
     }
     to="w4doc.jsp?JB="+GetJB()+"&VD="+VD+"&DOC="+VD+"&SPK="+cdvl+"&NUMBER="+GetVl("docnumber")+"&DAT="+dat+"&FIRST=1"
    }
   </m:if>

   PutHrf("HRFIHB",HrefWithoutFirst(self))

   //alert("to="+to)
   self.location.replace(to)
} 


function Back()
{
   if ( BackHref("HRFB") ) { return ; }

} 

function Pay2Suppl(spk,dat1,dat2)
{
  var to="w4hbpy.jsp?JB="+GetJB()+"&SPK="+spk+"&DAT1="+dat1+"&DAT2="+dat2
  CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function ItemCard()
{
 PutHrf("HRFML-S",HrefWithoutFirst(self))
 self.location.replace("w4mlprt.jsp?JB="+GetJB()+"&FIRST=1")
}

function OnKeyPress(ev)
{
 if ( ev.keyCode==13 || ev.which == 13 )
 { 
   var el=document.activeElement
   if (el)
   {
     //alert("el.id="+el.id)
     if ( el.id == 'supplcd' )
     {
       //alert('Find')
       setTimeout("Find('supplcd','supplcd!','W4SPK')",300)
       return
     }
   }

   var newkey=GetId("newdlvdoc")
   if ( newkey == undefined || newkey == null )
   {
    newkey=GetId("neworder")
   } 
   
   if ( newkey == undefined || newkey == null )
   {
    newkey=GetId("newinvoice")
   } 
   
   if ( newkey == undefined || newkey == null )
   {
    newkey=GetId("newpy")
   } 
   
   if ( newkey !== undefined && newkey !== null )
   {
    newkey.click()
   }
 }
}

function OnLoad()
{
 KillChangeCd()
 IfrUrClear()

 var elid=getCookie("SPKINVC"+GetJB())
 if ( elid !== null && elid !== undefined )
 {
   var el=GetId(elid)
   if ( el !== null && el !== undefined ) CurrentBorder(el)
 }

 <m:if expr='+$G(%ARG("PRINT"))=0'>
  var prm='w4spdoc.OnLoad'
  var a=<m:serverExec expr='W $$EXCEL^W4SPDOC' varName='PRM' varValue='prm' />
  a=Trim(a) 
  GetId("excel").innerHTML=a
 </m:if>

 <m:if expr='$G(%ARG("PRINT"))'>
  //GetId("ShowInvc").style.visibility="hidden"
  self.print()
  setTimeout(function(){Back()},PRINTDELAY)
  return
 </m:if>

 <m:if expr='$G(%ARG("ER"))'>
   //alert("Load")
   FocSelID("supplcd")
   return
 </m:if>

 <m:if expr='$$GET^%W1PRM("W4LKH")&$G(%ARG("CODE"))'>
   if ( GetVl("supplnm") == "" )
   {
    FocSelID("supplnm")
    return;
   }
 </m:if>

 <m:if expr='+$G(%ARG("ER"))=0'>
  if ( GetVl("supplcd") == "" )
  {
   FocSelID("supplcd")
  }
  SetScrollY("SCRY")
 </m:if>


}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown='ifrHide()' onKeyPress='OnKeyPress(event)' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:exec expr='D HEAD^W4SPDOC' /> 

   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4SPDOC' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































