function OnClickTbl(cd,tbnm,trpref,chpref)
{
 var hrefp=parent.location.href
 if ( hrefp.indexOf("w3mhpsha.jsp")>-1 && GetVl("mhp",parent) == "" )
 {
   document.getElementById(chpref+cd).checked=false
   MsgA("TYPEPRICELISTNUMBER")
   GetId("mhp",parent).focus()
   return
 }

 var BaseColor="white"
 var ch=document.getElementById(chpref+cd)
 //alert("ch="+ch)
 if (ch===null || ch===undefined) return ;
 var tb=document.getElementById(tbnm)
 var row=GetTblRowInd(cd,tbnm,trpref) ;
 //alert("row="+row)
 if (row <0 ) return;

 setTimeout(function() {
  if (ch.checked)
  {
    tb.rows[row].style.backgroundColor="yellow"
  }
  else
  {
    tb.rows[row].style.backgroundColor="white" //BaseColor
  }
 },200);
}

function GetTblRowInd(cd,tbnm,trpref)  // 905
{
 var tb=document.getElementById(tbnm)
 var tbr;
 var rowind=-1

 if (tb===null || tb===undefined) return rowind;

 var trcd=document.getElementById(trpref+cd)
 if (trcd ===null || trcd===undefined) return rowind;
 rowind=trcd.rowIndex;
 return rowind;
}

function GetCdI(i,tbnm,nomcell)
{
 var tb=document.getElementById(tbnm)
 if (tb== null || tb== undefined) return "";
 var tbri=tb.rows[i]
 if (tbri== null || tbri== undefined) return "";
 if (typeof nomcell=="undefined") nomcell=0;
 var cd0=tbri.cells[nomcell]
 if (cd0== null || cd0== undefined) return "";
 cd=cd0.innerHTML
 return cd.replace(/&nbsp;/g,"")
}

function Swap(i, j, tableID)
{
 var oTable = document.getElementById(tableID);
 var trs = oTable.tBodies[0].getElementsByTagName("tr");

 if (i >= 0 && j >= 0 && i < trs.length && j < trs.length)
  {
   if (i == j+1)
    {
     oTable.tBodies[0].insertBefore(trs[i], trs[j]);
    }
   else if (j == i+1)
    {
     oTable.tBodies[0].insertBefore(trs[j], trs[i]);
    }
   else
    {
     var tmpNode = oTable.tBodies[0].replaceChild(trs[i], trs[j]);
   
     if (typeof(trs[i]) != "undefined")
       {
         oTable.tBodies[0].insertBefore(tmpNode, trs[i]);
       }
     else
       {
        oTable.appendChild(tmpNode);
       }
     }
   }

  else
    {alert("Invalid Values!");}
}

function FillChkTb(tb,vl,beg)
{ 
  if ( typeof beg == "undefined" ) beg="chprt"
  var i,Id,n,chkel
  for ( i=1 ; i < tb.rows.length ; i++ )
  {
    n=tb.rows[i].cells[0].id
    n=n.substr(2)
    //alert("n="+n)
    Id=beg+n
    chkel=GetId(Id)
    if ( chkel !== null && chkel !== undefined )
    {
     chkel.checked=vl
    }
  } 
}

function ClickChkTbl(el,tbid,chkid)
{
  if ( typeof tbid == 'undefined' ) tbid='TblPrt'
  if ( typeof chkid == 'undefined' ) chkid='chprt'
  var tb=GetId(tbid)
  //alert("tb="+tb)
  if ( tb == null || tb == undefined ) return 

  if ( el.checked ) { FillChkTb(tb,true,chkid) }
  else { FillChkTb(tb,false,chkid) }
}




