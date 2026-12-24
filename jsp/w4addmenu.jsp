<!--  --------------------- w4addmenu.jsp ------------ -->
var winadd

function ShowPizzaAdds(txt)
{
 //alert("ShowPizzaAdds.txt="+txt) 
 var to="w4menu.jsp?JB="+GetJB()+"&ITEMSHOW="+ParseTxt(txt,"~",2,20)
 var p=parent
 var hrfp=p.location.href
 if ( hrfp.indexOf("w4menu.jsp") < 0 ) p=parent.parent
 hrfp=p.location.href
 if ( hrfp.indexOf("w4menu.jsp") < 0 ) p=parent.parent.parent
 //alert("to="+to+" p.href="+p.location.href)
 p.location.replace(to)
} 

function ToAddMenu(txt,prwin) // -- AI
{ 
  if ( typeof prwin == 'undefined' ) prwin=''

  var prm="w4hzprtn.ShowAdd;"+txt
  var jb=GetJB()
  var ur=<m:serverExec expr='N TXT S TXT=$$^W4PRMSRV(PRM) D INITUR^W4MENU($S($$^W4AIN:5,1:3)) W $$SAVEIT^W4HZTSF(TXT)' varName='PRM' varValue='prm' />
  ur=Trim(ur) 

  var hrf=parent.location.href
  //alert("ToAddMenu : txt="+txt+" ur="+ur +"  prwin="+prwin+"  hrf="+hrf)

  if ( parseInt(ur) == 3 && Ezat(CD(txt)) && NewAI() )
  {
    to="w4hzai.jsp?JB="+GetJB()+"&TXT1="+txt+"&TXT2="+CurGrAI()+"&FIRST=1"
    //alert("to="+to)
    if ( hrf.indexOf("w4menu.jsp") > -1 || Small() )
    {
      win=self
    }
    else
    {
     win=parent
    }

    win.location.replace(to)

    var pord=POrd() 
    if ( pord !== null && pord !== undefined )
    {
     pord.location.reload()
    }
  }

  else
  {
   to='w4hztsf.jsp?JB='+jb+'&TXT='+escape(txt)+'&FIRST=1'
   var cd=ParseTxt(txt,"~",2,2)

   var pizza=IsPizza(cd)
   //alert("w4addmenu.ToAddMenu.cd="+cd+"  pizza="+pizza )

   if ( prwin == 'S' ) { self.location.replace(to) }

   else if ( parseInt(ur) == 5 && NewAI() )
   {
    if ( +pizza> 1 )
    {
      ShowPizzaAdds(txt)
      return
    }
   else
    {
     parent.location.replace(to) 
    }
   }

   else // -- addons to normal item
   {
    //alert("a="+a)
    if ( +pizza > 1 )
    {
      ShowPizzaAdds(txt)
      return
    }

    if ( hrf.indexOf('w4menu.jsp') > -1 || Small() )
    {
      if ( +pizza>1 )
      {
        var to="w4menu.jsp?JB="+GetJB()+"&ITEMSHOW="+ParseTxt(txt,"~",2,20)
        parent.location.replace(to)
      }
      else
      {
       parent.tfr.location.replace(to)
       BotReload()
      }
    }
    else
    {
      if ( PossibleOpenWindow() )
      {
       winadd=OpenAddWindow(to+"&OPNWND=1") ;
       return;
      }
      else { self.location.replace(to); return }
    }
   }
  }

  //alert("TOADDMENU.UR="+Ur())
  <m:if expr='$$FASTGR^W4HD'>
  HdReload()
  </m:if>
  ShowBottom(jb)

  var pord=POrd()
  if ( pord !== null && pord !== undefined )
  {
   pord.ClearImg()
   pord.SetNoEd()
  }
}





