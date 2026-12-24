<!-- -------------------- w3kaka21.jsp ---------------- -->
<html>
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W3CSS,^W4CSS'  />

<script>

<%@ include file="w1prcg.jsp" %>


function ShowVirtKB(el,typ,len )
{
 //alert( "ShowVirtKB. el.id="+el.id+" typ="+typ+" len="+len)

 if ( typeof typ == 'undefined' ) typ="H"
 if ( typeof len == 'undefined' ) len=99

 var typkb=typ
 if ( typ == 'H') typkb=""
 if ( typ == 'E' )
 {
  if ( len < 16 ) typkb="N"
  else typkb="E"
 }

 if ( el ==null || el == undefined ) return

 el.style.backgroundColor="lightyellow"
 if ( typkb !== "N" )
 {
  el.focus()
  if ( typkb == "E" )
  {
   el.setSelectionRange(el.value,0,0)
  }
  if ( typkb == "" )
  {
   el.setSelectionRange(el.value.length,el.value.length);
  }
 }

 var elid=el.id
 if ( elid == null || elid == undefined )  return
 var Left=el.offsetParent.offsetLeft+30
 Left=Left+"px"
 var Top=VirtTopKB(el)

 Top=Top+"px"
 var to="w4abcn.jsp?JB="+GetJB()+"&SCRN=&PARENTID="+elid+"&TYPKB="+typkb+"&FIRST=1"

 if ( typkb == 'N' ) 
 {
  setCookie("ABCSEL"+GetJB(),1,1)
 }

 //alert("CallIfr.Left="+Left+"  Top="+Top )
 
 CallIfr(to,"ifr",self,10,"750px","240px",Left,Top)

} 

function VirtTopKB(el)
{
 /*  
 if ( true )
 {
  var Top=el.getBoundingClientRect().top
  if ( Top < 0.4*InnerHeight() ) return "50%"
  return "0%"
 }
*/

 //var ParentTop=el.offsetParent.offsetTop
 var ElTop=el.offsetTop
 var ScrollY=GetScrollY()
 var ParentTop=el.getBoundingClientRect().top
 var InHeight=InnerHeight()

 //alert("  ParentTop="+ParentTop+" ElTop="+ElTop+"  ScrollY="+ScrollY +" InHeight="+InHeight )

 var Top=ElTop+50+ParentTop

 if ( Top+ ScrollY > InHeight )
 {
  //alert("MaxTop="+Top)
  Top=ParentTop - 250
 }

 return Top
}

function OnKeyDown(ev,el)
{
  var kc=ev.keyCode
  if ( kc == 9 )
  {
   var arr=document.getElementsByTagName("input")
   for ( var i=0 ; i<arr.length ; i++ )
   {
     if ( arr[i] == el )
     {
       arr[i+1].focus() 
       return
     }
   }
   return 
  }

  el.value=el.value+String.fromCharCode(kc)
}

function OnLoad(obj,proc)
{
 /*
  if ( typeof obj == 'undefined' ) obj=""
  if ( obj =="" ) obj=document.body

  if ( typeof proc == 'undefined' ) proc=""

  obj.addEventListener('click',function(e) {
     ShowVirtKB(e.target,"H")
  });

 var el=GetId("a1")
 el.focus()

 el.dispatchEvent(new KeyboardEvent("keydown", {
    keyCode: 69, // example values.
    which: 69
 }));

 el.dispatchEvent(new KeyboardEvent("keydown", {
    keyCode: 9, // example values.
    which: 9
 }));
*/
 var i
 for ( i=1 ; i < 100 ; i++ )
 {
   var prm=i+";aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
   //alert("I="+i)
   var a=<m:serverExec expr='S I=$P(PRM,";"),^AAA(I)=PRM W I' varName='PRM' varValue='prm' />
   //alert("A="+a)
 }
 //alert("done") 
}
</script>
</head>

<body onLoad="OnLoad()" >
<input id="a1" type="text" inputmode="text" onKeyDown="OnKeyDown(event,this)" onChange="alert(this.value)" >
<input id="a2" type="text">
<input id="a2" type="radio">
<textarea>gasdfgsa</textarea>
<select> 
 <option value="s1">1</option>
 <option value="s2">2</option>
 <option value="s3">3</option>
</select>

<select> 
 <option value="s1">1</option>
 <option value="s2">2</option>
 <option value="s3">3</option>
</select>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>


