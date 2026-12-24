
<%@ include file="w1procg.jsp" %>
<%@ include file="w4virtkb.jsp" %>

var arrwin=new Array(1)
arrwin[0]=null;


function BodyBorder()
{
 //alert("browser="+Browser())
 //if (Browser()=="IE") { document.body.style.border="2px solid brown" }
}

function ColorRW()
{
 var clrie="color:white;font-weight:600"
 var clrns="color:white"
 if (Browser()=="IE") return clrie;
 return clrns;
}

var intout=null

function MsgPrompt(Txt,Prm,Style,wd,hg)
 {
  if (typeof Prm == 'undefined') Prm="";
  if (typeof Style == 'undefined') Style="";
  if (typeof wd == 'undefined') wd="300";
  if (typeof hg == 'undefined') hg="150";
  var ans=window.open("w3msgprompt.jsp?JB="+GetJB()+"&MSG="+Txt+"&PRM="+Prm+"&STYLE="+Style,"","height="+hg+",width="+wd);
  return ans;
 }

function MsgM(Txt,Prm)
 {
  var tp=Txt+"~"+Prm;
  var msgtxt="w3msg.jsp?JB="+GetJB()+"&MSG="+Txt+"&PRM="+Prm;
  var msgwin=dhtmlmodal.open('msg', 'iframe', msgtxt,'Message', 'width=240px,height=75px,left=0px,top=0px,resize=0,scrolling=1','recal');
  return;
 }

function DatDisable(DatId,wnd)
    {
      if ( typeof wnd == 'undefined' ) { wnd=self } 
      var dd=wnd.document.getElementById(DatId+"IDdd")
      if (dd !==null) dd.disabled=true;
      var mm=wnd.document.getElementById(DatId+"IDmm")
      if (mm !==null) mm.disabled=true;
      var yy=wnd.document.getElementById(DatId+"IDyy")
      if (yy !==null) yy.disabled=true;
    }

function DatEnable(DatId,wnd)
    {
      if ( typeof wnd == 'undefined' ) { wnd=self } 
      var dd=wnd.document.getElementById(DatId+"IDdd")
      if (dd !==null) dd.disabled=false;
      var mm=wnd.document.getElementById(DatId+"IDmm")
      if (mm !==null) mm.disabled=false;
      var yy=wnd.document.getElementById(DatId+"IDyy")
      if (yy !==null) yy.disabled=false;
    }


function Dt(DatId,wnd)
{
 if ( typeof wnd == 'undefined' ) { wnd=self } 
 var dat=Dat(DatId,wnd);
 return <m:serverExec expr="W +$$^%L1DC(DAT,3)" varName="DAT" varValue="dat" />
}

function DatVld(DatId,wnd)
 {
  if ( typeof wnd == 'undefined' ) { wnd=self } 
  if (Dat(DatId,wnd) == "..") return true;
  
  if (!VldDD(DatId+"IDdd",wnd)) { return false;}
  if (!VldMM(DatId+"IDmm",wnd)) { return false;}
  if (!VldYY(DatId+"IDyy",wnd)) { return false;}

  var dat=wnd.document.getElementById(DatId+"IDdd").value
  dat=dat+"."+wnd.document.getElementById(DatId+"IDmm").value
  dat=dat+"."+wnd.document.getElementById(DatId+"IDyy").value

  var prm="w1proc.DatVld;"+dat
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^%L1DC(PRM,3)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  if ( isNaN(a)) { GetId(DatId+"IDdd",wnd).select() ; return false }
  return true;
 }

var novld=false;
function VldDD(DID,wnd)
 {
      if ( typeof wnd == 'undefined' ) { wnd=self } 
      var dd=wnd.document.getElementById(DID);
      if (dd===null || dd === undefined ) {return false;}
      //alert("ddval="+dd.value)
      if ( Dat(DID.substr(0,DID.length-4),wnd) == "..") return true;
      if (isNaN(dd.value) && !novld) {FocSelTO(DID,wnd);return false;}
      if (dd.value.length !== 2 && !novld ) { FocSelTO(DID,wnd); return false; }
      if ((+dd.value<1 || +dd.value>31) && ! novld) {FocSelTO(DID,wnd);return false;}
      novld=false
      return true
 }
 
 function VldMM(MID,wnd)
  {
      if ( typeof wnd == 'undefined' ) { wnd=self } 
      var mm=wnd.document.getElementById(MID);
      if (mm===null || mm === undefined) {return false;}
      if (isNaN(mm.value) && !novld) {FocSelTO(MID,wnd);return false;}
      if ( Dat(MID.substr(0,MID.length-4),wnd) == "..") return true;
      if (mm.value.length !== 2 && !novld) { FocSelTO(MID,wnd); return false; }
      if ((mm.value<1 || mm.value>12) && !novld) {FocSelTO(MID,wnd);return false;}
      novld=false
      return true
  }
 
 function VldYY(YID,wnd)
  {
      if ( typeof wnd == 'undefined' ) { wnd=self } 
      var yy=wnd.document.getElementById(YID);
      if (yy===null || yy === undefined ) {return false;}
      if ( Dat(YID.substr(0,YID.length-4),wnd) == "..") return true;
      if (yy.value.length !== 2 && !novld) { FocSelTO(YID,wnd); return false; }
      if (isNaN(yy.value) && !novld) {return false;}
      novld=false 
      return true
  }

var fin=0
var beg=true
function OnDateKeyUp(el,ev)
{
 var cd=""
 if (ev.keyCode ) cd=ev.keyCode
 else if ( ev.which ) cd = ev.which
 //if (cd == 39 ) fin=fin+1
 if (cd !== 37 && cd !== 8 && cd !==46) fin=fin+1
 if ((cd == 37 || cd == 8 || cd ==46)&&(fin>1)) fin=fin-1
 if (cd == 37 ) beg=!beg
 //alert("cd="+cd+"  fin="+fin+" beg="+beg )

 var dtid=el.id

 var vl=el.value
 var vll=vl.length

 if ( vll == 2 && ( cd !== 37 && cd !==9 && cd !==8 ) )
 {
  if ( dtid.indexOf("dd") > -1 && fin>1 )
  {
   dtidmm=dtid.substr(0,dtid.length-2)+"mm"
   GetId(dtidmm).select()
   GetId(dtidmm).focus()
   fin=0 
   return
  }

  if ( dtid.indexOf("mm") > -1 && fin>1)
  {
   dtidyy=dtid.substr(0,dtid.length-2)+"yy"
   //if ( GetVl(dtidyy)=="" || fin > 1)
   //{
    GetId(dtidyy).select()
    GetId(dtidyy).focus()
    fin=0 
   //}
   return
  }
 }

 if ( beg && cd == 37 )
 {
  if ( dtid.indexOf("yy") > -1 )
  {
   dtidmm=dtid.substr(0,dtid.length-2)+"mm"
   GetId(dtidmm).focus()
   GetId(dtidmm).select()
   fin=0
   return
  }

  if ( dtid.indexOf("mm") > -1 )
  {
   dtiddd=dtid.substr(0,dtid.length-2)+"dd"
   GetId(dtiddd).focus()
   GetId(dtiddd).select()
   fin=0
   return
  }
 }
}

pswin=null;

var winent=null ;

function ColorControl(sh,tbid,aid)
{
 //alert("sh="+sh+" tbid="+tbid+" aid="+aid)
 if (tbid===undefined) return;
 
 var tb=document.getElementById(tbid)
 //alert("tb="+tb)
 if ( tb=== null) return;
 if ( tb=== undefined) return;
 var i,j,ido;
 ido=null;
 if ( typeof tbwas==='undefined' ) tbwas="";
 if ( typeof tbcur==='undefined' ) tbcur=0;
 else
  {  var ido=document.getElementById(aid+tbcur) }

 //alert("aid="+aid+"  sh="+sh+" tblen="+tb.rows.length)

 if ( ido !==null && ido !==undefined )
   {
     BgColor(ido,BGDEF);
     FgColor(ido,FRDEF);
   }

 tbcur=sh;

 for (i=1; i< tb.rows.length; i++)
 {
  var ida=document.getElementById(aid+i);
  //alert("aid="+aid+" i="+i+" ida="+ida)
  if (ida !==null && ida !== undefined)
   {
    //alert("i="+i+" sh="+sh)
    if (+i==+sh) 
     {
      BgColor(ida,BGCUR);
      //alert("bgcur="+BGCUR+" frcur="+FRCUR)
      FgColor(ida,FRCUR);
      tbcur=sh;
      tbwas=tbwas+sh+"~"
      return;  
     }
    else if (tbwas.search("~"+i+"~")>-1)
     {
       BgColor(ida,BGDEF);

       if (aid=="att") {FgColor(ida,FRDEF);}
       else {FgColor(ida,FRWAS);}
       return; 
     }
    else
     {
       BgColor(ida,BGDEF)

       FgColor(ida,FRDEF);
     }
   }  
 }
}


function ColorOver(sh,aid)
{
 if (tbwas===undefined) tbwas="";
 if (tbcur===undefined) tbcur=0;
  var ida=document.getElementById(aid+sh)
  //alert("ColorOver: sh="+sh+"  tbcur="+tbcur+"  ida="+ida)
  if (ida !==null && ida !== undefined)
   {
    if (+sh==+tbcur)
     { BgColor(ida,BGCUR);
       FgColor(ida,FROVERCUR);return;
     }

    BgColor(ida,BGOVER)

    if (tbwas !== undefined && tbwas !== null )
     {
      if (tbwas.search("~"+sh+"~")>-1)
       {
         if (aid=="att") {FgColor(ida,FROVER);}
         else {FgColor(ida,FRWAS);}
         return;
       }
     }
    FgColor(ida,FROVER);
    return;
   }
}

function ColorOut(sh,aid)
{
 if (tbwas===undefined) tbwas="";
 if (tbcur===undefined) tbcur=0;

  var ida=document.getElementById(aid+sh)
  //alert("ColorOut: sh="+sh+" aid="+aid+" tbcur="+tbcur+"  ida="+ida)

  if (ida !==null && ida !== undefined)
   {
    //alert("BGCUR="+BGCUR+"  FRCUR="+FRCUR)
    if (+sh==+tbcur)
     {BgColor(ida,BGCUR);
      FgColor(ida,FRCUR);return;
     }
    //alert("co2")

    BgColor(ida,BGDEF)
    //alert("tbwas="+tbwas+"  sh="+sh)
    if (tbwas.search("~"+sh+"~")>-1)
     {
       if (aid=="att") {FgColor(ida,FRDEF);}
       else {FgColor(ida,FRWAS);}
       return;
     }
     //alert("ColorOut: sh="+sh+"  FRDEF="+FRDEF)

    FgColor(ida,FRDEF);
    return;
  }
}


function BgColor(ida,BGC)
{
  if (SubHead(ida)) return;

  if (BGC.indexOf(":")>-1 ) BGC=ParseTxt(BGC,":",2,2)

  if ( BGC.indexOf('url(')>-1)
    { ida.style.backgroundColor="";
      ida.style.backgroundImage=BGC;
    }
  else
    { 
      ida.style.backgroundImage="";
      //alert("BgColor:BGC="+BGC)
      ida.style.backgroundColor=BGC;
      //alert("BgColor:ok")
    }
}

function FgColor(ida,FGC)
{
 if (SubHead(ida)) return ;

 ida.style.color=FGC;
}

function SubHead(ida)
{
 var idv=ida.innerHTML
 if (idv.indexOf("--")>-1) return true;
 return false;
}

function VldDiscAh(el)
{
 if ( el == undefined || el == null ) return true

 var vl=el.value
 if (vl >100) 
 {
  MsgA("DATAINVALID")
  var elid=el.id 
  if ( elid =="" ) return false
  setTimeout("FocSelTO('"+elid+"')",100)
  return false
 }
 //alert("Ah:vl="+vl)
 return true
}

function VldDisc(el,max)
{
 if ( el == undefined || el == null ) return true
 var elid=el.id 
 //alert("elid="+elid)

 var vl=el.value

 if ( (vl > max && max>0) || (vl<max && max<0) ) 
 {
  MsgA("DATAINVALID")
  if ( elid =="" ) return false
  setTimeout("FocSelTO('"+elid+"')",100)
  return false
 }

 return true
}

function RepeatInput(el)
{
 if ( el == undefined || el == null ) return
 var elid=el.id 
 if ( elid =="" ) return

 RepeatInputId(elid)
}

function RepeatInputId(elid)
{
 MsgA("DATAINVALID")
 setTimeout("FocSelTO('"+elid+"')",200)
}

function SelfPrint()
{
  GetId("divbut").style.visibility="hidden"
  <m:if expr='$$NOHD^W4PRM' >
   GetId("myhd").style.visibility="hidden"
  </m:if>
  self.print()
  setTimeout(function(){Back()},PRINTDELAY)
}

var tcomp
var t1comp=0 
function CompReport(repn)
{
 var prm="w1proc.Compute;"+repn
 var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=+$$GETP^%W1PRM(PRM) D:A=1 KILL^%W1PRM(PRM) W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( a == '1' )
 {
  alert("Done")
  clearTimeout(tcomp)
  var hrf = HrefWithoutFirst(self)
  hrf = HrefWithoutPrmS(hrf,"&SHOW")

  self.location.replace(hrf+"&SHOW=1")
  return
 } 

 if ( a == '0' )
 {
   t1comp=t1comp+1
   var w=GetVl("work")
   if (w.length > 310 ) w = ""
   else w=w+"|" 
   GetId("work").value=w
   tcomp=setTimeout("CompReport(\'"+repn+"\')",1000)
 } 
}


function OpenWindow(site,ind)
{
 if (ind > (arrwin.length-1)) return;
 //alert("ind="+ind+" arrwin[ind]="+arrwin[+ind])
 var wd=screen.availWidth;
 var pr800=0 
 if (wd<801) {pr800=1;}
 var webaddr=MainPage()
 var hg=screen.availHeight;
 //alert("wd="+wd+"  hg="+hg)

 var wn=arrwin[+ind]

 //alert("wn="+wn)

 if (wn ===null || wn == undefined )
 {
   var to=site // webaddr+site
   //alert("to="+to)
   arrwin[+ind]=window.open(to,"","toolbar=no,location=0,scrollbars=1,directories=0,width="+wd+",height="+hg);
   //alert("arrwin="+arrwin[+ind])
   return;
 }

if (wn.closed)
 {
  var to=site // webaddr+site
  arrwin[+ind]=window.open(to,"","toolbar=no,location=0,scrollbars=1,directories=0,width="+wd+",height="+hg);
   //alert("arrwin="+arrwin[+ind])
  return;
 }

 alert("Already opened")
}

function CreateLink2Mail(idto,namedoc,nom,email)
{
  if ( typeof email == 'undefined' ) email=""
  if ( typeof namedoc == 'undefined' ) namedoc = ''
  if ( typeof nom == 'undefined' ) nom = ''

  var prm=self.location.href

  if ( prm.indexOf("192.168.") > -1 )
  {
    var prog=ParseTxt(prm,"?",1,1)
    var lendlm=LenDelim(prog,"/")
    prog=ParseTxt(prog,"/",lendlm,lendlm)
    //alert("prog="+prog)
    prm='<m:out expr='$$WEB^W3MAIN' />'+prog+"?"+ParseTxt(prm,"?",2,2)
    if ( prm.indexOf("http:")<0 ) prm="http:\/\/"+prm 
  }
 
  if ( prm.indexOf("&NOBACK=") == -1 ) prm=prm+"&NOBACK=1"
  if ( prm.indexOf("&SEND2MAIL=") == -1 ) prm=prm+"&SEND2MAIL=1"

  var prm1=ParseTxt(prm,"?",1,1)
  prm1=ParseTxt(prm1,"/",1,LenDelim(prm1,"/")-1)
  //alert("prm="+prm+"  prm1="+prm1)
  prm=escape(prm)
  var hrf=<m:serverExec expr='W $$^%W1ENCRL(PRM)' varName='PRM' varValue='prm' />
  hrf=Trim(hrf)
  //alert("hrf="+hrf)
  var hrf1=prm1+"/w4showdoc.jsp?LINK="+escape(hrf)
  var aref='<a href=mailto:'
  if ( email == "" ) email=GetHTML("email") 
  aref=aref+email
  var Subject='Link%20to%20'+namedoc
  if ( nom !== "" )
  { 
   Subject=Subject+'%20number%20'+nom
  }

  if ( nom.indexOf("HZMH") > -1 )
  {
    //alert("nom="+nom)
    Subject='Bid%20'+ParseTxt(nom,"HZMH",1,1)
  } 
  aref=aref+'?subject='+Subject
  aref=aref+'&body='+escape(hrf1)
  aref=aref+'>'+Txt4Msg("SEND2MAIL")+'</a>' 
  //alert("aref="+aref)
  var toel= self.document.getElementById(idto)
  if ( toel !== null && toel !== undefined )
  {
   toel.innerHTML=aref
  }
}

function rgbstringToTriplet(rgbstring)
{
  var commadelim = rgbstring.substring(4,rgbstring.length-1);
  var strings = commadelim.split(",");
  var numeric = [];
  for(var i=0; i<3; i++) { numeric[i] = parseInt(strings[i]); }
  return numeric;
}

function contrastColour(el)
{
   var rbgstring=window.getComputedStyle(el).backgroundColor
   return contrastColourRBG(rbgstring) 
}

function contrastColourRBG(rbgstring)
{
   var triplet = rgbstringToTriplet(rgbstring);
   var newtriplet = [];
   // black or white:
   var total = 0; for (var i=0; i<triplet.length; i++) { total += triplet[i]; } 
   if(total > (3*256/2)) {
       newtriplet = [0,0,0];
   } else {
   newtriplet = [255,255,255];
   }

   var newstring = "rgb("+newtriplet.join(",")+")";
   return newstring
}

function ArgGl(glb)
{
 if ( glb.indexOf("^|$$^W3MAIN|") > -1) return ("^|M|"+ParseTxt(glb,"|",3,3))
 if ( glb.indexOf("^[$$^W3MAIN]") > -1) return ("^|M|"+ParseTxt(glb,"]",2,2))
 if ( glb.indexOf("^[]") > -1) return ("^|M|"+ParseTxt(glb,"]",2,2))
 if ( glb.indexOf("^|M|") > -1) return glb
 if ( glb.indexOf("^|") > -1) return ParseTxt(glb,"|",3,3)
 if ( glb.indexOf("^[") > -1) return ParseTxt(glb,"]",2,2)
 return glb
}

function ScrollMsgShow(prend)
{
  var divbut=GetId("divbut")
  if ( divbut !== null && divbut !== undefined )
  {
   GetId("divbut").style.visibility="hidden"
  }
  var start=GetId("start")

  var prm="w1proc.Show;"+prend
  var endloop=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$GETP^%W1PRM(PRM)' varName='PRM' varValue='prm' />
  //alert("endloop="+endloop)
  var a;

  prm="w1proc.Show.1;"+GetJB()
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4BGVW(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)

  var prev=+ParseTxt(a,";",1,1)
  var last=+ParseTxt(a,";",2,2)
  //alert("a="+a+"  prev="+prev+"  last="+last)

  var tb=GetId("TblMsg")
  var txt,tr,td,i

  for (i=+prev+1 ; i< (last+1) ; i++ )
  {
    prm="w1proc.Show.1;"+i
    txt=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TXT^W4BGVW(PRM)' varName='PRM' varValue='prm' />
    var lastrow=tb.rows.length
    tr=tb.insertRow(tb.rows.length)
    tr.insertCell(0)
    //alert("i="+i+" prev="+prev+" last="+last+" lastrow="+lastrow+" txt="+txt)
    tr.cells[0].innerHTML=txt
    scrollBy(0,30)
  }

  if ( +endloop == 1 )
   {
    //alert("endloop")
    clearTimeout(t)
    prm="w1proc.Show.2;"+prend
    a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM(PRM) K @$$^W4MAIN("TMP") W 1' varName='PRM' varValue='prm' />

    if ( divbut !== null && divbut !== undefined )
    {
     divbut.style.visibility="visible"
    }

    if ( start !== null && start !== undefined )
    {
     start.style.visibility="hidden"
    } 

    scrollBy(0,50)
    return
   }

  t=setTimeout( function() { ScrollMsgShow(prend) } ,1000)
}



