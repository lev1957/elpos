
function DatDisable(DatId)
    {
      document.getElementById(DatId+"IDdd").disabled=true;
      document.getElementById(DatId+"IDmm").disabled=true;
      document.getElementById(DatId+"IDyy").disabled=true;
    }

function DatEnable(DatId)
    {
      document.getElementById(DatId+"IDdd").disabled=false;
      document.getElementById(DatId+"IDmm").disabled=false;
      document.getElementById(DatId+"IDyy").disabled=false;
    }


function Dat(DatId)
    {
      var dt=document.getElementById(DatId+"IDdd").value;
      dt=dt+"."+document.getElementById(DatId+"IDmm").value;
      dt=dt+"."+document.getElementById(DatId+"IDyy").value;
      return dt;
    }

function Dt(DatId)
{
 var dat=Dat(DatId)
 return <m:serverExec expr="W $$^%L1DC(DAT,3)" varName="DAT" varValue="dat" />
}

function DatVld(DatId)
    {
      if (!VldDD(DatId+"IDdd")) { return false;}
      if (!VldMM(DatId+"IDmm")) { return false;}
      if (!VldYY(DatId+"IDyy")) { return false;}

      return true;
    }


function ColorControl(sh,tbid,aid)
{
 if (tbid===undefined) return;
 if (tb==="") return;
 var tb=document.getElementById(tbid)
 if ( tb=== null) return;
 var i,j,ido;
 ido=null;
 if (tbwas===undefined) tbwas="";
 if (tbcur===undefined) tbcur=0;
 //else
 // {  var ido=document.getElementById(aid+tbcur) }

 //alert("aid="+aid+"  sh="+sh+" tblen="+tb.rows.length)
 //if ( ido !==null )
 //  {
 //    BgColor(ido,BGDEF)
 //    ido.style.color=FRDEF;
 //  }
 //tbcur=sh;
 for (i=1; i< tb.rows.length; i++)
 {
  var ida=document.getElementById(aid+i)
  
  if (ida !==null)
   {
   //alert("i="+i)
    if (+i==+sh) 
     {
      BgColor(ida,BGCUR)
      //alert("bgcur="+BGCUR)
      ida.style.color=FRCUR;
      tbcur=sh;
      tbwas=tbwas+sh+"~"
      return;  
     }
    else if (tbwas.search("~"+i+"~")>-1)
     {
       BgColor(ida,BGDEF)

       if (aid=="att") {ida.style.color=FRDEF;}
       else {ida.style.color=FRWAS;}
       return; 
     }
    else
     {
       BgColor(ida,BGDEF)

       ida.style.color=FRDEF;
     }
   }  
 }
}

function ColorOver(sh,aid)
{
 if (tbwas===undefined) tbwas="";
 if (tbcur===undefined) tbcur=0;
  var ida=document.getElementById(aid+sh)
  //alert("ColorOver: sh="+sh+"  tbcur="+tbcur)
  if (ida !==null)
   {
    if (+sh==+tbcur)
     { BgColor(ida,BGCUR);
       ida.style.color=FROVERCUR;return;
     }

    BgColor(ida,BGOVER)

    if (tbwas !== undefined && tbwas !== null )
     {
      if (tbwas.search("~"+sh+"~")>-1)
       {
         if (aid=="att") {ida.style.color=FROVER;}
         else {ida.style.color=FRWAS;}
         return;
       }
     }
    ida.style.color=FROVER;
    return;
   }
}

function ColorOut(sh,aid)
{
 if (tbwas===undefined) tbwas="";
 if (tbcur===undefined) tbcur=0;
  var ida=document.getElementById(aid+sh)
  //alert("ColorOut: sh="+sh+"  tbcur="+tbcur)
  if (ida !==null)
   {
    if (+sh==+tbcur)
     {BgColor(ida,BGCUR);
      ida.style.color=FRCUR;return; }

    BgColor(ida,BGDEF)

    if (tbwas.search("~"+sh+"~")>-1)
     {
       if (aid=="att") {ida.style.color=FRDEF;}
       else {ida.style.color=FRWAS;}
       return;
     }

    ida.style.color=FRDEF;
    return;
   }
}


function BgColor(ida,BGC)
{
  //alert("BGC="+BGC)
  if ( BGC.indexOf('url(')>-1)
    { ida.style.backgroundColor="";
      ida.style.backgroundImage=BGC;return;
    }
  else
    { ida.style.backgroundImage="";
      ida.style.backgroundColor=BGC;return;
    }
}


function Clear(txt)
 { var i,txt1,smb;
   txt1=""
   for (i=0; i<txt.length; i++)
   {
    smb=txt.charCodeAt(i)
    if (smb>31 && smb < 127 || smb>1000 )
     {txt1=txt1+txt.substr(i,1)}
   }
   return txt1
 }

function GetScrollY(wnd)
{
 if (navigator.appName == "Microsoft Internet Explorer")
 { return wnd.document.body.scrollTop;}
 else
 { return wnd.pageYOffset;}
}

function NumberOnly(ev,id)
{
 var kc=ev.keyCode
 var tx=document.getElementById(id)
 var txv=tx.value
 txv=txv.substr(0,txv.length-1)
 
 if (kc>47 && kc<58) 
 {
 txv=txv+String.fromCharCode(kc)
  }
 //alert(txv)
 tx.value=txv
}


