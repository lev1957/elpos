function ToEnter(msd)
{
 ToMenu(msd)
 return
}


function ToMenu(msd,color)
{
 //alert("ToEnter: winent="+winent)
 var wd=screen.availWidth;
 var pr800=0
 //alert("wd="+wd)
 var hg=screen.availHeight;

 //if (wd>1024) {wd=wd*0.98}
 if (winent ===undefined) {winent=null}
 if (winent ===null)
 {
  winent=OpenWin(msd,wd,hg,color)
  return;
 }

 if (winent.closed)
 {
  winent=OpenWin(msd,wd,hg,color)
  return;
 }
 MsgA("ALREADYOPENED","")
}

function OpenWin(msd,wd,hg,color)
{
  var pr800=0
  if (wd<801) {pr800=1;}
  if (typeof(color)=='undefined') color="";
  var msl=''
  //alert("msd="+msd+" JB="+GetJB())
  var rzd=":"
  if (msd.indexOf(rzd)>-1)
   { msl=ParseTxt(msd,rzd,2,2); msd= ParseTxt(msd,rzd,1,1) }

  //alert("msl="+msl+" msd="+msd)

  msd=msd+""
  var http="http:"
  var hrf=self.location.href
  if ( hrf.indexOf("https:") >-1 ) http="https:"

  <m:if expr='$$CCWEBR^W4PRM'>
   var to=http+"//"+MainPage()+"w3orddet.jsp?&JB=0&W4LKH=1&MSD="+msd+"&COLOR="+color+"&NEWPAGE=1&FULLWIN=1&PR800="+pr800+"&CALLCENTER=.6&FIRST=1&MKBL=<m:out expr='$$GETP^%W1PRM("MLZR")' />"
   return window.open(to,"","toolbar=no,location=0,scrollbars=1,directories=0,width="+wd+",height="+hg);
  </m:if>

  <m:if expr='$$MM^W4PRM'>
   var hrf=parent.location.href 
   PutHrf("HRF-S",hrf) 
   var prm="w3tomenu.OpenWin;"+msd
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CURREST",PRM) W 1' varName='PRM' varValue='prm' />
   var to="w4menu.jsp?JB="+GetJB()+"&MSD="+msd+"&FIRST=1"
   parent.location.replace(to)
   return
  </m:if>

  <m:if expr='$$TELEPHONE^W4PRM'>
   var to=http+"//"+MainPage()+"w3orddet.jsp?JB=0&W4LKH=1&MSD="+msd+"&COLOR="+color+"&NEWPAGE=1&FULLWIN=1&PR800="+pr800+"&CALLCENTER=.5&FIRST=1&MKBL=<m:out expr='$$GETP^%W1PRM("MLZR")' />&MMCC=<m:out expr='$$GETP^%W1PRM("MMCC")'/>&MSDR0=<m:out expr='$$GETP^%W1PRM("MSDR0")' />"
   return window.open(to,"","toolbar=no,location=0,scrollbars=1,directories=0,width="+wd+",height="+hg);
  </m:if>

  var online=<m:serverExec expr='W $$^W3ONLINE(MSD)' varName='MSD' varValue='msd' />
  if (online )
  {
   var to=http+"//"+MainPage()+"w3menu.jsp?JB="+GetJB()+"&MSD="+msd+"&COLOR="+color+"&NEWPAGE=1&FULLWIN=1&PR800="+pr800
   if (msl.length>0)
    { to=to+"&MSL="+msl }
   //alert("to="+to)
   return window.open(to,"","toolbar=no,location=0,scrollbars=1,directories=0,width="+wd+",height="+hg);
  }
  else
  {
   var to="w3hzmenu.jsp?MSD="+msd+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&NEWPAGE=1&FULLWIN=1&PR800="+pr800
   return window.open(to,"","toolbar=yes,location=1,scrollbars=1,directories=1,width="+wd+",height="+hg);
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














