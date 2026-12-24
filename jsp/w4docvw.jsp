<html>
<!-- -------------------- w4docvw.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4itcard.jsp" %>
<%@ include file="w4search.jsp" %>
<%@ include file="w4mail.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function SearchText()
{
 BOSearch("","")
}

function PrintAndBack(prv)
{
 Print(prv)
 setTimeout(function(){Back()},PRINTDELAY)
}

function HidePrice()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&HDPRC")

 if ( !GetId("hideprice").checked )
 {
   self.location.replace(hrf)
   return
 }

  self.location.replace(hrf+"&HDPRC=1")
}

function Print(prv)
{
 <m:if expr='$G(%ARG("NUMBER"))["IHZ"' >
  var ishur=confirm(Txt4Msg("AFTERPRINTNOCHANGE"))
  if ( !ishur) return
 </m:if>

 if ( typeof prv == 'undefined' ) prv = 0 

 var prm="w4docvw.Print;<m:out expr='$G(%ARG("NUMBER"))' />"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PRINT^W4DOCVW(PRM)' varName='PRM' varValue='prm' />
 var divbut=GetId("divbut")

 if ( divbut !== null && divbut !== undefined )
 {
  divbut.style.visibility="hidden"
  if ( +prv > 0 )
  {
   GetId("divcmnt").style.visibility="hidden"
  }
 }

 var divsign=GetId("divsign")
 if ( divsign !== null && divsign !== undefined )
 {
  divsign.style.visibility="visible"
 }

 var imgsrc=GetId("imgsrc")
 if ( imgsrc !== null && imgsrc !== undefined )
 {
  imgsrc.style.display="none"
 }

 var trth=GetId("trth")
 if ( trth !== null && trth !== undefined ) 
 {
  trth.style.color="grey"
 }
 <m:if expr='$$NOPCHBCD^W4PRM'>
  CompressCd("TblInvcBd")
 </m:if>

 ChangeFontSize(-1)

 self.print()
}

function CSRPrint(nmb,vd,spk)
{
 if ( typeof spk == 'undefined' ) spk=""
 var prm="w4docvw.CSRPrint;"+nmb+";"+vd+";"+spk
 //alert("CSRPrint: prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CSRPRINT^W4DOCVW(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !== "OK" )
 {
  MsgIfr(self,"ifrmsg",a,"","","","","",300)
 }
 else
 {
  MsgIfr(self,"ifrmsg","DOCPRINTED","","","","","",300)
 }
 setTimeout(function(){Back()},PRINTDELAY)
}

function Update(vd,spk,nom)
{
 if ( !isNaN(nom) )
 {
  nom=nom+vd
 }

 PutHrf("HRFHBY-S",HrefWithoutFirst())
 var to="w4doc.jsp?JB="+GetJB()+"&SPK="+spk+"&NUMBER="+nom+"&FIRST=1"
 self.location.replace(to)
}

function Delete(vd,spk,nom,cnc)
{
 if ( typeof cnc == 'undefined' ) cnc='0'
 
 var yes=confirm(Txt4Msg("AREYOUSUREWANTDELDOC"))
 if ( !yes ) return

 PutHrf("HRFHBY-S",HrefWithoutFirst())
 var jb=GetJB()
 setCookie("DEL"+jb,vd+";"+spk+";"+nom+";;"+cnc,1)
 CallIfr("w4chkpsw.jsp?JB="+jb+"&LVL=2","ifr")
}

function ShowCustOrd(org,ord)
{
 if ( !isNaN(ord) ) ord=ord+"HZ"
 var to="w4docvw.jsp?JB="+GetJB()+"&LKH="+org+"&NUMBER="+ord+"&VD=HBW&VIEWONLY=1&FIRST=1"
 CallIfr(to,"ifr",self,10,"90%","90%")
}

function DlvDocList(org,nom)
{
 var to="w4ihbtm.jsp?JB="+GetJB()+"&SPK="+org+"&VD=IHBTM&NUMBER="+nom+"&FIRST=1&VIEWTM=1"
 CallIfr(to,"ifr",self,10,"90%","90%")
}

function PswOk()
{
 var prmdel=getCookie("DEL"+GetJB())
 if (prmdel == null || prmdel == undefined ) return
 //alert("prmdel="+prmdel)
 setCookie("DEL"+GetJB(),"",0)
 var prm="w4docvw.PswOk;"+prmdel
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELDOC^W4DOCVW(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( !isNaN(a) )
 { 
  MsgA("DELETEDDOCUMENT",a)
  Back()
  return
 } 

 if ( a == "OK" )
 {
   MsgA("DELETED")
   MainReload()
   return
 }
 else { MsgA(a) }

 Back()
}


function Back()
{
   //alert("w4docvw.Back")
   <m:if expr='$G(%ARG("WIN"))="IFR"' >
    parent.ifrHide("MUST")
    return
   </m:if>

   <m:if expr='$G(%ARG("WIN"))="IFRORD"' >
    parent.ifrHide("MUST","ifrord")
    return
   </m:if>
   
   <m:if expr='$$^W4NOBACK' >
    return
   </m:if>

   <m:if expr='$E($TR($G(%ARG("NUMBER")),"1234567890",""))="I"' >
   if ( BackHref("HRFIHB",self) ) return
   </m:if>

   MainReload(parent)
}  

function MainReload(win)
{
  if ( typeof win == 'undefined' ) win=self 

  if ( BackHref("HRFHB",win) ) return
  if ( BackHref("HRFHBY",win) ) return
  if ( BackHref("HRFIHB",win) ) return

  var to="w4hsby"
  var prm="" 
  var prm=""

  <m:if expr='$L($G(%ARG("BACK")))' >
   to="<m:out expr='%ARG("BACK")' />"
   prm="&"+ParseTxt(to,";",2,2)
   to=ParseTxt(to,";",1,1)
  </m:if>

  var to=to+".jsp?JB="+GetJB()+"&LKH=<m:out expr='$G(%ARG("LKH"))' />"+prm
  win.location.replace(to)
} 

function OnLoad()
{
 <m:if expr='$G(%ARG("HDPRC"))' >
 var i
 var tbl=GetId("TblInvcBd")
 var colst='<m:out expr='$$COLST^W4DOCVW($$NOM^W4DOCVW("HZMH",+$G(%ARG("NUMBER"))))' />'
 //alert("colst="+colst)
 colst=+colst
 for ( i=1 ; i < colst+1 ; i++ ) 
 { 
   //alert("i="+i)
   GetId("prc"+i).innerHTML="&nbsp;"
   GetId("bft"+i).innerHTML="&nbsp;"
 } 
 </m:if>

 <m:if expr='+$G(%ARG("PRINT"))=0' >
  var nmdoc='<m:out expr='$$MAILNMDOC^W4DOCVW($G(%ARG("NUMBER")))' />'

  CreateLink2Mail('mail',nmdoc,'<m:out expr='$G(%ARG("NUMBER"))' />')
 </m:if>

 <m:if expr='$G(%ARG("PRINT"))' >
  <m:if expr='$$GET^%W1PRM("MKRYD")' >
   Print()
   <m:if expr='+$G(@$$^W4PRM@("NOHBCOPY"))=0' >
   setTimeout(function(){self.location.reload()},PRINTDELAY)
   return
   </m:if>
   setTimeout(function(){Back()},PRINTDELAY)
   return
  </m:if>
  PrintAndBack()
 </m:if>
 //alert("<m:out expr='$$GET^%W1PRM("HRFHB")' />")
}

</script>
</head>

<body onLoad='OnLoad()'
>

 <div align="center"
 <m:if expr='$G(%ARG("WIN"))="IFR"' >
  style="background-color:white"
 </m:if>
 >
  <m:if expr='$$LOGO^W4KOTHSB=0&(+$$NOHD^W4PRM=0)' >
   <%@ include file="w4myhd.jsp" %>
  </m:if>

  <m:exec expr='D ^W4DOCVW' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































