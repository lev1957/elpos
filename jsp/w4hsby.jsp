<html>
<!-- -------------------- w4hsby.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4HSBY")' />
</m:if>
<m:exec expr='D ^W3CSS,INIT^W4LHB' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4lkadr.jsp" %>

<m:if expr='$G(%ARG("LKH"))=""' >
 setCookie("CHANGECD"+GetJB(),'1',1)
</m:if> 

function OnKeyPress(e)
{
 var keydn=getCookie('KEYDNCD'+GetJB())
 //alert("w4hsby.OnKeyPress.keydn="+keydn)
 if ( keydn !==null && keydn !== undefined )
 {
  if ( keydn == '1' ) { setCookie('KEYDNCD'+GetJB(),'',0) ; return }
 }
 setCookie('KEYDNCD'+GetJB(),'',0)

 var cd=false
 if ( e.keyCode) { cd= e.keyCode }
 if ( e.which ) { cd = e.which }
 //alert("w4hsby.cd="+cd)
 if (!cd) return
 if ( EnterPressed(cd) )
 {
  NewInvoice(); Delay(); return;
 }
}

function NewInvoice()
{
   <m:if expr='$$^W4LKHCSR' >
    if ( NoClosedDay() ) return ;
   </m:if>

   var cdvl=GetVl("custcd")
   if ( !CheckData() ) { return; }
   if ( GetVl("custcd") =='<m:out expr='$$LKHDFLT^W4LKHCSR' />' )
   {
    <m:if expr='($G(%ARG("VD"))["HMK")=0' >
     MsgA("NOISSUEINVOICE2CASUAL")
     return
    </m:if>
   }
   var lkhr=LkhR(cdvl)
   <m:if expr='$G(%ARG("VD"))["HB"!($G(%ARG("VD"))="HI")!($G(%ARG("VD"))="")' >
   if ( lkhr !=="" && lkhr !== cdvl )
   {
     var lkhr1=ParseTxt(lkhr,";~;",2)
     lkhr=ParseTxt(lkhr,";~;",1,1)
     MsgA("CUSTHASMAIN",cdvl+";"+lkhr+";"+lkhr1)
     return
   }
   </m:if>

   <m:if expr='$$HZ^W4LHB' > // --- hazmanat lakuah
    var nom=GetVl("docnumber")
    var VD='<m:out expr='$G(%ARG("VD"))' />'
    if ( nom == "" || isNaN(nom) || +nom == 0 )
    {
     MsgA("DOCNUMBERISWRONG")
     GetId("docnumber").select()
     GetId("docnumber").focus()
     return
    }

    prm="w4hsby.NewInvoice;"+cdvl+";"+VD+";"+nom
    //alert("prm="+prm)
    a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DOCEXIST^W4LHB(PRM)' varName='PRM' varValue='prm' />
    //alert("a="+a)
    a=Trim(a) 
    if ( a=='1' )
    {
     MsgA("DOCEXIST",nom )
     GetId("docnumber").select()
     return
    }
   </m:if>

   <m:if expr='$$TM^W4LHB=0&(+$$TMZ^W4LHB=0)&($$HMK^W4LHB=0)' >
   var dat=GetVl("DAT")
   </m:if>
   <m:if expr='$$TM^W4LHB!$$TMZ^W4LHB!$$HMK^W4LHB!($G(%ARG("VD"))="HZMH")' >
   var dat=GetHTML("todate")
   </m:if>

   var prm="w4hsby.Submit;"
   if ( W4LKH() )
    {
     prm=prm+CustDetails(cdvl)
    }
    prm=prm+";"+dat
   
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHKDAT^W4LHB(PRM)' varName='PRM' varValue='prm' />

    PutHrf("REPBACK",self.location.href)
    prm="w4hsby.Submit1;"
    a=<m:serverExec expr='D PUT^%W1PRM("PRKUP",1),PUT^%W1PRM("REPNAME","INVOICE") W 1' varName='PRM' varValue='prm' />
    
    var mywin=HrefWithoutFirst(self)
    PutHrf("HRFHBY",mywin)
    PutHrf("HRFHB-S",mywin)

    <m:if expr='(($G(%ARG("DOC"))="HBW")=0)&($$TM^W4LHB=0)&($$TMZ^W4LHB=0)&($$HZ^W4LHB=0)&($$HZMH^W4LHB=0)' >
     var to="w4hsbyad.jsp?JB="+GetJB()+"&LKH="+cdvl+"&DAT="+dat+"&W4LKH="+W4LKH()+"&FIRST=1&VD=<m:out expr='$G(%ARG("VD"))' />"
    </m:if>

    <m:if expr='$G(%ARG("DOC"))="HBW"!$$TM^W4LHB!$$TMZ^W4LHB!$$HZ^W4LHB!$$HZMH^W4LHB' >
     //PutHrf("HRFHB",HrefWithoutFirst(self))
     var doc="HBW"
  
     <m:if expr='$$HZ^W4LHB' >
      doc="HZ"
     </m:if>
     <m:if expr='$$HZMH^W4LHB' >
      doc="HZMH"
     </m:if>

     var to="w4doc.jsp?JB="+GetJB()+"&LKH="+cdvl+"&DAT="+dat+"&DOC="+doc+"&FIRST=1&VD=<m:out expr='$G(%ARG("VD"))' />"
     <m:if expr='$G(%ARG("DOC"))="HZ"' >
      to=to+"&NUMBER="+GetVl("docnumber")
     </m:if>
    </m:if>

    self.location.replace(to)
} 

function Back()
{
   //alert("Back")
   if ( BackHref("HRFB") ) return ;
   //parent.location.replace("w4cust.jsp?JB="+GetJB())
} 

function DiscPrc(el)
{
 if ( !VldDiscAh(el) ) return
 
 SaveTmp(0)
}

function DiscNis(el)
{
 var tot=GetNumHTML("tot")
 var disca=GetNumHTML("disca")
 var dif=+tot-disca
 if ( !VldDisc(el,dif) ) return

 SaveTmp(0)
}

function ShowCorr(nomhb)
{
  var hrf=parent.location.href
  PutHrf("HREF-S",hrf)

  var to="w4detnotes.jsp?JB="+GetJB()+"&ORD=H"+nomhb
  CallIfr(to,"ifr",self,10,"90%","98%","5%","1%")

}

function OnLoad()
{
 KillChangeCd()
 IfrUrClear()

 var listdlv=GetId("listdlvdoc") 
 if ( listdlv !== null && listdlv !== undefined )
 {
  var min=2
  <m:if expr='$G(%ARG("CODE"))' > 
   min=3
  </m:if>

  if ( listdlv.rows.length< min )
  {
    GetId("dlvdochd").style.visibility="collapse"
    listdlv.style.visibility="collapse"
    GetId("dlvfoot").style.visibility="collapse"
  } 
 }

 <m:if expr='$G(%ARG("PRINT"))' >
  self.print()
  setTimeout(function(){BackHref("HRFHB")},PRINTDELAY)
  return
 </m:if>

 var prm='w4hsby.OnLoad'
 var a=<m:serverExec expr='W $$EXCEL^W4EX' varName='PRM' varValue='prm' />
 a=Trim(a) 
 var exel=GetId("excel")
 if ( exel !== null && exel !== undefined ) exel.innerHTML=a

 var scry=SetScrollY("SCRY")
 //alert ("scry="+scry)
 setCookie("SCRY"+GetJB(),'',0)

 if (!scry)
 {
 <m:if expr='$$GET^%W1PRM("W4LKH")&$G(%ARG("LKH"))'>
   FocSelID("custnm")
   return;
 </m:if>

  FocSelID("custcd")
 }
}

</script>
</head>

<body onLoad="OnLoad()" onMouseDown="ifrHide()" 
 <m:if expr='$$^W4LKHCSR' >
  onKeyPress='OnKeyPress(event)'
 </m:if>
>
 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>

     <m:exec expr='D KOT^W4LHB' />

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


















































































































































































