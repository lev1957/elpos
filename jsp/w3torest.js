
var winmsd=new Array()
var winent=new Array()

function ToRest(msd)
{
 //alert("ToRest: winmsd="+winmsd)
 if (winmsd[msd] ===undefined) {winmsd[msd]=null}
 if (winmsd[msd] ===null)
 {
  winmsd[msd]=OpenMenu(msd,"w3menu")
  return;
 }

 if (winmsd[msd].closed)
 {
  winmsd[msd]=OpenMenu(msd,"w3menu")
  return;
 }
 alert("Already opened !")
}

function ToEnter(msd)
{
 //alert("ToRest: winent="+winent)
 if (winent[msd] ===undefined) {winent[msd]=null}
 if (winent[msd] ===null)
 {
  winent[msd]=OpenMenu(msd,"w3enter")
  return;
 }

 if (winent[msd].closed)
 {
  winent[msd]=OpenMenu(msd,"w3enter")
  return;
 }
 alert("Already opened !")
}

function OpenMenu(msd,proc) // ---  if was click on submit 
{
 var wd=screen.availWidth;
 var hg=screen.availHeight;
 return window.open("http://www.2order.org/mumps-examples/jsp/"+proc+".jsp?MSD="+msd+"&FULLWIN=1&NEWPAGE=1","","toolbar=no,location=0,scrollbars=1,directories=0,width="+wd+",height="+hg);
}























































