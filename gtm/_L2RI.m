%L2RI(%PROG) ; GTM ROUTINE RESTORE [ 29.09.26 09:35 ] [ 22.09.26 09:33 ] [ 20.07.26 07:37 ] 
        ;Converts mumps routines from a standard routine output (RO)
        ;file to individual *.m files.
        ;possible enhancements:
        ;selection and/or exclusion by list, range and/or wildcard
        ;optional confirmation by routine name
        ;callable entry point
        ;
        I '$D(%zdebug) n $et s $et="zg "_$zl_":ERR^%L2RI" u $p:(ctrap=$c(3):exc="zg "_$zl_":EXIT^%RI")
        ;
        I $G(%PROG)'="" S %L2RI("PROG")=%PROG
        ;
        I $G(%L2RI("PROG"))="" G BG
        ;
        n sel,dir,ff,%ZD
        s sel=0,dir="",ff=""
        ;
        s %ZD=%L2RI("PROG")
        Q:%ZD="" 
        I %ZD'["/" S %ZD="/home/gtmuser/"_%ZD 
        I $E(%ZD)="." S %ZD="/home/gtmuser/ppj-transfer/downloads/"_$E(%ZD,2,255) 
        U 0 W !,%ZD
        o %ZD:(REWIND:READONLY)
        u %ZD:exception="zg "_$zl_":eof"
        G REST
        ;
BG       w !,"Routine Input Utility - Converts RO file to *.m files.",!
        ;;i '$d(%zdebug) n $et s $et="zg "_$zl_":ERR^%L2RI" u $p:(ctrap=$c(3):exc="zg "_$zl_":EXIT^%RI")
        n d,dir,ff,l,r,x,y,%ZD,ff
        r !,"Formfeed delimited <No>? ",x
        s ff=$s($e($tr(x,"u","U"))="Y":$c(13,12),1:"")
        f  d  q:$l(%ZD)
        . r !,"Input file : ",%ZD,!
        . i '$l(%ZD) s %ZD="^" q
        . i %ZD="^" q
        . i %ZD="?" d  q
         . . w !!,"Select the device you want for input"
         . . w !,"If you wish to exit enter a carat (^)",!
        .I $E(%ZD)="." S %ZD="/home/gtmuser/ppj-transfer/downloads/"_$E(%ZD,2,255) 
        .i $e(%ZD)=">" S %ZD="/home/gtmuser/"_$E(%ZD,2,255)
        .i $e(%ZD,1,3)="mu>" S %ZD=$$^%L1ENVAR("gtm_dist")_"/"_$E(%ZD,4,255)
        .i $e(%ZD,1,3)="ml>" S %ZD=$$^%L1ENVAR("gtm_dist")_"/mly/"_$E(%ZD,4,255)
        .i $e(%ZD,1,2)="a>"!($E(%ZD,1,2)="A:")!($E(%ZD,1,2)="a:") S %ZD="/mnt/floppy/"_$E(%ZD,3,255)
        . I %ZD["/mnt/floppy" D ^%L1FLOP
        . i $zparse(%ZD)="" w "  no such device" s %ZD="" q
        . o %ZD:(readonly:block=2048:record=2044:exception="g noopen"):0
        . i '$t  w !,%ZD," is not available" s %ZD="" q
        . q
noopen  . w !,$p($ZS,",",2,999),! c %ZD s %ZD=""
        q:%ZD="^"
        u %ZD:exception="zg "_$zl_":eof"
        r x,y u $p w !,x,!,y,!!
        r !,"Output directory : ",dir,!!
        i dir="^" c:%ZD'=$p %ZD u $p:(ctrap="":exc="") q
        f  r !,"Selective restore ? (y/n) <n> : ",sel,! s sel=$$FUNC^%LCASE($E(sel)) s:sel="" sel="n" i sel="y"!(sel="n") q
        s sel=(sel="y")
REST    s rest="n" i 'sel s rest="y"
        i dir="^" c:%ZD'=$p %ZD u $p:(ctrap="":exc="") q
        s (l,r,exit)=0
        N PROG
        f  u %ZD r x i $l(x),$e(x)?1a!($e(x)="%"),$e(x,2,99)?.an d  q:exit
        .S PROG=x
        .i sel d  w ! q:exit  q:rest="n"!(rest="s")
        . .U $P w !,x
        . .i rest="c"!((rest="s")&(x=unr))!("cs"'[rest) d ZREST
        . .w " -- "_$s(rest="s"!(rest="n"):"Not ",1:"")_"restored"
        .
        . ;warning - loop terminated by exception
        . i 'sel u $p w:$x>70 ! w x,?$x\10+1*10
        .
        . s x=dir_$tr($e(x),"%","_")_$e(x,2,9999)_".m",r=r+1    ;convert % to _
        . o x:(newversion:noreadonly:blocksize=2048:recordsize=2044)
        . f  u %ZD r y q:y=ff  s l=l+1 u x w $s(y="":" ",1:y),!
        . c x
        .;;u $P ZLINK $tr(PROG,"%","_") ; -- 31/01/24
eof     u $p
        i $l(x) c x
        w !!,"Restored ",l," line",$s(l=1:"",1:"s")
        w " in ",r," routine",$s(r=1:".",1:"s.")
        c:%ZD'=$p %ZD u $p:(ctrap="":exc="")
        q
        ;
ERR     u $p w !,$p($zs,",",2,99),!
        s $ec=""
        ; Warning - Fall-though
EXIT    i $d(%ZD),%ZD'=$p c %ZD
        u $p:(ctrap="":exc="")
        q
ZREST ;
  n new s unr=""
  u $p w ?10," -- restore ? (y/n/s/c/r) <n> " r rest
  s:rest="" rest="n"
  i rest="^" s exit=1 q
  s rest=$$FUNC^%LCASE($e(rest))
  i "ynscr"'[rest w *7 w ! g ZREST
  I rest="s"!(rest="c") w "  until : " r unr i unr=""!(unr="^") w ! G ZREST
  i rest="r" d
  .f  r !?5,"   Enter new name : ",new i $l(new),$e(new)?1a!($e(new)="%"),$e(new,2,99)?.an s x=new q
  q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
