<html>
<!-- ----------- w4cmnt.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4CMNT" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procord.jsp" %>
<%@ include file="w4addmenu.jsp" %>

function HiddenMe()
{
  if ( WindowWasOpened() )
  {
   CloseIfrWindow("ifrtsf")
   return
  }
  HiddenMe1()
}

function HiddenMe1()
{
  var el=parent.document.getElementById("ifrcmnt")
  if ( el == null || el == undefined ) return

  el.style.visibility='hidden'
}

function WhatToDo(prm)
{
 setCookie("CDCMNT"+GetJB(),prm,1)
 var hrf=HrefWithoutFirst(self)
 hrf=hrf+"&ADDCHN=1"
 self.location.replace(hrf)
}

function Cnc(a)
{
 var hrf=parent.parent.location.href
 //alert("hrf="+hrf) 
 if ( hrf.indexOf("w4menu.jsp") >-1)
 {
  ReviewW4Menu(parent.parent)
  return
 }

 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&ADDCHN")
 hrf=hrf+"&FIRST=1"
 self.location.replace(hrf)
}

function ClickMenu(vl,cdnm)
{
  var prm="w4cmnt.ClickMenu;"+vl+"::"+cdnm
  //alert("prm="+prm)
  //alert("UR1="+Ur())
  var a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) S A=$$SBM^W4SCASK(PRM) W +$$GET^W4TMPANS("ADDCHN","COMMENTEXIST")' varName='PRM' varValue='prm' />
  a=Trim(a)

  //alert("UR2="+Ur()+"  a="+a )
  var cdcmnt=getCookie("CDCMNT"+GetJB())
  setCookie("CDCMNT"+GetJB(),"",0)
  //alert("cdcmnt="+cdcmnt)
  if (cdcmnt !== null && cdcmnt !== undefined )  
  {
   if ( a== '1' ) // -- ChangeComment
   { 
    ClickCmnt(cdcmnt)
    return
   }

   prm="w4cmnt.ClickMenu;"+cdcmnt
   //alert("prm="+prm)
   a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) W $$ADD^W4ADDCHN(PRM)' varName='PRM' varValue='prm' />
   a=Trim(a)  
   //alert("UR3="+Ur()+" a="+a )
   if ( a== 9 )
   {
    var hrf=HrefWithoutFirst(parent)
    hrf=HrefWithoutPrmS(hrf,"&BACK")
    parent.location.replace(hrf)
    return
   }

   Vozvr(a)
  }
}

function ClickCmnt(cdcmnt) // --- from W4CMNT ( Click on comment )
{
  //alert("w4cmnt: ClickCmnt: cdcmnt="+cdcmnt)
  var a=<m:serverExec expr='W $$SBM^W4CMNT(CDCMNT)' varName='CDCMNT' varValue='cdcmnt' />
  //alert("ClickCmnt.a="+a) 
  Vozvr(a)
} 

function Vozvr(a)
{ 
  //alert("w4cmnt.Vozvr : Vozvr:a="+a)
  var jb=JB()
  var small=Small()
  var smallord=SmallOrd()

  DelNoEd()

  if ( +a<2 ) // -- Back to items level
  {
   //alert("w4cmnt.Vozvr.WindowWasOpened="+WindowWasOpened())

   if ( WindowWasOpened() )
   {
    var hrf=parent.parent.location.href
    if ( hrf.indexOf("w4menu.jsp") >-1)
    {
     ReviewW4Menu(parent.parent)
     return
    }

    CloseIfrWindow("ifrtsf")
    parentwnd=parent
    parentwnd.OrdReload() 
    parentwnd.BotReload() 
    return
   }

   var pord =POrd()
   if ( small ) pord=parent.parent.tfr

   //alert("pord.href="+pord.location.href)

   if ( !smallord && small) { BackHref("HRFO",pord) }
 
   if ( smallord || !small)
   {
    if ( pord !== null && pord !== undefined )
    {
     var to=OrdJsp()
     pord.location.replace(to)
    }
   }

   var ur=Ur()
   //alert("Vozvr1:ur="+ur)
   win=parent

   <m:if expr='+$$GRITVW^W4PRM'>
   if ( ur < 3 )
   {
    if ( !BackHref("TOOLD",parent.parent) )
    { BackHref("HRFTFR",parent) }

    //alert("ShowBottom")
    ShowBottom(jb)

    return
   }  // -- end ur < 3
   </m:if> // -- end GRITVW

   //alert("ur="+ur)

   <m:if expr='$G(%ARG("SHID"))["LV"'>
    var hrfp=parent.location.href
    if ( hrfp.indexOf("w4menu.jsp") > -1 )
    {
     ReviewW4Menu()
     return 
    }
   </m:if>

   HiddenMe()
   //alert("ShowBottom") 
   ShowBottom(jb)  // was win.ShowBottom()
   return
  } // ----------------- end a<2

  if ( a==2 ) // Forward to addons level
  {
    var txt="<m:out expr='$G(%ARG("TXT"))' />"
    var nmb=Nmb()
    //alert("ClickCmnt: txt="+txt)
    var hrf=parent.location.href
    //alert("hrf="+hrf)

    <m:if expr='$$GRITVW^W4PRM&(+$$^W4AIN=0)'>
    ToAddMenu(txt) ;
    return
    </m:if>

    parent.ToAddMenu(txt)
    return;

  } // -------------- end a=2


  if ( parseInt(a) > 2 ) // Back to addons level
  {
    var ur=Ur()
    //alert("ur="+ur) 
    var prm="w4cmnt.ClickCmnt"
    var a=<m:serverExec expr='D INITUR^W4MENU(+$$UR^W4MENU) W 1' varName='PRM' varValue='prm' />

    if ( WindowWasOpened() || parseInt(ur) > 2 )
    {
     //alert(" addwnd -> parent.reload" )
     var hrf=HrefWithoutFirst(parent)
     if ( !WindowWasOpened() ) ShowBottom(jb)
     parent.location.replace(hrf)
     return
    }

    <m:if expr='+$$GRITVW^W4PRM'>
     //alert("GRITVW.HRFTFR")
     if ( BackHref("HRFTFR",self) )
     {
      ShowBottom(jb)
      return
     }
     else
     {
       ReviewW4Menu()
       return 
     } 
    </m:if>

    //alert("Vozvr2:ur="+Ur())
    ShowBottom(jb) // -- was parent.ShowBottom 02.01.18

    var win=parent.parent.tfr
    var told=win.location.href
    //alert("told="+told )
    if ( told.indexOf("?") > -1 ) 
    {
     if (told.indexOf("BACK=")== -1)
      { told=told+"&BACK=1" }
     //alert("w4cmnt: ClickCmnt: told="+told)
     win.location.replace(told)
    }

    return
  } // -- a > 2 
}


function NewTxt()
{
  var to="w4abc.jsp?JB="+JB()+"&TXT=<m:out expr='$G(%ARG("TXT"))' />&SHID=<m:out expr='$G(%ARG("SHID"))' />&TAW=1&NEWTXT=1&FIRST=1"
  var ptfr= parent.parent.tfr
  if ( AIN() ) ptfr=parent.parent.parent.tfr

  if ( WindowWasOpened() )
  {
    var Name=self.name
    if ( Name == 'tfr' ) ptfr=self
    else ( ptfr = parent )
  }
  ptfr.location.replace(to)
}

function PageDown()
{
 var prm="w4cmnt.PageDown"
 //alert("PD")
 var a=<m:serverExec expr='W $$PGDN^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 if (a =="END") 
  {
   MsgIfr(parent,"ifrmsg","LASTPAGE")
   return
  }

 ShowPage()
}

function PageUp()
{
 var prm="w4cmnt.PgUp"
 var a=<m:serverExec expr='W $$PGUP^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)

 if (a =="START") 
  {
   MsgIfr(parent,"ifrmsg","FIRSTPAGE")
   return
  }


 ShowPage()
}

function Back()
{
   DelNoEd()
   var jb=GetJB()
   var prm1="w4cmnt.Back"
   var a=<m:serverExec expr='D VOZVRC^W4MENUBT W 1' varName='PRM1' varValue='prm1' />

   //alert("Back.ur="+UrMenu())

   var ur= parseInt(UrMenu())

   if ( ur == 3 )
   {
    HiddenMe1()
    ShowBottom()
    return
   }

   if ( ur <3 && WindowWasOpened())
   {
    var hrf=parent.parent.location.href
    //alert("hrf="+hrf) 
    if ( hrf.indexOf("w4menu.jsp") >-1)
    {
     ReviewW4Menu(parent.parent)
     return
    }

     parentwnd=parent
     CloseIfrWindow("ifrtsf")
     parentwnd.BotReload()
     return
   }


   HiddenMe()

   if ( ur < 3 || ur == 4 )
    {
     var pord=POrd()

     if ( Small() )
     { 
      var to="w4mnsmall.jsp?JB="+GetJB()
      parent.parent.location.replace(to)
      return
     }

     var hrfp=parent.location.href
     //alert("hrfp="+hrfp)

     if ( hrfp.indexOf("w4menu.jsp?") > -1 )
     {
       ReviewW4Menu(parent)
       return
     }

     if ( pord !== null && pord !== undefined )
     {
      pord.location.replace(OrdJsp())
     }
    }

   //alert("Back.ur="+Ur())
   ShowBottom(jb) // -- was parent
   return ;
}

function ShowPage()
{
 var hrf=self.location.href
 var dlm="&FIRST=1"
 if ( hrf.indexOf(dlm)>-1)
  { hrf = ParseTxt(hrf,dlm,1,1)+ParseTxt(hrf,dlm,2,2) }
 //alert("w4cmnt.ShowPage="+hrf)
 self.location.replace(hrf)
}

function OnLoad()
{
  //alert("w4cmnt.parent.name="+parent.name)
  parent.disabled=true
} 
</script>

</head>
<body onLoad='OnLoad()'>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<m:exec expr='D ^W4CMNT($G(%ARG("TXT")))' />

</m:session>
</body>
</html>


