%W1MSG ; [ 03.05.07 14:39 ] [
 ;;W "<script type=""text/javascript"">",!
 W "function MyMsg(MSG)",!
 W "{",!
 W "  myMsg=window.open('','_blank','width=300,height=160,top=240,directories=0,resizeble=0,scrollbars=0,toolbars=0,location=0')",!
 W "  var TXT=MSG",!
 W "  myMsg.document.write(""<body style='background-color:ffffff' >"")",!
 W "  myMsg.document.write(""<p></p>"")",!
 W "  myMsg.document.write(""<p>"")",!
 W "  myMsg.document.write(""<H2 style='text-align:center ; color:red '>"")",!
 W "  myMsg.document.write(TXT)",!
 W "  myMsg.document.write(""</H2>"")",!
 W "  myMsg.document.write(""</p>"")",!
 W "  myMsg.document.write(""</body>"")",!
 ;;S BTN="<input type='button' onclick='CloseWindow(this)' value='OK' />"
 ;;W "  myMsg.document.write("""_BTN_""")",!
 W "  myMsg.focus()",!
 W "  var t=setTimeout(""myMsg.close()"",5000)",!
 W "}",!
 ;
 W "function CloseWindow(Wnd)",!
 W "{",!
 W "  Wnd.close()",!
 W "}",!
 ;
 ;;W "</script>",!
Q
