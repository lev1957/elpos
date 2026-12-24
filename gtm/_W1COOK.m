%W1COOK ; [ 10.04.07 14:01 ] [ 09.04.07 21:13 ] [
 W "<script type=""text/javascript"">",!
 W "function getCookie(c_name)",!
 W "{",!
 W " if (document.cookie.length>0)",!
 W "  {",!
 W "   c_start=document.cookie.indexOf(c_name + ""="")",!
 W "   if (c_start!=-1)",!
 W "    {",!
 W "     c_start=c_start + c_name.length+1",!
 W "     c_end=document.cookie.indexOf("";"",c_start)",!
 W "     if (c_end==-1) c_end=document.cookie.length",!
 W "       return unescape(document.cookie.substring(c_start,c_end))",!
 W "    }",!
 W "  }",!
 W "return """"",!
 W "}",!
 W !
 W "function setCookie(c_name,value,expiredays)",!
 W "{",!
 W " var exdate=new Date()",!
 W " exdate.setDate(exdate.getDate()+expiredays)",!
 W " document.cookie=c_name+ ""="" +escape(value)+",!
 W " ((expiredays==null) ? """" : "";expires=""+exdate.toGMTString())",!
 W "}",!
 W !
 W "function SessionID()",!
 W "{",!
 W "var SID",!
 W " SID=getCookie('ssid')",!
 W " if (SID=null && SID="""")",!
 W "    {",!
 W "      SessionID=5",!
 W "      setCookie('ssid',SID,1)",!
 W "    }",!
 W " return SID",!
 W "}",!
 W "</script>",!
Q
