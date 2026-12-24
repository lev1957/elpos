function SoadEl()
{
  var winhd=parent.hd
  if ( winhd == undefined || winhd == null ) winhd=parent.parent.hd
  if ( winhd == undefined || winhd == null ) return null
  //alert("winhd="+winhd.location.href)
  var el= GetId("soadid",winhd)  
  //alert("el="+el)
  return el
}

function GetSoadHd()
{
  var sdel=SoadEl()
  if (sdel==undefined || sdel == null) return "";
  var sdvl=sdel.innerHTML
  if ( sdvl.indexOf("\>")>-1) sdvl=ParseTxt(sdvl,">",2,2)
  if ( sdvl.indexOf("\<")>-1) sdvl=ParseTxt(sdvl,"<",1,1)
  return sdvl 
}

var shsd=0

function Soadim(Prm)
{
 //alert("Soadim")
 if ( typeof Prm == 'undefined' ) Prm=""
 noIfrHide=0;

 var fr=document.getElementById("ifr")

 <m:if expr='+$$GRITVW^W4PRM'>
 var pord=parent.parent.ord
 if ( pord !== null && pord !== undefined )pord=parent.parent.parent.ord
 if ( pord !== null && pord !== undefined )
 {
  fr=GetId("ifr",pord)
 }
 </m:if>


 var to="w4kb.jsp?JB=<m:out expr='$G(JB)' />&HEAD=SOADIM&MAXL=4&VL="+GetSoadHd()
 if ( TabletValue() == "1") to=to+"&WIDTH=85"
 if (Prm == "MV" ) { to = to + "&MV=1" }

 if ( fr == null ) 
 {
   shsd=shsd+1
   //alert("shsd="+shsd)
   if ( shsd <3 ) { Soadim() ; return }
 }

 fr.src=to

 fr.style.left="30%"
 <m:if expr='$$W^W6ARG'>
 fr.style.left="18%"
 </m:if>

 fr.style.width="<m:out expr='$$^W4KF(420,1)'/>px"
 var b=navigator.appName;
 fr.style.height="<m:out expr='$$^W4KF(520,1)'/>px"
 fr.style.top="10%"

 if ( TabletValue() == '1' )
 { 
  fr.style.top=0
  fr.style.height="560px"
  fr.style.width="40%"
 }
 
 if ( +TabletValue() == 2 )
 { 
 <m:if expr='+$$GRITVW^W4PRM'>
  fr.style.left="6%"
 </m:if>
  fr.style.top="8%"
  fr.style.height="1400px"
  fr.style.width="550px"
 }

 if ( !Tablet() ) 
 {
 <m:if expr='+$$GRITVW^W4PRM&$$1024^W4WDSCR'>
  fr.style.top=20+GetScrollY(pord)
  fr.style.height="85%"
  fr.style.left="17%"
  fr.style.width="65%"
 </m:if>

 <m:if expr='+$$GRITVW^W4PRM&(+$$1024^W4WDSCR=0)'>
  fr.style.top=90+GetScrollY(pord)
  fr.style.left="21%"
  fr.style.width="60%"
  fr.style.height="85%"
 </m:if>
 }

 <m:if expr='$$^W4SMALL' >
  fr.style.left="0"
  fr.style.width="100%"
  fr.style.height="100%"
  fr.style.top="0"
  //self.scrollTo(0,0)
 </m:if>

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

 var itcd=GetId("itemcode",parent.bot)
 if ( itcd !== null && itcd !== undefined )
 {
   itcd.style.visibility="hidden"
 }

}





