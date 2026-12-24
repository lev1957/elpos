
var divbrdvis=false 
var divbrdmove=false 
var divbrdoffsetx=0
var divbrdoffsety=0
var curcellleft=0
var curcelltop=0

var smY=0
function MouseDown(el,line,ev)
{
  if ( el == null || el == undefined ) return
  var tbl=getScrollableParent(el)
  if (tbl) { smY=tbl.scrollTop
   //console.log("tbl.id="+tbl.id+" smY="+smY)
}

  HideDivBrd()

  setCookie("OLDCRD"+GetJB(),line,1)

  var divbrd=GetId("divbrd")

  el.style.backgroundColor="yellow"
  //alert("el="+el)

  curcellleft=el.offsetParent.offsetLeft+el.offsetLeft
  divbrd.style.left=curcellleft+"px"
  curcelltop=el.offsetParent.offsetTop+el.offsetTop-smY

  divbrd.style.top=curcelltop+"px"

  divbrd.style.width=(el.offsetWidth-3)+"px"
  divbrd.style.height=(el.offsetHeight-3)+"px"
  divbrd.style.height=(el.offsetHeight-3)+"px"
  divbrd.style.zIndex=10

  divbrd.style.visibility="visible"

  divbrdvis=true
  if ( typeof ev !== 'undefined' )
  {
    divbrdoffsetx=ev.clientX-curcellleft
    if ( divbrdoffsetx <0 ) divbrdoffsetx=-divbrdoffsetx
    divbrdoffsety=curcelltop-(ev.clientY+GetScrollY())
    if ( divbrdoffsety <0 ) divbrdoffsety=-divbrdoffsety
  }
  
  return false
}


function MouseMove(ev,tblid)
{
 if ( !divbrdvis) return
 var tbl=GetId(tblid)
 if ( tbl == undefined || tbl == null ) return

 divbrdmove=true
 var divbrd=GetId("divbrd")
 var Left=ev.clientX-divbrdoffsetx
 var evcY=ev.clientY
 var Top=evcY+GetScrollY()-divbrdoffsety
 var IHg=InnerHeight(self)
 var divHg=divbrd.offsetHeight
 var MaxHeight=tbl.offsetTop+tbl.offsetHeight
 var Bottom=evcY + divHg - divbrdoffsety

 if ( GetScrollY() > 30 && evcY -divbrdoffsety < 50 && Top < curcelltop )
 {
   self.scrollBy(1,-240)
 }

 if ( IHg - Bottom < 50 && Top > curcelltop )
 {
  if ( Bottom+GetScrollY() < ( MaxHeight + 100 ) )  self.scrollBy(1,240)
 }

 //alert("Left="+Left+"  Top="+Top)
 divbrd.style.left=Left+"px"
 divbrd.style.top=Top+"px"
}

function HideDivBrd()
{
 var divbrd=GetId("divbrd")
 divbrd.style.visibility="hidden"
 divbrdvis=false
 divbrdmove=false
 divbrdoffsetx=0
 divbrdoffsety=0

 setCookie("OLDCRD"+GetJB(),"",0)
}

function MouseUp(ev,TblId)
{
 if ( !divbrdvis) return
 var Tbl=GetId(TblId)
 if ( Tbl == undefined || Tbl == null ) return
 //console.log("MouseUp-smY="+smY)

 var divbrd=GetId("divbrd")
 var y=divbrd.offsetParent.offsetTop+divbrd.offsetTop+5+smY
 var x=divbrd.offsetParent.offsetLeft+divbrd.offsetLeft+divbrd.offsetWidth-5

 var i,cell,cellY,cell1,cellY1

 var mi=0

 for (i=1; i<Tbl.rows.length-1 ; i++)
 {
  cell=Tbl.rows[i].cells[0]
  if ( cell == undefined || cell == null ) { break }
  cellY=cell.offsetParent.offsetTop+cell.offsetTop
  cell1=Tbl.rows[i+1].cells[0]
  if ( cell1 == undefined || cell1 == null ) { break}
  cellY1=cell1.offsetParent.offsetTop+cell1.offsetTop
  if ( y > cellY && y <= cellY1 ) { mi=i; break }
 }

 if ( y > cellY1 ) mi=Tbl.rows.length-1

 if ( mi == 0 ) { HideDivBrd(); return }

 if (!divbrdmove)
 {
   divbrdvis=false
   return
 }
 setCookie("scrT"+GetJB(),smY,1)
 SwapLineAction(mi)

 HideDivBrd()

}

function getScrollableParent(element) {
    while (element) {
        let overflowY = window.getComputedStyle(element).overflowY;
        let overflowX = window.getComputedStyle(element).overflowX;
        
        if ((overflowY === "scroll" || overflowY === "auto") && element.scrollHeight > element.clientHeight) {
            return element;
        }
        if ((overflowX === "scroll" || overflowX === "auto") && element.scrollWidth > element.clientWidth) {
            return element;
        }

        element = element.parentElement;
    }
    return null;
}

