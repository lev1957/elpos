function KbVrtShow()
{
 var prm="w4let.KbVrtShow;"
 var kbprm=<m:serverExec expr='W $$GETPRM^W4KBABC' varName='PRM' varValue='prm' />
 //alert("kbprm="+kbprm)
 var lng=ParseTxt(kbprm,";",1,1)
 if ( lng == "" ) lng="H"
 var caps=ParseTxt(kbprm,";",2,2)
 var top=ParseTxt(kbprm,";",3,3)
 var Id="kbid"+lng+caps
 var kb=GetId(Id)
 //alert("Id="+Id+" kb="+kb)
 if ( kb == null || kb == undefined ) return 
 var kbh=GetId("kbidH")
 var kbe1=GetId("kbidE1")
 var kbe0=GetId("kbidE0")
 if ( kbh !== null ) kbh.style.display="none"
 if ( kbe1!== null ) kbe1.style.display="none"
 if ( kbe0 !== null ) kbe0.style.display="none"
 
 kb.style.top=top 
 kb.style.display=""
}

function ClickLet(smb,prdig)
{
 if( typeof prdig == "undefined" ) prdig=""
 var el=previousFocusedElement
 //alert("el="+el+" el.id="+el.id+" smb="+smb+" prdig="+prdig)
 if ( el == null || el == undefined ) return
 if (el.tagName !== "INPUT" || el.type !== "text") return

 var startPos = el.selectionStart;
 var endPos = el.selectionEnd;
 var elv = el.value;
 elv = elv.substr(0, startPos) + elv.substr(endPos);
 el.value=elv


 if (prdig == '1' )
 {
  el.value=el.value+smb
  return
 } 
 el.value=el.value+String.fromCharCode(smb)
}

function DelLet()
{
 var el=previousFocusedElement
 if ( el == null || el == undefined ) return
 if (el.tagName !== "INPUT" || el.type !== "text") return
 var vl=el.value
 vl=vl.substr(0,vl.length-1)
 el.value=vl
}

var previousFocusedElement = null

function handleFocus(event) {
  const currentFocusedElement = event.target;

  previousFocusedElement = currentFocusedElement;
}

var tabind=0

function ClickTab()
{
 var selector
 maxtab=99
 var actel=previousFocusedElement

 if ( actel !== null )
 {
  //alert("actel.id="+actel.id+" tabi="+actel.tabIndex )
  if ( actel.tabIndex >= 0 ) tabind=actel.tabIndex
 }

 if ( tabind == 0 )
 {
   var fltr=GetId("filter")
   if ( fltr !== null ) fltr.click()
 }

 while ( tabind < maxtab ) {
  tabind=tabind+1
  //alert("tabind="+tabind)
  selector = '[tabindex="' + tabind + '"]';
  var el = document.querySelector(selector);
  if ( el !== null )
  {
   if (el.tagName === "INPUT" && el.type === "text") 
   {
    el.focus()
    return
   } 
  }
 }
}

function ClearInputText()
{
 var el=previousFocusedElement
 if ( el == null || el == undefined ) return
 if ( el.tagName !== "INPUT" || el.type !== "text") return
 el.value=""
}

function ToEnglish(reg)
{
 var prm="" 
 var a=<m:serverExec expr='D ^W4SETENG W 1' varName='PRM' varValue='prm' />
 KbVrtShow()
}

function ToHebrew()
{
 var prm=""
 var a=<m:serverExec expr='D KILL^%W1PRM("ABCLNG"),KILL^%W1PRM("ABCCAPS") W 1' varName='PRM' varValue='prm' />
 KbVrtShow()
}

function Caps()
{
 var prm="w4let.CapsLock"
 var a=<m:serverExec expr='N CAPS S CAPS=+$$GET^%W1PRM("ABCCAPS") D PUT^%W1PRM("ABCCAPS",1-CAPS) W 1' varName='PRM' varValue='prm' />
 KbVrtShow()
}



