W3SNDPSW(USER) ; [ 01.10.07 14:04 ] [
 N (USER)
 S JB=$P($G(USER),"~",2) I 'JB Q "-3"
 D PUT^%W3DEB("W3SNDPSW","USER=USER")
 S USER=$P(USER,"~")
 S MSD=$$GET^%W1PRM("MSD")
 I 'MSD Q "-1"
 I '$$D^W3L(USER) Q "-2"
 S MSGBODY="""Your password is:"_$C(10)_$$PSW^W3L(USER)_""""
 S MSG="echo "_MSGBODY_" | mail -n -s ""Your password"" "_$$FUNC^%LCASE($$EMAIL^W3L(USER))
 zsy MSG
 Q 1
