<!--   ------------------- w4vozvr.jsp -------------- -->

function Show(jb,ur,to)
{
  //alert("w4menubt.Show; to="+to+" ur="+ur)
  if ( typeof ur == 'undefined' ) return 
  if ( typeof to == 'undefined' ) return 

  if (to.indexOf("undefined") > -1 ) return
  
  parent.tfr.location.replace(to)
  OrdReload(jb,ur)

}

function OrdReload(jb,ur)
{
  var to="w4hzord.jsp?JB="+jb
  if ( parseInt(ur) > 3 && !NewAI() ) { to=to+"&NOIMG=1" }

  var pord=parent.ord 
  if ( pord == null || pord == undefined ) pord=parent.parent.ord
  if ( pord == null || pord == undefined ) pord=parent.parent.parent.ord
  //alert("w4menubt.Show.pord="+pord+"  to="+to+" pord.href="+pord.location.href)

  if ( pord !== null && pord !== undefined )
  { 
   //alert("ordreload.ur="+Ur())
   ShowBottom(jb)
   pord.location.replace(to)
   return
  }

} 

function Exit()
{
 var to,a
 var prm=""
 var hrf=parent.tfr.location.href
 var jb=GetJB()
 var txt=StPar()
 //alert("txt="+txt)
 var lv=ParseTxt(txt,"~",1,1)
 var cd=CD(txt)
 var shid=ShId()

 prm="w4menubt.Exit-0"
 a=<m:serverExec expr='D KILL^%W1PRM("NOFUNC") W 1' varName='PRM' varValue='prm' />

 var nmb=Nmb()

 var ur=Ur()

 //alert("w4menubt: Exit: ur="+ur+" hrf="+hrf+" cd="+cd+" shid="+shid)

 if ( UrComment(ur)) // -- comments edit process
  {
   ur=ParseTxt(ur,"C",1,1)
   if ( ur =='' ) return ;
   // --- back to old level

   prm="w4menubt.Exit;"+ur
   a=<m:serverExec expr='N UR S UR=$$^W4PRMSRV(PRM) D KILLTMPCI^W4MENU(UR) D SETUR^W4MENU(UR) W 1' varName='PRM' varValue='prm' />
   //alert("Exit.ur="+Ur())
   ShowBottom(jb)
   
   var cmnt=parent.tfr.document.getElementById("ifrcmnt") // hide cmnt
   //alert("cmnt="+cmnt) 
   if (cmnt !== undefined && cmnt !== null )
    { cmnt.style.visibility = 'hidden' ; }

   tsf=0
   if ( lv == 0 )
    {
     var tsf=Tsf(cd)
    }
   if ( shid.indexOf("LV") < 0 ) return // --- not edit

   if (( ur == 2  && ( tsf || Ezat(cd) )) || (ur == 4 && tsf )) // -- after comments from items level --> show addons
   {
     parent.tfr.ShowAdd(jb,nmb,txt)
   }

   return ;
  }   // -------------------------------- end comments


 // ----------------------- was items level ----------

 if ( hrf.indexOf("w4hzprtn.jsp")>-1 && parseInt(ur) < 3 ) 
 {
  prm="w4menubt.Exit1"
  a=<m:serverExec expr='D VOZVR2^W4MENU W 1' varName='PRM' varValue='prm' />
  //alert("Exit-vozvr2:"+a)
  <m:if expr='$$ONEGR^W4MENU' >
   ExitWindow(jb)
   return
  </m:if>

  to="w4hztfr.jsp?JB="+jb //+"&FIRST=1"
  parent.tfr.location.replace(to);
  HdReload()
  //alert("Exit2.ur="+Ur())
  ShowBottom(jb)
  return;
 } // ------------------------- end items level --------------


 // ------------------- was addons level ---------------------

 if ( hrf.indexOf("w4hztsf.jsp")>-1 || hrf.indexOf("w4hzai.jsp") > -1 || (hrf.indexOf("w4hzord.jsp")>-1 && Small()) )
 {
  //alert("w4hztsf.ur="+ur)
  if ( ur == 5 ) // was addons of item of busyness lunch
  {
   var prm="w4menubt.Exit-5"
   var stpar0=<m:serverExec expr='D VOZVR5^W4MENUBT W $$^W4RSTPAR' varName='PRM' varValue='prm' />

   to="w4hzai.jsp?JB="+jb+"&TXT1="+stpar0+"&TXT2="+CurGrAI()

   Show(jb,ur,to)
   return
  }

  var cdkv=Cdkv()

  var prm=""
  //alert("w4menubt.Exit : shid="+shid)
  if ( shid.indexOf("LV1") > -1 && ur == 4 ) // -- was edit of tree addons level
  {
    ur=3
  }

  if ( ur == 4 && OneSet() !=='0' ) { ur=3 } // -- one set of tree addons level

  if ( ur == 4 && AllSetChoiced() ) { ur=3 } // -- all sets was choiced

  if ( ur == 4 && NewAI() ) { ur=3 }

  //alert("Exit2. ur="+ur)
  if ( ur == 3 ) // --- group addons level or normal addons
   {
    prm="w4menubt.Exit2"
    var a=<m:serverExec expr='W $$SAVEAI^W4MENUBT' varName='PRM' varValue='prm' />
    a=Trim(a)
    //alert("a="+a) 
    if (a !== '1' )
    { 
     MsgAI(a)
     return
    }

    Back2Ur(jb,ur) 
    OrdReload(jb,ur)
    BotReload()
    return 
   }

  if ( ur == 4 ) // -- was tree addons level
   {
    prm="w4menubt.Exit3"
    var prt=<m:serverExec expr='S A=$P($$^W4RSTPAR,"~",2) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
    if ( prt == "<PUSTO>" ) prt = " "
    //alert("w4menubt.Exit: prt="+prt)
    prm="w4menubt.Exit4"
    var a=<m:serverExec expr='D VOZVR4^W4MENUBT W 1' varName='PRM' varValue='prm' />
    //alert("a="+a)
    to="w4hztsf.jsp?JB="+jb+"&SHID="+shid+"&TXT=0~"+escape(prt)
   }

  //alert("to="+to)
  Show(jb,ur,to)

  return;
 } // -------------------- end addons level -------------------------

 // ----------------- ( groups : exit without updates ) -------

 KillAIOrdCk()

 prm="w4menubt.Exit"
 var a=<m:serverExec expr='W $$NEWLINES^W4MENUBT' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a=='1' )
 {
  if ( parent.bot !== null && parent.bot !== undefined )
  {
   parent.tfr.location.replace("w4yesno.jsp?JB="+GetJB()+"&YES=parent.bot.LevelUp('"+GetJB()+"','0')&NO=RestMenu()&ASK=ORDBECANCELLED")
   return
  }
 }

 LevelUp(jb)
}























