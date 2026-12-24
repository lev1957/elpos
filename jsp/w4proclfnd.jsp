function W4LKH()
{
 <m:if expr='$$^W4DLVCSR' >
  return '<m:out expr='+$G(%ARG("W4LKH"))' />'
 </m:if>
 return '<m:out expr='+$$GETP^%W1PRM("W4LKH")' />'
}

function ClrCookieCd()
{
 setCookie('KEYDNCD'+GetJB(),'',0)
}

function ClrCookieCd1()
{
 setCookie('KEYDNCD1'+GetJB(),'',0)
}

function OnKeyDownCd(ev,el)
{
 var cd=ev.keyCode
 if ( !cd ) cd=ev.which
 var filt=GetId("filter")
 //alert("cd="+cd)
 if ( +cd !== 13 )
 { 
  setCookie('KEYDNCD'+GetJB(),'',0)
  ChangeCd()
 }

 if ( EnterPressed(cd) )
 {
  //var cd1=getCookie("KEYDNCD1"+GetJB())
  //ClrCookieCd1()
  //alert("OnKeyDownCd.cd1="+cd1)

  if ( CdWasChanged() == '1' && filt !== null && filt !== undefined )
  {
   setCookie('KEYDNCD'+GetJB(),'1',1)
   KillCdWasChanged()
   filt.click()
   return
  }

  KillCdWasChanged()
  ClrCookieCd()
 }
}

function ChangeCd()
{
  setCookie("CHANGECD"+GetJB(),'1',1)
} 

function CdWasChanged()
{
  var chn=getCookie("CHANGECD"+GetJB())
  if ( chn == '1' ) return true
  return false
} 

function NoChangeCd()
{
  //alert("nochncd")
  setCookie("CHANGECD"+GetJB(),'0',1)
} 

function KillChangeCd()
{
  //alert("killcd")
  setCookie("CHANGECD"+GetJB(),'',0)
} 

var tc=0

function Find(idsrch,idto,gl,frleft,frtop,frwidth,frheight,show,proc,dop1)
{
 if ( tc == 1) return ;
 //alert("Find.idsrch="+idsrch)
 var LEFT="250px"
 if ( TabletValue() == 2 ) LEFT="50px"
 
 var TOP="<m:out expr='$$^W4KF(150)' />px"
 var WIDTH="550px"
 if ( TabletValue() == 2 ) WIDTH="1100px"

 var HEIGHT="<m:out expr='$$^W4KF(550)' />px"

 if ( typeof frleft == 'undefined' ) frleft=LEFT
 if ( frleft == '' ) frleft=LEFT
 if ( typeof frtop == 'undefined' ) frtop=TOP
 if ( frtop == '' ) frtop=TOP
 if ( typeof frwidth == 'undefined' ) frwidth=WIDTH
 if ( frwidth == '' ) frwidth=WIDTH
 if ( typeof frheight == 'undefined' ) frheight=HEIGHT
 if ( frheight == '' ) frheight=HEIGHT
 
 if ( typeof show == 'undefined' ) show='1'
 if (typeof proc =='undefined' ) proc=""
 if (typeof dop1 =='undefined' ) dop1=""
 //alert("show="+show)

 noIfrHide=0;
 var elv=GetVl(idsrch)
 //alert("idsrch="+idsrch+" elv="+elv)
 if ( elv.indexOf("-") >-1 )
 {
  elv=elv.replace(/\-/g,"")
  GetId(idsrch).value=elv
 }

 //alert("Find.elv="+elv)
 var a=TestCode(elv,"FND",idsrch)
 //alert("w4proclfnd.Find.a="+a)

 <m:if expr='+$$CCWEBR^W4PRM=0'>
 if ( !a ) return;
 </m:if>

 //alert("a="+a)

 if ( a !== 'FIND' )
 {
   if ( proc == '' )
   {
    var prm='w4proclfnd.Find;'+elv

    ShowPage(elv); return;
   }
   
   eval(proc)
   return
 }

 var fr=document.getElementById("ifr")
 var dop=""

 idto=ParseTxt(idto,"!",1,1)

 if ( show == '1' && proc=="" )
 { 
  dop="&SHOWPAGE=1"
 }

 if ( show == '0' )
 { 
  dop="&SHOWPAGE=0"
 }

 if ( proc !=="" )
 { 
  dop="&PROC="+proc
 }

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))
 to=to+"&ID="+idto+"&GL="+gl+dop+dop1

 <m:if expr='$$DLV^W4DLVCSR' >
  to=to+"&PADDING=5"
 </m:if>

 //alert("w4proclfnd.Find.to="+to) 

 fr.src=to

 fr.style.left=frleft
 fr.style.width=frwidth
 fr.style.height=frheight
 fr.style.top=frtop
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 
 fr.focus()
}

function TestCust(custid)
{
 var custv=ClrVl(custid)
 var prm="w4procl.TestCust;"+custv

var custv0=custv
 custv=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4TSTLKH(PRM)' varName='PRM' varValue='prm' />

 if (custv == "NO10" )
 {
  var yes=confirm(Txt4Msg("TELNO10"))
  if ( !yes )
  {
    var el=GetId(custid)
    if ( el )
    {
     setCookie("NO10"+GetJB(),1,1)
     return
    }
  }
  custv=custv0.replace(/ -/,"")
 }

 if (custv !== "OLD" )
 {
  GetId(custid).value=custv
 }
}

function TestCode(elv,func,elid)
{
 tc=1
 if ( typeof func=='undefined' ) func='FND'

 if (typeof elid == 'undefined' ) elid=''

 var prm="w3orddet.TestCode;"+elv+";"+elid
 //alert("TestCode: prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4LKTEST(PRM)' varName='PRM' varValue='prm' />
 //alert("TestCode.a="+a)

 if ( a == 'ZERO' )
 {
  MsgA("NUMBERISWRONG");
  tc=0
  ShowPage("");
  return false;
 }

 if ( a == 'SHORT' )
 {
  MsgA("CUSTOMERNUMBERTOOSHORT");
  tc=0
  ShowPage("");
  return false;
 }

 var tkdoc=TkDoc()
 //if ( a == '0' && ( W4LKH() == '0' || tkdoc) )
 if ( a == '0' && tkdoc )
 {
  MsgA("CODENOTEXIST");
  tc=0
  ShowPage("");
  return false;
 }

 if ( a == 'FIND' && func == 'FND' ) {tc=0; return "FIND" ; }

 if ( a == 'FIND' && ( func !== 'FND' && !tkdoc ) )
 { 
  MsgA("CODEISWRONG");
  tc=0
  ShowPage("");
  return false;
 }

 if ( a !== '1' && W4LKH() == '1' )
  {
   tc=0
   //ShowPage(elv);
   return true
  }

 tc=0
 return true;
  
} 

function TkDoc()
{
 var hrf=self.location.href
 if ( hrf.indexOf("w4tkdoc.jsp")>-1 ) return true
 return false
}

function CheckData(cd,cdname)
 {

   if ( typeof cd == 'undefined' ) { cd = "custcd" }
   if ( cd == "" ) { cd="custcd" }
   if ( typeof cdname == 'undefined' ) { cdname = "custnm" }
   if ( cdname == "" ) { cdname="custnm" }

   //alert("W4LKH="+W4LKH()+" CDWASCHANGED="+CdWasChanged())

   var cdvl=GetVl(cd)
   //alert("cdvl="+cdvl)

   if ( CdWasChanged() )
     {
      ShowPage(cdvl)
      return false
     }

   if (!TestCode(cdvl,"TST",cd)) { ShowPage("");return false; }

   if (GetVl(cdname) =="" && !TkDoc() )
   { MsgA("NONAME"); GetId(cdname).focus();return false; }

   return true;
 }

 function ShowPage(elv,prm)
 {
  //alert("ShowPage")
  if (typeof prm == 'undefined' ) { prm='' }
  if (prm.indexOf('&ER=') > -1 ) { elv = '' }
  elv=elv.replace(/-/,"")

  var hrf=self.location.href
  //hrf=HrefWithoutPrmS(hrf,"&FIRST") // -- 02/07/19 LEV
  hrf=HrefWithoutPrmS(hrf,"&CODE")
  hrf=HrefWithoutPrmS(hrf,"&ER")
  hrf=HrefWithoutPrmS(hrf,"&LKH")
  hrf=HrefWithoutPrmS(hrf,"&LKHR")
  hrf=HrefWithoutPrmS(hrf,"&SPK")
  hrf=HrefWithoutPrmS(hrf,"&MULTYADR")

  if ( TkDoc() )
  {
   hrf=HrefWithoutPrmS(hrf,"&DEP")
   hrf=HrefWithoutPrmS(hrf,"&DAT")
   hrf=HrefWithoutPrmS(hrf,"&HOW")
  }
  //KillChangeCd()
  var to 

  if ( !W4LKH() )
  {
   to=hrf+"&CODE="+elv
  }
  if ( W4LKH() )
  {
   if ( hrf.indexOf("w4sp") > -1 || TkDoc() )
   {
    to=hrf+"&SPK="+elv+"&CODE="+elv+"&DAT="+GetVl("DAT:D")
   }
   else
   {
    to=hrf+"&LKH="+elv+"&CODE="+elv
   }
  }
  to=to+prm
  if ( TkDoc() )
  { 
   to=to+"&DEP="+GetVl("dep")
   var mhow=document.getElementsByName("how")
   if ( mhow[0].checked ) { how='0' } 
   else { how='1' } 
   to=to+"&HOW="+how
  }

  //alert("to="+to)
  self.location.replace(to)
  return
 }




