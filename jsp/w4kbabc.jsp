function VRTKbVis(pos)
{
  if ( pos== 'BOT' )
  {
    GetId("vrtkbvis").style.top=<m:out expr='$$TOPDNKBVIS^W4KBABC' />
  }
  else {
   GetId("vrtkbvis").style.top=<m:out expr='$$TOPUPKBVIS^W4KBABC' /> 
  }
  GetId("vrtkbvis").style.display=""
}

function VRTHide()
{
 var prm="w4kbabc.vrtHide;"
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
 
 var computedStyle = window.getComputedStyle(kb);
 var disp = computedStyle.getPropertyValue("display");
 //alert("disp="+disp)
 if ( disp == "block" ) kb.style.display="none"
 else (kb.style.display="block" )
} 

function KbVrtShow()
{
 var prm="w4kbabc.KbVrtShow;"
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

 if ( +top < 200 ) 
{
  VRTKbVis('BOT')
 }
 else VRTKbVis('TOP')
}

function VRTInput(el)
{
 var event = new Event('input');
 el.dispatchEvent(event); 
}

function ClickLet(smb,prdig)
{
 if( typeof prdig == "undefined" ) prdig=""
 var el=previousFocusedElement

 //alert("el="+el+" el.id="+el.id+" smb="+smb+" prdig="+prdig)
 if ( el == null || el == undefined ) return
 if ( el.type !== "text" && el.type !=="textarea" ) return

 var startPos = el.selectionStart;
 var endPos = el.selectionEnd;
 var elv = el.value;
 
 elv = elv.substr(0, startPos) + elv.substr(endPos);
 el.value=elv

 if (prdig == '1' )
 {
  el.value=el.value+smb
  VRTInput(el)
  return
 } 
 var smb1=String.fromCharCode(smb)
 //alert("smb="+smb+" smb1="+smb1)
 el.value=el.value+smb1
 VRTInput(el)
}

function DelLet()
{
 var el=previousFocusedElement
 if ( el == null || el == undefined ) return
 if (el.tagName !== "INPUT" || (el.type !== "text" && el.type !== "textarea" ) ) return
 var vl=el.value
 vl=vl.substr(0,vl.length-1)
 el.value=vl
 VRTInput(el)
}

var previousFocusedElement = null

function handleFocus(event)
{
  var el=event.target 
  var prev=previousFocusedElement
  var hrf=self.location.href
  //alert("el.id="+el.id + "el.type="+el.type )

  previousFocusedElement = el
  if ( el !== null && el !== undefined )
  {
   var wintop=window.top
   wintop["lastabcwin"]=el.ownerDocument.defaultView
   wintop["lastabcel"]=el.id
  }

  if ( prev !== null )
  {
   if ( el !== prev )
   {
     var event = new Event('change');
     prev.dispatchEvent(event) ;

    if ( hrf.indexOf('w3orddet.jsp') > -1 && prev.id == 'CITY' && (GetVl('STREET') !=="") ) LoadBt('1')
    if ( hrf.indexOf('w3orddet.jsp') > -1 && prev.id == 'STREET') LoadBt('1')
   }
  }

 if (el.tagName == 'INPUT' && ( el.type == 'text' || el.type == 'textarea' ) )
 { el.style.backgroundColor="lightyellow" }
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
   if (el.tagName === "INPUT" && (el.type == "text" || el.type== "textarea" ) ) 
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
 if ( el.tagName !== "INPUT" || ( el.type !== "text" && el.type !== "textarea") ) return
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
 var prm="w4kbabc.CapsLock"
 var a=<m:serverExec expr='N CAPS S CAPS=+$$GET^%W1PRM("ABCCAPS") D PUT^%W1PRM("ABCCAPS",1-CAPS) W 1' varName='PRM' varValue='prm' />
 KbVrtShow()
}

function VRTUpDn()
{
 var prm=""
 var pos=<m:serverExec expr='W +$$TOP^W4KBABC' varName='PRM' varValue='prm' /> 

 if ( typeof pos == 'undefined' ) pos='0'
 if ( +pos < 200 )
 {
   var prm=""
   var a=<m:serverExec expr='D SETTOP^W4KBABC($$TOPDN^W4KBABC) D SETTOPVIS^W4KBABC($$TOPDNKBVIS^W4KBABC) W 1' varName='PRM' varValue='prm' />
   KbVrtShow()
   return
 }

 var prm=""
 var a=<m:serverExec expr='D SETTOP^W4KBABC($$TOPUP^W4KBABC) D SETTOPVIS^W4KBABC($$TOPDNKBVIS^W4KBABC) W 1' varName='PRM' varValue='prm' />
 
 KbVrtShow()
 return
}




