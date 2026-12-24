function msgaOK()
{
 var prm=""
 if ( typeof MsgaOK == 'function' )
 {
  MsgaOK()
 }

 msgaClose()
} 

function msgaCancel()
{
 var prm=""
 if ( typeof MsgaCancel == 'function' )
 {
  MsgaCancel()
 }
 msgaClose()
}

function msgaClose()
{
 <m:if expr='$L($G(%ARG("CLOSE")))' >
  eval('<m:out expr='%ARG("CLOSE")' />')
 </m:if>

 if ( typeof MsgaClose == 'function' )
 {
  MsgaClose()
 }

 document.getElementById('msgaDiv').style.display='none'
}

function msgaShow(Txt,Prm,wd,hg,left,top,win)
{
 MsgA(Txt,Prm) 
 return

 if ( typeof wd == "undefined" ) wd=450 ;
 if ( typeof hg == "undefined" ) hg=270
 if ( typeof win == "undefined" ) win=self

 var iwd=InnerWidth(win)
 var ihg=InnerHeight(win)

 wd=wd+""; hg=hg+""

 if ( wd.indexOf("%") > -1 ) 
 {
   if ( wd == "100%" ) wd="99%"
   wd=Math.round(iwd*ParseTxt(wd,"%",1,1)*.01)
 }

 if ( hg.indexOf("%") > -1 ) 
 {
   if ( hg == "100%" ) hg="99%"
   hg=Math.round(ihg*ParseTxt(hg,"%",1,1)*.01)
 }

 if ( typeof left == 'undefined' )
 {
   left=(iwd-(+wd))/2
 } 

 var left1 
 if (typeof left == 'undefined' ) left=""
 left1=left+""
 if ( left1.indexOf("%") > -1 ) 
 {
   left1=Math.round(iwd*ParseTxt(left,"%",1,1)*.01)
 }
 if (left == '' )
 {
  left=+((iwd-(+wd))/2)+GetScrollX(win)
 }
 else { left=+parseInt(left1)+GetScrollX(win) }

 var top1 
 if (typeof top == 'undefined' ) top=""
 top1=top+""

 if ( top1.indexOf("%") > -1 ) 
 {
   top1=Math.round(ihg*ParseTxt(top,"%",1,1)*.01)
 }

 if (top == '' )
 {
  top=+((ihg-(+hg))/2)*.7+GetScrollY(win)
 }
 else { top=+parseInt(top1)+GetScrollY(win) }

 //alert("iwd="+iwd+" ihg="+ihg+" left="+left+" top="+top+" top1="+top1)

 var el=GetId('msgaDiv')
 if ( el == null || el == undefined ) return

 var elcn=GetId('msgaDivCn')
 if ( elcn == null || elcn == undefined ) return

 elcn.style.width=wd
 elcn.style.height=hg
 elcn.style.top=top

 el.style.top=0
 el.style.left=0
 
 ;
 var eltx=GetId('msgaText')
 if ( eltx !== null && eltx !== undefined ) 
 {
   eltx.innerHTML=Txt4Msg(Txt,Prm)
 }
 el.style.display='block'
}



