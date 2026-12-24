<html>
<!-- -------------------- w5hzprt.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W5HZPRT" D ^%W1ARG S W3CSS("NOBODY")="" D ^W3CSS' /> 
<m:exec expr='S EEFROM="W5HZPRT" I $G(%ARG("CDKV"))="" S %ARG("CDKV")=$$GETCDKV^W5HZPRT' /> 

<style>
 body { 
   <m:out expr='$$BG51^W4BGBODY' />
      } 
</style>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w5proc.jsp" %>

function English(eng)
{
 if ( typeof eng == "undefined" ) eng=""
 var hrf=self.location.href 
 hrf=HrefWithoutPrmS(hrf,"&ENG")
 hrf=hrf+"&ENG="+eng
 var prm='w5hzprt.English;'+eng
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LNG",$S(PRM:"E",1:"H")) W 1' varName='PRM' varValue='prm' /> 
 //alert("a="+a)
 self.location.replace(hrf)
 parent.tfr.location.reload()
}

function NoTsf()
{
  <m:if expr='$G(@$$^W4PRM@("W6NOADD"))'>
   return true
  </m:if>

  return false
}

function ItemClick(cd)
{
 var qncd="qn"+cd
 var qn=GetVl(qncd)
 if ( +qn > 0 ) return

 PlusQn(cd)
}

var qnold=null
var cmntold=null
var orditold=null
var cncold=null
var descrold=null

function EditItem(cd,qn1)
{
 //alert("Edititem.cd="+cd)
 ;
 if ( qnold !== null && qnold !== GetId("qn"+cd)) qnold.value=0
 if ( cmntold !== null && cmntold !== GetId("cmnt"+cd) ) { cmntold.value=""; cmntold.style.display="none" }
 if ( orditold !== null && orditold !==GetId("ordit"+cd)) { orditold.style.display="none" }
 if ( cncold !== null && cncold !==GetId("cnc"+cd)) { cncold.style.display="none" }

 var el=GetId("cnc"+cd)
 if ( el !== null && el !== undefined )
 { el.style.display="" }
 
 SaveVrm(cd)

 if ( Tsf(cd) )
 {
  var txt="0~"+cd+"~~~"+qn1
  var to="w3hztsf.jsp?JB="+GetJB()+"&TXT="+txt+"&FIRST=1"
  parent.location.replace(to)
  return
 }

 var cmnt=GetId("cmnt"+cd)
 var cmntr=GetId("cmntr"+cd)
 //alert("cd="+cd+"  cmnt="+cmnt+"  cmntr="+cmntr)
 if ( cmntr !== null && cmntr !== undefined ) cmntr.style.display=""

 if ( cmnt !== null && cmnt !== undefined )
 {
  cmnt.style.display=""
  cmntold=cmnt
 }

 var ordit= GetId("ordit"+cd)
 //alert("ordit="+ordit)
 if ( ordit !== null && ordit !== undefined )
 {
  ordit.style.display=""
  orditold=ordit
 }

 qnold=GetId("qn"+cd)

 cncold=GetId("cnc"+cd)

 var hrf=self.location.href
 hrf=ParseTxt(hrf,"#",1,1)
 hrf=hrf+"#L"+cd
 self.location.href=hrf
}

function PlusQn(cd,pr)
{
 if ( typeof pr == 'undefined' ) pr="0"

 var qncd="qn"+cd
 var qn=GetVl(qncd)
 var qn1=+qn+1
 GetId(qncd).value=qn1

 if ( qn1 ==1 )
 { 
  EditItem(cd,qn1)
  if ( pr !== "0" )
  { 
   var el=GetId("divbut"+pr)
   if ( el !== null && el !== undefined ) el.style.display="none" 
  }
 }
}

function MinusQn(cd)
{
 var qncd="qn"+cd
 var qn=GetVl(qncd)    
 if ( +qn > 1 ) // -- was 0
 {
  GetId(qncd).value=+qn-1
 }

 SaveVrm(cd)
 //alert("qn="+(qn-1))

 //if ( +qn-1 == 0 ) Cancel(cd)
}

function Cancel(cd)
{

  var el=GetId("qn"+cd)
  if ( el !== null && el !== undefined )
  { el.value="0" }

  el=GetId("cmntr"+cd)
  if ( el !== null && el !== undefined )
  { el.style.display="none" }

  el=GetId("ordit"+cd)
  if ( el !== null && el !== undefined )
  { el.style.display="none" }

  el=GetId("cnc"+cd)
  if ( el !== null && el !== undefined )
  { el.style.display="none" }

  el=GetId("divbut1")
  if ( el !== null && el !== undefined )
  { el.style.display="" }

  el=GetId("divbut2")
  if ( el !== null && el !== undefined )
  { el.style.display="" }
}

function HideBtn()
{
  var i
  var arr=document.getElementsByName("tdbtn")
  for ( i=0 ; i< arr.length ; i++ )
  {
     arr[i].innerHTML="&nbsp;"
  }
}

function OrderIt(cd)
{
 var qn=GetVl("qn"+cd)

 if ( W6() ) qn=1

 if ( +qn < 1 )
 {
  //MsgIfr(self,"ifrmsg","FILLQN")
  return
 }

 var prc=GetNumHTML("prc"+cd)
 var cmnt=GetVl("cmnt"+cd)

 var txt=cd+";"+prc+";"+qn+";"+ClWeb(cmnt)
 var stpar=<m:serverExec expr='S TXT=$$CNWEB^%L1FRM(TXT) W $$STADD^W5HZPRT(TXT,"NOSET")' varName='TXT' varValue='txt' />
 //alert("stpar="+stpar)
 SaveItem(cd)

 <m:if expr='$$^W6'>
   HideBtn()
   stpar=ParseTxt(stpar,"~",1,2)+"~"+escape(ParseTxt(stpar,"~",3,3))+"~"+ParseTxt(stpar,"~",4,50)
   SaveScrollY(self,"PRT5")
   if ( Tsf(cd) )
   {
    var to="w6edit.jsp?JB="+GetJB()+"&STPAR="+stpar
    //alert("to="+to)
    parent.location.replace(to)
    return
   }

   stpar=ParseTxt(stpar,"~",2,20)
   var to="w6hzprt.jsp?JB="+GetJB()+"&W6=1&ITEMSHOW="+stpar+"&SHID="
   //alert("to="+to)
   var hg=94
   if ( screen.availHeight > screen. availWidth ) hg=60
   CallIfr(to,"ifr",self,10,"50%",hg+"%","25%","5%",1)
   return
 </m:if>

 ShowSmallOrd() 
}

function ShowPicture(cd)
{
 SaveVrm(cd)
 PutHrf("HRFBP",HrefWithoutFirst(parent))
 var to="w5showpic.jsp?JB="+GetJB()+"&CD="+cd
 parent.location.replace(to)
} 

function Description(cd)
{
 var el=GetId("descr"+cd)
 if ( el !== null && el !== undefined )
 {
  var disp=el.style.display
  if ( disp == "none" ) el.style.display=""  
  else { el.style.display="none" }
 } 
} 

function ShowOrd()
{
  SaveScrollY(self,"PRT5")
  ToKioskOrder()
}

function Back()
{
 BackHref("HRFBG")
}

function CancelOrd()
{
  var prm="DelOrd"
  var a=<m:serverExec expr='S A=$$TV^W4HZDEL D ^W4CLEAR W 1' varName='PRM' varValue='prm' />

  var to="w4hzgmlz.jsp?JB="+GetJB()+"&FIRST=1"
  parent.location.replace(to)
}

function OnLoad()
{
  var scrY=getCookie("PRT5"+GetJB())
  SetScrollY("PRT5")
  setCookie("PRT5"+GetJB(),scrY,1)
}
</script>

</head>

<body onLoad="OnLoad()" >
 <!--  10/10/23
 <m:if expr='$G(%ARG("CDKV"))' >
  <div align="center" dir="<m:out expr='$$^%W1DIR' />" >
    <span class="smallgrhd" 
      <m:if expr='$$^W6'>
       style="font-size:<m:out expr='$$^W3FSZ(18)' />;color:brown"
      </m:if>
     >
    <m:if expr='$$GETP^%W1PRM("LNG")="E"'>
      <m:out expr='$$H2U^%L1FRM($$PARSUGL1^W4P(+$G(%ARG("CDKV"))))' />
    </m:if>
    <m:if expr='$$GETP^%W1PRM("LNG")="H"'>
     <m:out expr='$$H2U^%L1FRM($$SUG1^W4P(+$G(%ARG("CDKV"))))' />
    </m:if>
    <br>
    <m:if expr='+$$^W6=0'>
     <span style="color:red;font-size:<m:out expr='$$^W3FSZ(12)'/>"><m:out expr='$$^%W1DICT("TOORDITEM")' /></span>
    </m:if>
 </div>
 </m:if>
 -->

 <m:exec expr='D ^W5HZPRT($G(%ARG("CDKV")))' />


 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































