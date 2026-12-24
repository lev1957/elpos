function GetCredMM()
{ 
 return document.getElementById("mmid");
}

function GetCredMMV()
{ 
 var mm=GetCredMM()
 if (mm==undefined || mm==null ) return ""
 return mm.value
}

function GetCredYY()
{ 
 return document.getElementById("yyid");
}

function GetCredYYV()
{ 
 var yy=GetCredYY()
 if (yy==undefined || yy==null ) return ""
 return yy.value
}

function GetCredCard()
{ 
 return document.getElementById("caid");
}

function GetCredCardVl()
{ 
 var vl=GetCredCard()
 if (vl==null || vl == undefined ) return -1
 return vl.value
}

function GetCredTz()
{ 
 return document.getElementById("catz");
}

function ClearCred()
{
 var mm=GetCredMM()
 if (mm !== null && mm !== undefined) { mm.selectedIndex=0; }
 var yy=GetCredYY()
 if (yy !== null && yy !== undefined) { yy.selectedIndex=0; }
 var ca=GetCredCard()
 if (ca !== null && ca !== undefined) { ca.value=""; }
 var cacvv=GetId("cacvv")
 if (cacvv !== null && cacvv !== undefined) { cacvv.value=""; }
 var catz=GetCredTz()
 if (catz !== null && catz !== undefined) { catz.value=""; }
} 


