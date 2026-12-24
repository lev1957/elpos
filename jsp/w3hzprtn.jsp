<html>
<!--  --------------------- w3hzprtn.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W3HZPRTN" D ^%W1ARG,^W3CSS,^W4CSS' /> 

<%@ include file="w3dhtml.jsp" %>
<script>

var tbcur="";
var tbwas="~"; 

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4virtkb.jsp" %>
<%@ include file="w3clrshid.jsp" %>

<m:exec expr='D PARSE^%W1JS,NEWORD^%W1JS' /> 

function ClickCmnt(el)
{
 <m:if expr='+$G(@$$^W4PRM@("NOVIRTKB"))'>
 return
 </m:if>

 if ( !el ) return
 var prm="w4virtkb.VirtKB"
 var a=<m:serverExec expr='W +$$GETP^%W1PRM("VIRTKB")' varName='PRM' varValue='prm' />
 if ( a !== "1" ) return
 //alert("ClickCmnt.a="+a)

 var prm="w3hzprtn.ClickCmnt;frrow^"+Kf(100)+",*,"+Kf(133)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("FRAMESET",PRM) W 1' varName='PRM' varValue='prm' />

 var win=parent
 var frrow=GetId('frrow',win)
 if ( !frrow )
 {
  win=parent.parent
  frrow=GetId('frrow',win)
 }

 if ( frrow)
 {
   frrow.rows=Kf(270)+',*,90';
   ShowVirtKB(el,'MTB','H','120','-',win.frames['hd'],Kf(250),4)
 }
}

function openPic1(cd)
{ 
 var path=<m:serverExec expr='S SEFROM="W3HZPRTN" S A=$$GETPIC^W3ENTER(CD) S:A="" A="NOK" W A' varName="CD" varValue="cd" />;
 if (path=="NOK") { path=""; }
 path=ParseTxt(path,"~",2,2)
 if (path==="") return;
 var path="<img src='"+path+"' />"
 //alert(path)
 ddrivetip(path,'white',350);
}

function closePic1()
{ 
 hideddrivetip()
}

function Fast()
{ 
 return '<m:out expr='$$FAST^W3PRM' />'
}

function AskSale(mtn)
{
 //alert("w3hzprtn.AskSale.mtn="+mtn)
 noIfrHide=0;
 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)
 
 if ( mtn.indexOf("COUP")>-1 ) hg=220

 var fr=document.getElementById("ifr")

 var to="w3sale.jsp?JB="+GetJB()+"&MTN="+mtn

 fr.src=to
 fr.style.left=(0.1*wd)+"px"
 fr.style.width=0.8*wd+"px"
 fr.style.height=0.8*hg+"px"
 fr.style.top=0.1*hg+"px"

 if ( mtn.indexOf("COUP") > -1 ) fr.style.top="100px"

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function EndOrdItems()
{
 //alert("w3hzprtn.AskSale.mtn="+mtn)
 noIfrHide=0;
 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)
 
 var fr=document.getElementById("ifr")

 var to="w4ordend.jsp?JB="+GetJB()

 fr.src=to
 fr.style.left=(0.1*wd)+"px"
 fr.style.width=0.8*wd+"px"
 fr.style.height=0.8*hg+"px"
 fr.style.top=0.1*hg+"px"

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function OrdShow(txt)
 {
  if (POrd() == null || POrd() == undefined) return
  var prm="w3hzprtn.OrdShow-1"
  var nocode=<m:serverExec expr='W +$$NOCODE^W3MENUHD' varName='PRM' varValue='prm' />
  nocode=Trim(nocode)
  if ( nocode == '1')
  { 
   MsgA("MUSTREGISTRY")
   return
  }

  <m:if expr='$$NOFUTDAT^W3PRM' >
   var prm="w3hzprtn.OrdShow-2"
   var checktime=<m:serverExec expr='W +$$CHKTIME^W3HZPRTN' varName='PRM' varValue='prm' />
   checktime=Trim(checktime)
   //alert("checktime="+checktime)
   if ( checktime == '0')
   { 
    MsgA("RESTCLOSED")
    return
   }
  </m:if>

  //alert("txt="+txt)
  var a=<m:serverExec expr='S TXT=$$CNWEB^%L1FRM(TXT) D STADD^W3HZORD(TXT) W 1' varName='TXT' varValue='txt' />
  txt=unescape(txt)
  //alert("OrdShow: a="+a+" txt="+txt)

  var cd=Parse(txt,"~",2,2)

  if ( VarPrice(cd) )
   {
     AskPrice()
     return
   }

  if ( DelimGr(cd) )
  {
   //alert("DelimGr") 
   AskTime('NEW')
   return
  }

  setCookie("ORDDOWN"+GetJB(),"1",1)
  POrd().location.replace('w3hzord.jsp?JB='+GetJB()+'&W6=<m:out expr='$$^W6ARG' />')

  <m:if expr='$$MM^W4PRM'>
   BotReload()
  </m:if>

  if (cd.indexOf(cd,"\%")>-1) {cd=Parse(cd,"%",1,1);}
  //alert("cd="+cd)

  var tr=document.getElementById("tr"+cd)
  //alert("tr="+tr) 
  if (tr !== null && tr !== undefined)
   { tr.style.backgroundColor="<m:out expr='$P($$BGCHOOS^W3CSS,":",2)' />" }

}

function ToItemShow(code,str,n,i)
{
 //alert("ToItemShow.code="+code+" DelimGr="+DelimGr(code)+" str="+str+" n="+n+" i="+i)
 if ( DelimGr(code) )
 {
   //alert("DelimGr") 
   AskTime('NEW')
   return
 }

 ToItemShow1(code,str,n,i)
} 

function ToItemShow1(code,str,n,i)
{
 //alert("ToItemShow")
 setCookie('SYIS'+GetJB(),GetScrollY(self),1)

 //alert('DLV=<m:out expr='$$DLV^W4DLVCSR' />')

 <m:if expr='$$DLV^W4DLVCSR'>
  var to="w4menubt.jsp?JB="+GetJB()+"&ITEMSHOW=1&W6=<m:out expr='$$^W6ARG' />"
  //alert("to="+to) 
  parent.parent.bot.location.replace(to)
 </m:if>

 <m:if expr='+$$^W6=0'>
  var to='w3mnp.jsp?JB='+GetJB()+'&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />'
  to=to+'&CODE='+code+'&ITEMSHOW='+str+'&CDKV='+n+'&SH='+i
</m:if>

 <m:if expr='+$$^W6'>
  var to='w5hzprt.jsp?JB='+GetJB()
  to=to+'&CDKV='+n+'&SH='+i
 </m:if>

 parent.location.replace(to)
}

function ClrSrc()
{
 var phd=parent.parent.hd
 if ( phd !== null && phd !== undefined )
 {
  var src=GetId("srcid",phd)
  if ( src !== null && src !== undefined ) src.value=""
 }
}

var b=-1

function Back2Menu(jb,txt,sh,nmb,cdkv)
{
 w1procHideIframe(window.top,"w4abcn")
 RestFrameSet()

 ClearSHID()

 var phd=parent.parent.hd
 //alert("w3hzprtn.Back2Menu.phd="+phd)
 if ( phd !== null && phd !== undefined )
 {
  var src=GetId("srcid",phd)
  if ( src !== null && src !== undefined ) src.value=""
 }

 ShowGr(jb,txt,sh,nmb,cdkv)

 <m:if expr='$$DLV^W4DLVCSR'>
  var to="w4menubt.jsp?JB="+GetJB()+"&W6=<m:out expr='$$^W6ARG' />"
  parent.parent.bot.location.replace(to)
 </m:if>
}

function ShowGr(jb,txt,sh,nmb,cdkv)
{
 ShowGr1(jb,txt,sh,nmb,cdkv)
}

function ShowGr1(jb,txt,sh,nmb,cdkv)
{
  if ( isNaN(jb) ) jb=GetJB()
  if ( jb == "" ) jb = GetJB()
  if ( +jb == 0 ) jb =GetJB()

  var scrY=getCookie("SYIS"+jb);
  setCookie("SYIS"+jb,'',0);
  if (scrY==null) scrY=0;
  if (scrY==undefined) scrY=0;
  if (scrY=="") scrY=0;
  //alert("SYIS="+scrY);
  ////var to="w3menu.jsp?JB="+jb+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&CODE=<m:out expr='$$GET^%W1PRM("CODE")' />&PR800=<m:out expr='+$$GET^%W1PRM("PR800")' />&CDKV="+cdkv+"&SH="+sh+"&SCRY="+scrY+"&ITEMSHOW="

  var to="w3mnp.jsp?JB="+jb+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&CODE=<m:out expr='$$GET^%W1PRM("CODE")' />&PR800=<m:out expr='+$$GET^%W1PRM("PR800")' />&CDKV="+cdkv+"&SH="+sh+"&SCRY="+scrY+"&ITEMSHOW="
  //alert(to)
  parent.location.replace(to)

  to="w3hzord.jsp?JB=<m:out expr='$G(JB)' />&BACK=<m:out expr='$G(BACK)' />&NMB=00000&MENU=1&W6=<m:out expr='$$^W6ARG' />"
  POrd().location.replace(to)

  /*
  <m:if expr='$$DLV^W4DLVCSR&$$NODLVORD^W4PRM'>
  to="w4menubt.jsp?JB="+GetJB()+"&W6=<m:out expr='$$^W6ARG' />"
  parent.parent.bot.location.replace(to)
  </m:if>
  */
}

function ShowDlvDetails()
{
 <m:if expr='+$G(%ARG("ITEMSHOW"))=0' >
  var wd0=InnerWidth(self)
  var hg0=InnerHeight(self)
  var src="w3dlvdet.jsp?JB="+GetJB()
  var wd=wd0*.9+"px"
  var hg=hg0*.8+"px"
  var top=0.1*hg0+"px"
  var left=0.04*wd0+"px"

  msgwin=dhtmlwindow.open('msg', 'iframe', src ,'Table','width='+wd+',height='+hg+',left='+left+',top='+top+',resize=0,scrolling=1','recal');
 </m:if>
} 

function Submit0()
{
 var cmnt="" ; var qn=1

 var Name=ClrVl("itemid")
 if (Name=="" )
 {
  MsgA("FILLITEMNAME")
  return
 }

 RestFrameSet()
 ClrSrc()
 ClearSHID()

 var txt="0~0~"+Name+"~"+ClrVlN("priceid")+"~"+ClrVlN("qnid")+"~~"+ClrVl("cmntid")

 setCookie("ORDDOWN"+GetJB(),"1",1)
 prm="w3hzprtn.Submit0;<m:out expr='$G(%ARG("SHID"))' />;"+txt
 //alert("prm="+prm)
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$STADD0^W3HZTSF(PRM)' varName='PRM' varValue='prm' />;

 if (POrd() !== null && POrd() !== undefined)
 {
  POrd().location.replace('w3hzord.jsp?JB='+GetJB()+"&W6=<m:out expr='$$^W6ARG' />")
 }

 ShowGr1("<m:out expr='$G(JB)' />","","0","<m:out expr='$$GET^%W1PRM("NMB")' />","<m:out expr='$$GET^%W1PRM("CDKV")' />")

}

function PswOk()
{
  var pr=getCookie("PSW"+GetJB())
  if ( pr == "DISC" )
  {
   var to="w3showhn.jsp?JB="+GetJB()
   self.location.replace(to)
  }
}

function OnLoad()
{
 var inf=GetId("inf",parent.parent.hd)
 //alert("OnLoad")

 <m:if expr='$L($G(ITEMSHOW))=0&($G(%ARG("SHOW"))="")' >
  SetScrollY()
  if ( inf !== null && inf !== undefined )
  { 
   inf.style.visibility="visible"
  }
  var btnsrc=GetId("rbtsubmhip",parent.parent.hd)
  if ( btnsrc !== null && btnsrc !== undefined )
  { 
   btnsrc.style.visibility="visible"
  }

  var srctxt=GetId("srcid",parent.parent.hd)
  if ( srctxt !== null && srctxt !== undefined )
  { 
   srctxt.style.visibility="visible"
  }
 </m:if>

 <m:if expr='$L($G(ITEMSHOW))' >
  if ( inf !== null && inf !== undefined )
  { 
   inf.style.visibility="hidden"
  }

  var btnsrc=GetId("rbtsubmhip",parent.parent.hd)
  if ( btnsrc !== null && btnsrc !== undefined )
  { 
   btnsrc.style.visibility="hidden"
  }

  var srctxt=GetId("srcid",parent.parent.hd)
  if ( srctxt !== null && srctxt !== undefined )
  { 
   srctxt.style.visibility="hidden"
  }

  var cmn=GetId("cmntid")
  if ( cmn !== null && cmn !== undefined )  cmn.focus()
 </m:if>

 var pbot=parent.parent.bot
 if ( pbot !== null && pbot !== undefined )
 {
   var inp=GetId("itemcode",pbot)
   //alert("inp="+inp)
   if ( inp !==null && inp !== undefined ) 
   {
     inp.value=""
     inp.focus()
   }
 }
}

</script>
</head>

<m:if expr='$L($G(ITEMSHOW))=0' >
<body class="bodyit noselect" style="height:97%" onLoad="OnLoad()">
</m:if>

<m:if expr='$L($G(ITEMSHOW))' >
 <body class="bgitshow" style="width:94%;height:94%" onLoad="OnLoad()">
</m:if>

<%@ include file="w1toltip.jsp" %>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

<m:exec expr="D ^W3HZPRTN($G(CDKV))" /> 
</m:session>

</body>
</html>




























































































































































































































































