%W1TBLSL ; [ 04.05.07 18:05 ] [
 W "function CellSel(IDC,SEL)",!
 W "  {",!
 W "    var i,sel",!
 W "    sel=""<option>""+Parse(SEL,""~"",1,1)+""</option>""",!
 W "    for (i=2;i<=LenDlm(SEL,""~"");i++)",!
 W "      { sel=sel+""<option>""+Parse(SEL,""~"",i,i)+""</option>"" }",!
 W "    document.getElementById(IDC).innerHTML="
        W "'<select id=""SelMenu"" onchange=""SetCellSel()"">'+sel+'</select>'",!
 W "  }",!
 W "function SetCellSel()",!
 W "  {",!
 W "      var x=document.getElementById(""SelMenu"")",!
 W "      var y=document.getElementById(""td1"")",!
 W "      y.innerHTML=x.options[x.selectedIndex].text",!
 W "  }",!
 Q
