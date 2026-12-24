<html>
<!-- --------------------- W3RCVORD.JSP ------------- -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>

<style>
 <m:if expr='$$1024^W4WDSCR'>
 #tTblOrd {
  font-size:10pt
 }
 </m:if>
</style>

<script>

<%@ include file="w1proc.jsp" %>

var SHOWDELAY=120000

<m:if expr='$$SHOW^W3ORDLS=2'> // -- PLASMA
var tOut 
function ShowList()
{
 clearTimeout(tOut)
 self.location.reload()
 var TMOUT='<m:out expr='$G(%ARG("TMOUT"))'/>'
 if ( +TMOUT == "" ) TMOUT=SHOWDELAY

 <m:if expr='$g(%arg("medat"))&($G(%ARG("MEDAT"))<($H-1))' >
  return
 </m:if> 

 tOut=setTimeout(function(){ShowList()},+TMOUT)
}
</m:if>

function ToFullScreen(msdr)
{
  var hrf=parent.location.href
  PutHrf("HREFLS",hrf)
  var to="w3rcvr.jsp?JB="+GetJB()+"&MSDR="+msdr+"&DLVFND=1&NOPSW=1&SHOW=3"
  parent.location.replace(to)
}

function ShowOrd(jb,Nom,rcv)
{
 //alert("NOM="+Nom)
 var to="w3ordvw.jsp?JB="+jb+"&W3ORDLS="+Nom+"&RCV="+rcv+"&FULLWIN=<m:out expr='$G(%ARG("FULLWIN"))' />&MUSIC=1"

 <m:if expr='$G(%ARG("DLVFND"))=2'>
 to=to+"&DLVFND=2"
 </m:if>

 var nom=ParseTxt(Nom,"~",1,1)
 var el=GetId("tdord"+nom)
 if ( el !==null && el !==undefined ) CurrentBorder(el)

 CallIfr(to,"ifr",self,10,"96%","90%","2%","5%")
} 


function ChangeCursor(El)
{
  El.style.cursor="pointer"
} 


function CheckBox(hz)
{
 var idhr="tm"+hz+"hrid"
 var hr=document.getElementById(idhr);
 if (hr===null) {return;}
 if (hr===undefined) {return;}
 hz=hz+""
 hr.value=<m:serverExec expr='S A=$P($$SHAA^W3HZMST(HZ,$$^W3ORD(HZ)),":") S:A="" A=0 W A' varName='HZ' varValue='hz' />

 var idmn="tm"+hz+"mnid";
 var mn=document.getElementById(idmn);
 if (mn===null) {return;}
 if (mn===undefined) {return;}
 mn.value=<m:serverExec expr='S A=$P($$SHAA^W3HZMST(HZ,$$^W3ORD(HZ)),":",2) S:A="" A=0 W A' varName='HZ' varValue='hz' />
 //alert("hz="+hz+"  hr.value="+hr.value+" mn.value="+mn.value)

}


function SubmitOrd(hz,jb)
{
 var idhr="tm"+hz+"hrid"
 var hr=document.getElementById(idhr);
 if (hr===null) {return;}
 if (hr===undefined) {return;}
 hz=hz+""
 //alert("hr "+isNaN(hr.value)+" ln="+hr.value.length)
 if ( hr.value.length==0 || isNaN(hr.value)) 
 {
  MsgA("INPUTORDTIME","");
  hr.select();
  return;
 }

 var idmn="tm"+hz+"mnid";
 var mn=document.getElementById(idmn);
 if (mn===null) {return;}
 if (mn===undefined) {return;}
 //alert("mn "+isNaN(mn.value)+" ln="+mn.value.length)

 if ( mn.value.length==0 || isNaN(mn.value)) 
 {
  MsgA("INPUTORDTIME","");
  mn.select();
  return
 }

 var snv=""
 var sn=document.getElementById("snifid"+hz);
 if (sn !== null && sn !== undefined )
 {
   snv=sn.options[sn.selectedIndex].value
   if (snv<1 )
    {
      MsgA("CHOICEBRANCH");
      return;
    }
 }

 var prm=hz+"~"+hr.value+":"+mn.value+"~"+jb+"~"+snv
 //alert("prm="+prm)
 var a=<m:serverExec expr="D SUBMIT^W3RCVORD(PRM) W 1" varName="PRM" varValue="prm" /> 
 self.location.reload()
}


function DeleteOrd(hz)
{
//  var v=""
//  var txt=Txt4Msg("WHODELE
//  var txt=<m:serverExec expr='S A=$$H2J^%L1FRM($$^W3MSG("WHODELETE")) S:A="" A="?" W A' varName="V" varValue="v" />
//  var a=""
//  for (var i=0;i<txt.split(",").length;i++)
//   {a=a+String.fromCharCode(ParseTxt(txt,",",i+1,i+1))}
  var who=prompt(Txt4Msg("WHODELETE",""))
 if (who===null) return;
 if (who===undefined) return;
 if (who.length===0) return;
 if (who.indexOf("undef")>-1) return ;
 var prm=hz+"~"+who;
 var a=<m:serverExec expr="D DELETE^W3RCVORD(PRM) W 1" varName="PRM" varValue="prm" /> ;
 self.location.reload();
}

function Print(pc,fromdat,todat,code)
{
 var wn=parent.ord.location.replace("w3ordlsp.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&PC="+pc+"&MEDAT="+fromdat+"&ADDAT="+todat+"&CODE="+code+"&FULLWIN=<m:out expr='$G(%ARG("FULLWIN"))' />")
}

function Back2Psw()
{
 parent.location.replace("w3menu.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FULLWIN=1&PR800=<m:out expr='+$$GET^%W1PRM("PR800")' />&CODE=<m:out expr='$G(%ARG("CODE"))' />")
}

function Back()
{
 parent.location.replace("w3menu.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FULLWIN=1&PR800=<m:out expr='+$$GET^%W1PRM("PR800")' />&CODE=<m:out expr='$G(%ARG("CODE"))' />")
}

function Back2Dlv()
{
 BackHref("HREFLS",parent)
}

function getMimeType()
 {
  var mimeType = "application/x-mplayer2"; //default
  var agt=navigator.userAgent.toLowerCase();
  if (navigator.mimeTypes && agt.indexOf("windows")==-1)
   //non-IE, no-Windows
   {
    var plugin=navigator.mimeTypes["audio/x-mpegurl"].enabledPlugin;
    if (plugin) mimeType="audio/x-mpegurl" //Mac/Safari & Linux/FFox
   }//end no-Windows
   return mimeType
 }//end function getMimeType
 
function setEmbed(ID, dir)
 {
   var vers=navigator.userAgent
   //if (vers.indexOf("Firefox/3.")>-1) return
   var element = document.getElementById(ID);
   if (element === null || element === undefined) return ;
   //Write the following three lines in one:
   var ht='<embed src="'+dir+ID+'.m3u" autostart="1" loop="1" width=200 heght=80  type="'+getMimeType()+'" />';
   //alert(ht)
   element.innerHTML = ht
   //element.style.visibility="hidden"
   element.style.zIndex=-10
   element.style.position="absolute"
   element.style.top=-200
 }// end function setEmbed  

function AutoSend(hz)
{
  var prm="w3rcvord.AutoSend;"+hz
  var as=<m:serverExec expr='N HZ S HZ=$$^W4PRMSRV(PRM) W +$$AUTOSEND^W3PRM(HZ)' varName='PRM' varValue='prm' />
  if ( as>0 ) return true
  return false
}

function TotalsOnly()
{
 var el=GetId("totalsonly",parnet.hd)
 if ( el ) setTimeout('el.checked=true',1000)
}

function OnLoad()
{
  //alert("load")
  var href=self.location.href;
  href=href.replace(/&/g,"^");
  var a=<m:serverExec expr='D PUT^%W1PRM("HREF",$$RPL^%L1FRM(HREF,"NEWPAGE=1","")) W 1' varName='HREF' varValue='href' />;
  //alert("a="+a)
  //alert("REM=<m:out expr='$G(%REM)' />")
 
  prm="w3ordls.OnLoad1"

  if ( AutoPrintChecked() )
   {
   var tbl =document.getElementById("TblOrd");
   if (tbl==null || tbl== undefined ) return;
   var prsound=false;
   for ( var i=0; i<tbl.rows.length; i++)
    {
     id=tbl.rows[i].id
     hz=id.substr(3)
     if (isNaN(hz)) continue ;
     if (hz<1) continue;

     var as=AutoSend(hz)
     if ( as )
     {
      var sound =<m:serverExec expr='W $$GETSOUND^W3ORDVW(HZ)' varName='HZ' varValue='hz' />
      if ( sound == '0' )
       { prsound=true;
         sound =<m:serverExec expr='W $$SETSOUND^W3ORDVW(HZ)' varName='HZ' varValue='hz' />
       }
      if ( prsound )
      {
        //setEmbed("w3sound","") 
      }
     }

     if ( !as )
     {
      var prm="w4rcvord.OnLoad;"+hz+";<m:out expr="%REM" />"
      //alert("prm="+prm)
      a=<m:serverExec expr='S HZ=$$^W4PRMSRV(PRM) W $$PCHZ^W3ORDVW(HZ)' varName='PRM' varValue='prm' />
      //alert("a="+a)
      if (+a===0)
       {
        ShowOrd('<m:out expr='$G(JB)' />',hz,9) 
       }
     } 
    }
   }

 <m:if expr='$$SHOW^W3ORDLS=2'> //-- PLASMA
  //ChangeFontSize(-1)

  clearTimeout(tOut)
  var TMOUT='<m:out expr='$G(%ARG("TMOUT"))'/>'
  if ( +TMOUT == "" ) TMOUT=SHOWDELAY
  tOut=setTimeout(function(){ShowList()},+TMOUT)
 </m:if>
  //alert("eload")

 var el=GetId("totalsonly",parent.hd)
 var eldat=GetId("curdat",parent.hd)
 if (eldat) eldat.innerHTML=""

 var prm="w3rcvord.onLoad"
 if ( el )
 {
   el.checked=false
   var a=<m:serverExec expr='W +$$GETP^%W1PRM("TOTALSONLY")' varName='PRM' varValue='prm' />
   if ( a == '1' )  el.checked=true
   else {
   var a=<m:serverExec expr='D PUT^%W1PRM("TOTALSONLY","") W 1' varName='PRM' varValue='prm' />
        }
 }
}

function AutoPrintChecked()
{
 return
 if ( parent.hd == null || parent.hd == undefined ) return

 var chk=parent.hd.document.getElementById("autoprint")
 if (chk === null || chk === undefined ) { return false; }
 //alert(chk.checked)
 return (chk.checked)
}

var t,wincsr

function ClickOrdCSR(to)
{
 var Path=self.location.href
 Path=ParseTxt(Path,"/",1,LenDelim(Path,"/")-1)+"/"
 to=to+"&DLVWEB="+Path
 //alert("to="+to)
 /*
 CallIfr(to,"ifr",self,10,"98%","98%","1%","1%")
 window.addEventListener('message',handleMessage,false)
 */ 

 wincsr=window.open(to,"","toolbar=yes,location=1,scrollbars=1,directories=1,width='90%',height='90%'");
}

function handleMessage(event)
{
 var msg=event.data
 if ( msg == 'CLOSEIFR' )
 {
  ifrHide('MUST')
  return
 } 
}

</script>
</head>

<body onLoad="OnLoad()" >
<span id="w3sound" ></span>
<m:exec expr='D ^W3ORDLS($G(%ARG("PC")))' silent='false' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>
























































































