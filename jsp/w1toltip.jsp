<div id="dhtmltooltip"></div>

<script type="text/javascript">

/***********************************************
 * * Cool DHTML tooltip script-   Dynamic Drive DHTML code library (www.dynamicdrive.com)
 * * This notice MUST stay intact for legal use
 * * Visit Dynamic Drive at http://www.dynamicdrive.com/ for full source code
 * ***********************************************/

var offsetxpoint=<m:out expr='+$G(%ARG("OFFSETXPOINT"),-220)' />
var offsetypoint=<m:out expr='+$G(%ARG("OFFSETYPOINT"),15)' />

var ie=document.all;
var ns6=document.getElementById && !document.all;
var enabletip=false;
var movetip=true

if (ie||ns6)
 {var tipobj=document.all? document.all["dhtmltooltip"] : document.getElementById? document.getElementById("dhtmltooltip") : "";}


function ietruebody()
 {
  return (document.compatMode && document.compatMode!="BackCompat")? document.documentElement : document.body
 }


function ddrivetip(thetext, thecolor,thewidth,thebordercolor)
 {
  if (ns6||ie)
   {
    var a=-1
    if (typeof thewidth!="undefined")
      { tipobj.style.width=thewidth+"px"}
    var a=-2
    if (typeof thecolor!="undefined" && thecolor!="")
      { tipobj.style.backgroundColor=thecolor }
    var a=0
    if (typeof thebordercolor!="undefined" && thebordercolor!="")
      { tipobj.style.borderColor=thebordercolor }
    if (typeof thecolor=="undefined" || thecolor =="")
      { tipobj.style.backgroundColor="lightyellow" }
    tipobj.style.textAlign="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />"
    tipobj.style.color="black"
    tipobj.style.fontSize="11pt"
    var a=1
    //alert("thetext="+thetext+" tipobj="+tipobj.id)
    tipobj.innerHTML=thetext
    enabletip=true
    return false
    
   }
 }


function positiontip(e)
 {
  if (enabletip)
   {
    var curX=(ns6)?e.pageX : event.clientX+ietruebody().scrollLeft;
    var curY=(ns6)?e.pageY : event.clientY+ietruebody().scrollTop;

    //Find out how close the mouse is to the corner of the window
    var rightedge=ie&&!window.opera? ietruebody().clientWidth-event.clientX-offsetxpoint : window.innerWidth-e.clientX-offsetxpoint-20
    var bottomedge=ie&&!window.opera? ietruebody().clientHeight-event.clientY-offsetypoint : window.innerHeight-e.clientY-offsetypoint-10

    var leftedge=(offsetxpoint<0)? offsetxpoint*(-1) : -1000

    //if the horizontal distance isn't enough to accomodate the width of the context menu
    if (rightedge<tipobj.offsetWidth)

    //move the horizontal position of the menu to the left by it's width
      {tipobj.style.left=ie? ietruebody().scrollLeft+event.clientX-tipobj.offsetWidth+"px" : window.pageXOffset+e.clientX-tipobj.offsetWidth+"px" }
    else if (curX<leftedge)
     { tipobj.style.left="5px";}
    else
    //position the horizontal position of the menu where the mouse is positioned
     { tipobj.style.left=curX+offsetxpoint+"px"}

    //same concept with the vertical position
    if (bottomedge<tipobj.offsetHeight)
     { tipobj.style.top=ie? ietruebody().scrollTop+event.clientY-tipobj.offsetHeight-offsetypoint+"px" : window.pageYOffset+e.clientY-tipobj.offsetHeight-offsetypoint+"px" }
    else
     { tipobj.style.top=curY+offsetypoint+"px" }

     tipobj.style.visibility="visible"
     //enabletip=false
   }
 }


function hideddrivetip()
 {
  if (ns6||ie)
   {
    enabletip=false
    tipobj.style.visibility="hidden"
    tipobj.style.left="-1000px"
    tipobj.style.backgroundColor=''
    tipobj.style.width=''
   }
 }

//alert("nomovetip="+(typeof nomovetip))
if (typeof nomovetip==="undefined")
 {document.onmousemove=positiontip}

</script>




