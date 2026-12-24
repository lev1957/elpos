W4CB ; DOUBLE - KABALA                           [ 12.08.26 08:31 ] [ 17.08.25 09:06 ] [ 05.12.24 20:07 ] 
 ; INPUT : LAB - LABEL FOR PRINT
 ;       : MAS - ARRAY OF PARAMETERS
 N (JB,%ARG,%REM,LAB,MAS,P1,PN,PC,KHVCA,AUTHNO,HUZCA,VTS,MOAD,SUGI,NOPCLOAZ)
 ;
 D INIT
 I $G(PRINT)<3 Q
 I LAB="V1PCHD",$$VCNOPC^W4PRM Q
 ;
 S LAB0=LAB
 ;
 I LAB["SHV",$$^W6 G END1
 ;
 I LAB["SHV",$$PCCA1^W4PRM=1 D
 .S MAS("EHAD")="NOPROGON"
 ;
 D KAV
 I $D(MAS("HD")) D HD
 ;
 I $G(LAB)="ASR",$G(@$$^W4PRM@("ASR2")) G TL2  ; -- RAK TLUSH 2
 ;
 I LAB["SHV",$$PCCA1^W4PRM=2 G TL2
 ;
 D FSHAP,KAV
 ;
 I $D(MAS("EHAD")),MAS("EHAD")'="NOPROGON" D PROGON ; -- HITUH BEZ PROGONA
 I '$D(MAS("EHAD")) D PROGON^W4CUT(PRINT,$G(%MDP("CUT")))
 I $D(MAS("EHAD")) G END
 ;
TL2 ;
 I '$D(MAS("NOPTH")),'$$MZSM^W4PRM S STPC(1)=$G(%MDP("P")) D PC D ^W4PTHDLY ; -- PTIHAT MEGIRA
 ;
 S N="" F  S N=$O(MAS(N)) Q:N=""  I MAS(N)="xewn" S MAS(N)="wzrd" Q
 ;
 I $G(LAB)="SHV96",$G(MAS(35))="" S LAB="CAJ"
 I $G(LAB)="SHV96",'$G(@$$^W4PRM@("NOVZHZG")) S MAS(35)=MAS(351)
 ;
 I $G(@$$^W4PRM@("ASR"))>1,$G(LAB)="ASR" D
 .F J=2:1:$G(@$$^W4PRM@("ASR")) D FSHAP D
 ..N LAB S LAB="TEL" D FSHAP
 ..D KAV,^W4CUT(PRINT,$G(%MDP("CUT")))
 ;
 I $D(MAS("HD")) D HD
 D FSHAP
 D SIGN
END I $D(MAS("CUT")) D ^W4CUT(PRINT,$G(%MDP("CUT")))
END1 K %L2,LAB,MAS
 Q
 ;
 ;
SIGN S LAB="TEL"
 D FSHAP,KAV
 I $D(MAS("PRG")) D PROGON
 Q
 ;
INIT ;
 D ^W4MDPPC,^W4IN,^%L1TS
 S:'$D(GWPC) GWPC=40
 S:'$D(%L2("SM")) %L2("SM")=$S(GWPC<40!($G(LAB)="DUMP"):0,GWPC=40:2,1:5)
 S:'$D(%L2("SS")) %L2("SS")="&"
 Q
 ;
 ;
HD ;
 N (JB,%ARG,%REM)
 D INIT
 S WD=38,GWPC=38
 S %L2("SM")=2
 D KOTPRM^W4HZTM
 S MAS(1)=%SCV("MS","NESEK")
 I '$$SHORTNAME!$$NIK S MAS(1)=$$CENTR^%L1FRM($$SPA^%L1FRM(MAS(1)))
 I $$SHORTNAME&'$$NIK S MAS(1)=$$CENTRB^%L1FRM($$SPA^%L1FRM(MAS(1)),38)
 S MAS(3)=$$CENTRB^%L1FRM($$SPA^%L1FRM($G(%SCV("MS1","3"))),38)
 S MAS(5)=%SCV("MS","KTESEK")
 S MAS(10)=%SCV("MS","TESEK")
 S MAS(12)=$G(%SCV("MS1",12))
 S MAS(15)=$G(%SCV("MS","MESEK"))
 S MAS(16)=$G(%SCV("MS1",16))
 ;
 S LAB="HEAD"
 D FSHAP
 D PC
 Q
 ;
PC ;
 N I F I=1:1 Q:'$D(STPC(I))  S STPC=STPC(I) D
 .;;I $D(STPC(I,"R")) S STPC=%MDP("R")_STPC_%MDP("RL")
 .S STPC=$J("",%L2("SM"))_$G(%MDP("N"))_$TR(STPC,TS0,TSS)
 .S @$$^W4PC@(PRINT,$ZP(@$$^W4PC@(PRINT,99999))+1)=STPC
 .;;S ^PC1(PRINT,$ZP(^PC1(PRINT,99999))+1)=STPC ; ***
 K STPC
 Q
 ;
FSHAP ;-- STPC()
 N LAB1 S LAB1=$$LAB(LAB)
 K STPC N %I,%II,%III,%STRS,%PRR
 S %III=0 N %T
 F %I=1:1 S %T=$T(@LAB1+%I) Q:%T=""  Q:%T["Q  ;"  I @$P(%T,";",2) D
 .S %STRS=$P(%T,";",3),%POZ=0
 .;
 .D PSK ;-- VSTAVKA PARAM-V IZ MAS()
 .K %PRR
 .S %III=%III+1
 .;
 .S STPC(%III)=$J("",%L2("SM")) D
 ..S STPC(%III)=STPC(%III)_$P(%STRS,"#")
 ..;
 ..F %II=2:1:$L(%STRS,"#") D
 ...S STPC(%III)=STPC(%III)_$S('(%II#2):$G(%MDP("B")),1:$G(%MDP("N")))_$P(%STRS,"#",%II) Q
 ;
 D PC
 Q
 ;
PSK ;IN : %STRS ;  OU: %STRS WITH PARAM FROM MAS()
 F  S %POZ=$F(%STRS,%L2("SS"),%POZ) Q:%POZ<1  D
 .S %IND=+$E(%STRS,%POZ,%POZ+1) D DEFL
 .;
 .;;S %NST=$S($D(MAS(%IND)):$E(MAS(%IND),1,%LENGTH),1:"")
 .S %NST=$G(MAS(%IND))
 .S %STRS=$E(%STRS,1,%POZ-2)_$J(%NST,%LENGTH)_$E(%STRS,%POZ-1+%LENGTH,255)
 .Q
 Q
 ;
DEFL ;
 F %K=%POZ+2:1:132 Q:$E(%STRS,%K)'=" "
 S %LENGTH=%K-%POZ+1
 S:$E(%STRS,%K)=">" %LENGTH=%LENGTH+1 K %K ;
 Q
 ;
KAV Q:$G(LAB)="TLMTN"
 S STPC(1)=$TR($J("",$S(GWPC<41:GWPC-$G(%L2("SM"))-1,1:GWPC\2))," ","*") D PC
 Q
 ;
TIME S STPC(1)=$J("",$S(GWPC<41:5,1:10))_$$T^%L1TIME($P($H,2))_" "_$$^%L1DC($H,1) D PC
 Q
 ;
PROGON ;;D PROGON^W4CUT(PRINT,%MDP("CUT"))
 D PROGON^W4CUT(PRINT,"") ; --- 5/07/18
 Q
 ;
LAB(LAB)
 I $$^%W1ENG,'$D(NOPCLOAZ),$E(LAB,$L(LAB))'="E" S LAB=LAB_"E"
 Q LAB
 ;
SHVA ; [ 03/18/94 11:54 AM ]
 ;1;#&30 > `ay#;R;
 ;1;    &01            > ;
 ;1;     oeayg lr lawzd;R;
 ;1;&20   > 'qn zipeayg;R;
 ;1;
 ;1;#&02     >#;R;
 ;1;&03              > qihxk;
 ;1;&05          >:  dwqr qn;
 ;1;&06          >: dwqr beq;
 ;1;&07          >:i`xy` beq;
 ;1;&08        >:minelyz 'qn;
 ;1;&09        >:oey`x melyz;
 ;1;&10        >:minelyz x`y;
 ;1;&12        >:xey` 'qn;
 ;1;#&15     >#:mekq;
 Q  ;
 ;
SHVAE ; [ 03/18/94 11:54 AM ]
 ;1;#&30 > SBA#;R;
 ;1;       &01            >     ;
 ;1;Received on account         ;
 ;1;Invoice No. &20   >         ;
 ;1;
 ;1;#&02     >#                 ;
 ;1;Card &03                 >  ;
 ;1;Deal No. &05             >  :
 ;1;Kind of deal &06         >  :
 ;1;Kind of Credit &07         >:
 ;1;Paym. amount &08           >:
 ;1;First payment &09        >  :
 ;1;Other payments &10       >  :
 ;1;Confirmation No. 12        >:
 ;1;Sum  #&15      >#:;
 Q  ;
 ;
SHV1 ;
 ;1;#&30 > `ay#;R;
 ;1;    &01            >  ;
 ;1;#&02     >#;R;
 ;1;     oeayg lr lawzd;R;
 ;1;&20   > 'qn zipeayg;R;
 ;1;&03              > qihxk;
 ;1;&05          >:  dwqr qn;
 ;1;&06          >: dwqr beq;
 ;1;&07          >:i`xy` beq;
 ;1;  &12        >: xey` 'qn;
 ;1;#&15     >#:mekq;
 Q  ;
 ;
SHV1E ;
 ;1;#&30 > SBA#;R;
 ;1;       &01            >     ;
 ;1;Received on account         ;
 ;1;Invoice No. &20   >         ;
 ;1;
 ;1;#&02     >#                 ;
 ;1;Card &03                 >  ;
 ;1;Deal No. &05             >  :
 ;1;Kind of deal &06         >  :
 ;1;Kind of Credit &07         >:
 ;1;Confirmation No. 12        >:
 ;1;Sum  #&15      >#:;
 Q  ;
 ;
SHV96 ;
 ;1;#&03 > `ay#;R;
 ;0;&05              >;R;
 ;0;
 ;1;&10      > &15    >   seqn;R;
 ;0;    &20          > wqr 'qn;R;
 ;1;        &25              >;
 ;1;&30              >   qihxk;
 ;1;   &35                   >;
 ;1;       &40    >    cr swez;
 ;1;  &45         >   xaey 'qn;
 ;1;&47           >   dwqr beq;
 ;AUTHNO;&50           >   xey` 'qn;
 ;$G(SUGI)="03"; #zvle`n dwqr#
 ;$G(MOAD);
 ;$G(MOAD);      &53   > : oecren cew
 ;1;
 ;1;  &55         > revia ote`;
 ;1;  &60         >       rahn;
 ;1;  &65         >  i`xy` beq;
 ;1;
 ;1;g"y#&70    > mekq#;
 ;1;
 ;KHVCA; &72                     >;
 ;P1;    &75      > oey`x melyz;
 ;PN;&80                      >;
 ;PC; &85         >  sqep melyz;
 ;KHVCA;
 ;KHVCA; izekfl didz `l m`a ik il reci;R;
 ;KHVCA;   aiiegi izpiivy miakekd zenk;R;
 ;KHVCA;zenkl m`zda iqgid xigna ipeayg;R;
 ;KHVCA;               ipeayga miakekd;R;
 ;$G(HUZCA)&($TR($G(MAS(30)),TSS,TS0)["dfie");NO REFUND - NO CANCELLATION;R;
 ;1;#&90           >#
 ;1;#&91           >#
 ;1;
 ;$L($G(MAS(95)));#&95                #;R;
 ;$L($G(MAS(96)));#&96                #;R;
 Q  ;
 ;
SHV96E ;
 ;1;#&03 > SBA#;
 ;0;&05                        >   ;
 ;0;
 ;1;Terminal &10      > &15    >   ;
 ;0;Business No.  &20          >   ;
 ;1;          &25              >   ;
 ;1;Card &30                   >   ;
 ;1;   &35                     >   ;
 ;1;Valid until       &40      >   ;
 ;1;Coupon No.  &45         >      ;
 ;1;Transaction type  &47         >;
 ;AUTHNO;Confirmation No.&50            >;
 ;$G(SUGI)="03"; #Forced transaction#
 ;$G(MOAD);
 ;$G(MOAD);Club Code &53   > :
 ;1;
 ;1;Operation mode &55         >;
 ;1;Currency  &60         >;
 ;1;Credit Type  &65         >;
 ;1;
 ;1; #Sum &70      >#;
 ;1;
 ;KHVCA; &72                     >;
 ;P1; First Payment &75      > ;
 ;PN;&80                      >;
 ;PC;Additional charge &85         >;
 ;KHVCA;
 ;KHVCA;I know that if do not have a number of ;
 ;KHVCA;stars I mentioned  my account will be  ;
 ;KHVCA;charged at the relative price depending;
 ;KHVCA;on the number of stars on my account   ;
 ;$G(HUZCA)&($TR($G(MAS(30)),TSS,TS0)["dfie");NO REFUND - NO CANCELLATION;R;
 ;1;#&90            >#
 ;1;#&91            >#
 ;1;
 ;$L($G(MAS(95)));#&95                #;R;
 ;$L($G(MAS(96)));#&96                #;R;
 Q  ;
 ;
CAJ ;
 ;1;#&03 > SBA#;R;
 ;0;&05              >;R;
 ;0;
 ;1;Term. &15     > &10      >; 
 ;0;Business No. &20          >;
 ;1; &25              >;
 ;AUTHNO;Confirmation No. &50           >;
 ;1;
 ;1;Sum #&70      >#;
 ;1;
 ;1;#&90          >#
 ;1;#&91          >#
 ;1;
 ;$L($G(MAS(95)));#&95                #;
 ;$L($G(MAS(96)));#&96                #;
 Q  ;
 ;
 ;
ASR ;
 ;1;    &01            >  ;
 ;1;     #dtwd yelz#;R;
 ;1;#&10> &02  > 'qn#;
 ;1;           &11    > dpnfd;R;
 ;$G(MAS(12))'="";    &12     > :gewl zpnfd;R;
 ;$G(MAS(3))'=$$^W4CIBLKH;;
 ;$G(MAS(3))'=$$^W4CIBLKH;    &03        > gewl 'qn;
 ;$G(MAS(3))'=$$^W4CIBLKH;&04                  >:my;
 ;$G(MAS(3))'=$$^W4CIBLKH&$G(MAS(20));;
 ;$G(MAS(3))'=$$^W4CIBLKH&$G(MAS(20));&20        > iy`x gewl 'qn;
 ;$G(MAS(3))'=$$^W4CIBLKH&$G(MAS(20));&21                  >:my;
               ;$$CUSNAME;;
               ;$$CUSNAME;                    ceakl;
               ;$$CUSNAME;&13                >     ;
  ;$G(MAS(3))=$$^W4CIBLKH;        SODEXO :qihxk beq;
  ;$G(MAS(3))=$$^W4CIBLKH;&25          > :qihxk 'qn;
 ;$G(MAS(3))=$$^W4CIBLKH&$G(MAS(30));&30          > : dxag 'qn;
 ;$G(MAS(8));
 ;$G(MAS(6));        #&06 >%# dgpd
 ;$G(MAS(8));g"y #&07    ># dgpd iptl
 ;$G(MAS(8));g"y #&08    ># dgpd
 ;1;
 ;1;g"y #&15    ># k"dq;
 ;$G(@$$^W4PRM@("ASRITRA"));
 ;$G(@$$^W4PRM@("ASRITRA"));   &05        >:  dxzi;
 Q  ;
 ;
ASRE ;
 ;1;    &01            >  ;
 ;1;  #Credit Coupon#;
 ;1;#No. &02  > &10   >#;
 ;1;Order &11    >       ;
 ;1;Cust. Order &12     >;
 ;$G(MAS(3))'=$$^W4CIBLKH;Cust. No.: &03        >;
 ;$G(MAS(3))'=$$^W4CIBLKH;Name     :&04                  >;
               ;$$CUSNAME;In honor of              ;
               ;$$CUSNAME;&13                >     ;
  ;$G(MAS(3))=$$^W4CIBLKH;Type of card :SODEXO     ;
  ;$G(MAS(3))=$$^W4CIBLKH;Card No.  &25          > ;
 ;$G(MAS(3))=$$^W4CIBLKH&$G(MAS(30));Company No. &30          >;
 ;$G(MAS(8));
 ;$G(MAS(6));Discount #&06 >%#
 ;$G(MAS(8));Before Discount #&07    >#
 ;$G(MAS(8));Discount #&08    ># NIS
 ;1;
 ;1;Total #&15    ># NIS;
 ;$G(@$$^W4PRM@("ASRITRA"));
 ;$G(@$$^W4PRM@("ASRITRA"));Balance : &05        >;
 Q  ;
TMASR ;
 ;1;  &03       > gewl 'qn;
 ;1;#&04               >#
 ;1;
 ;1;#________:dnizg#;R;
 ;1;
 Q  ;
 ;
TMASRE ;
 ;1;Cust. No. &03       >;
 ;1;#&04               >#
 ;1;
 ;1;#Sign : ________#;R;
 ;1;
 Q  ;
 ;
HKB ;
 ;1;         #lawzd#;R;
 ;1;    &01            >  ;
 ;1;     &02     > qn dlaw;
 ;1;  &03       > gewl 'qn;
 ;1;&04               >:my;
 ;1;#&15    >#:lawzd;
 ;1;#&05    >#: dxzi;
 Q  ;
 ;
HKBE ;
 ;1; #Accepted# ;
 ;1;    &01            >    ;
 ;1;Receipt No. &02     >   ;
 ;1;Cust. No. &03       >   ;
 ;1;Name &04               >;
 ;1;Accepted :#&15     >#;
 ;1;Balance  :#&05     >#;
 Q  ;
 ;
TEL ;
 ;$$PCTIPCA^W4PRM;g"y#&98      >: tih#
 ;1;
 ;1;#  ________:lh#;R;
 ;1;#           TEL.#
 ;1;#  ________:dnizg#;R;
 ;1;#           SIGN.#
 Q  ;
 ;
TELE ;
 ;1;
 ;1;#Tel: __________#;
 ;1;
 ;1;#Sign __________#
 ;1;
 Q  ;
 ;
TLMTN ;
 ;1;#******************#
 ;1;
 ;1;#&01             >#
 ;1;
 ;1;# &03     > : xtqn#
 ;1;
 ;1; &05           > : dwtd zrye jix`z
 ;1;
 ;1;#             'akl#
 ;1;
 ;1;#&10            >#
 ;1;
 ;1;#  g"y &15    >#
 ;1;
 ;1;
 ;1; _________________ : witn znizg
 ;1;
 ;1;#******************#
 Q  ;
 ;
TLMTNE ;
 ;1;#******************#
 ;1;
 ;1;# Coupon Gift (change)#
 ;1;# No. &03     > #
 ;1;
 ;1;Issue Time &05           >
 ;1;
 ;1;#In honor of#
 ;1;#&10             >#
 ;1;
 ;1;#&15    > NIS#
 ;1;
 ;1;
 ;1;Sign of manager : ____________
 ;1;
 ;1;#******************#
 Q  ;
 ;
E1PC ;
 ;1;
 ;1;   # dtwd yelz #
 ;1;
 ;1;   #&05           >#
 ;1;   #&07            #
 ;1;   &10          > : drye jix`z
 ;1;
 ;1;&15                    > : wqrd my
 ;1;          &20          > : oetlh
 ;1; &25                   > : qihxk 'qn
 ;1; &30                   > : dxag my
 ;1; &35                   > : oeteqn 'qn
 ;1; &40                   > : dpnfd qn
 ;1;                    dtwd : i`xy` beq
 ;1;
 ;1; #&50       ># : dpnfd xign
 ;1; #&55       ># : caerl xign
 ;1;
 ;$G(MAS(1));
 ;$G(MAS(1));#________:lh#;R;
 ;$G(MAS(1));#         TEL.#
 ;$G(MAS(1));#________:dnizg#;R;
 ;$G(MAS(1));#         SIGN.#
 Q  ;
 ;
E1PCE ;
 ;1;
 ;1;   # Credit Coupon #
 ;1;
 ;1;   #&05           >#
 ;1;   #&07            #
 ;1;Issue Time : &10          >
 ;1;
 ;1;Business Name :
 ;1;   &15                    >
 ;1;Tel. &20          >
 ;1;Card No. &25                   >
 ;1;Comp. Name &30                   >
 ;1;Term. No. &35                    >
 ;1;Order No. &40                   >
 ;1;Credit Type : Credit
 ;1;
 ;1;Order Price #&50       >#
 ;1;Price to worker #&55       >#
 ;1;
 ;$G(MAS(1));
 ;$G(MAS(1));#Tel. ________#;
 ;$G(MAS(1));
 ;$G(MAS(1));#Sign ________#;
 ;$G(MAS(1));
 Q  ;
TLTKT ;
 ;1;#*****************#
 ;1;
 ;1;#    dqipk yelz    #
 ;1;
 ;1;
 ;1;#&10         >#
 ;1;
 ;1;
 ;1; _________________ : witn znizg
 ;1;
 ;1;#*****************#
 Q  ;
 ;
CIBML ;
 ;1;  &01              >  ;
 ;1;#oecren yelz#;R;
 ;1;#&10>#;
 ;1;  &03        > : gewl 'qn
 ;1;#&05            >#
 ;1;
 ;1;  &11      > : dpnfd 'qn;
 ;1;
 ;1;  &15      > : SODEXO-a dpnfd 'qn
 ;1;
 ;1;      &20  > : ogley 'qn
 ;1;
 ;1;g"y &25    > :   melyzl k"dq
 ;1;
 ;1;g"y &30    > :  zecewp itl dgpd
 ;1;
 ;1;g"y &35    > : mley
 Q  ;
 ;
M1PCHD ;
 ;1;
 ;1;  # n"ra qtihlen #
 ;1;
 ;1;#&05               #
 ;1;#&07               #
 ;1; #&06  #
 ;1;     &10           > : drye jix`z
 ;1;
 ;1;&15                  > :   wtq my
 ;1;        &20          > :    oetlh
 ;1;              &25    > : seqn 'qn
 ;1;              &30    > : dxag 'qn
 ;$L($G(MAS(32)));   &32              >  :    ynzyn
 ;$L($G(MAS(34)));         &34        >  :     mekq
 ;$L($G(MAS(36)));         &36        >  :aivwz zxzi
 ;$L($G(MAS(38)));         &38        >  :dzknq` 'qn
 Q  ;
 ;
M1PCFT ;
 ;1;#________:dnizg#;R;
 ;1;#         SIGN.#
 Q  ;
 ;
M1PCMSG ;
 ;1;#-------------------
 ;1;#       drced
 ;1;#-------------------
 Q  ;
 ;
V1PCHD ;
 ;1;
 ;1;  # n"ra cx`weile #
 ;1;    #&01        #
 ;1; #&06  #
 ;1;     &10           > : drye jix`z
 ;1;
 ;1;           &25    > : seqn 'qn
 ;1;           &30    > : dlert 'qn
 ;1;  &35             > : gewl my
 ;1;           &40    > : dxzi
 ;$G(MAS(45));           &45    > : mekq
 ;$G(MAS(50));           &50    > : dgpd
 ;$G(MAS(55))>0;
 ;$G(MAS(55))>0;           &55    > : dpnfd 'qn
 Q  ;
 ;
V1CB ;
 ;1;&02                          >
 ;1;                &71        > : lh
 ;1;     &77        >  .f.z,.t.g,.n.r
 ;$$MEUHAD^W4PRM;   &77        >  cge`n dyxen wqer
 ;1;;
 ;$L($G(MAS(9)));          #dpzn yelz#
 ;1;
 ;1;#&78  #
 ;1;#&03   > 'qn dlaw#
 ;1;
              ;1;              &05      > :   jix`z
              ;1;&08                    > :-n lawzd
 ;$L($G(MAS(9)));&09                    > :   zaehl
 ;1;
 ;1; #&07       ># : gewl 'qn
 ;1;
 ;$G(MAS(12));      &12         > :  onefna mley
 ;$G(MAS(23));      &23         > :    wiya mley
 ;$G(MAS(24));      &24         > : zi`wpa dxard
 ;1;
 ;$G(MAS(14));        &14       > :    `"ka mley
 ;$G(MAS(15));  &15             > :      `"k 'qn
 ;$L($G(MAS(16)));    &16           > :     dwqr beq
 ;$L($G(MAS(17)));    &17           > :    i`xy` beq
 ;$G(MAS(19));               &19> : minelyz xtqn
 ;$G(MAS(18));            &18   > :  oey`x melyz
 ;$G(MAS(20));           &20    > :  minelyz x`y
 ;$G(MAS(14));
 ;1;      #&25     ># :    k"dq
 Q  ;
 ;
DUMP ;
 ;1;&03                  >       :seqn   my
 ;1;       &05   >               :seqn xtqn
 ;1;       &08       >               :jix`z
 ;1;       &10  >                      :dry
 ;1;       &12   >        hxk`xyia wqr xtqn
 ;1;       &14    >           l`ka wqr xtqn
 ;1;       &16    >        qxpiica wqr xtqn
 ;1;       &18    >       .qw`.m`a wqr xtqn
 ;1;       &20    >    cx`w ine`la wqr xtqn
 ;1;
 ;1;       &22    >             `zknq` xtqn
 ;1;       &24    >               uaew xtqn
 ;1;
 ;1;&30>   &33      > daeg  lwy         kdq
 ;1;&35>   &37      > zekf  lwy         kdq
 ;1;=======================================
 ;1;
 ;1;&39>   &40      > daeg  lwy hxk`xyi kdq
 ;1;&58>   &60      > zekf  lwy hxk`xyi kdq
 ;1;=======================================
 ;1;
 ;1;&62>   &63      > daeg  lwy  .l.`.k kdq
 ;1;&64>   &65      > zekf  lwy  .l.`.k kdq
 ;1;=======================================
 ;1;
 ;1;&70>   &71      > daeg  lwy  qxpiic kdq
 ;1;&72>   &73      > zekf  lwy  qxpiic kdq
 ;1;=======================================
 ;1;
 ;1;&75>   &76      > daeg  lwy .qw`.n` kdq
 ;1;&77>   &78      > zekf  lwy .qw`.n` kdq
 ;1;=======================================
 ;1;
 ;1;&80>   &81      > daeg  lwy  cx`w.l kdq
 ;1;&82>   &83      > zekf  lwy  cx`w.l kdq
 ;1;=======================================
 ;1;
 Q  ;
 ;
DUMPE ;
 ;1;Terminal Name : &03                  >
 ;1;Terminal No.  :  &05     >
 ;1;Date          :       &08       >
 ;1;Time          :       &10  >
 ;1;Business No. in Isracard      &12     >
 ;1;Business No. in Visa          &14     >
 ;1;Business No. in Diners        &16     >
 ;1;Business No. in Am.Exp.       &18     >
 ;1;Business No. in Leumi         &20     >
 ;1;
 ;1;Reference No.                 &22     >
 ;1;File  No.                     &24     >
 ;1;
 ;1;Total credit &33       >      &30     >
 ;1;Total return &37       >      &35     >
 ;1;=======================================
 ;1;
 ;1;Isracard Total NIS debt  &40     > &39>
 ;1;Isracard Total NIS right &60     > &58>
 ;1;=======================================
 ;1;
 ;1;Visa Total NIS debt      &63     > &62>
 ;1;Visa Total NIS right     &65     > &64>
 ;1;=======================================
 ;1;
 ;1;Diners Total NIS debt    &71     > &70>
 ;1;Diners Total NIS right   &73     > &72>
 ;1;=======================================
 ;1;
 ;1;Am.Exp Total NIS debt    &76     > &75>
 ;1;Am.Exp.Total NIS right   &78     > &77>
 ;1;=======================================
 ;1;
 ;1;Leumi Total NIS debt     &81     > &80>
 ;1;Leumi Total NIS right    &83     > &82>
 ;1;=======================================
 ;1;
 Q  ;
 ;
CUSNAME(STAM) ; 
 N HZM S HZM=$$GETP^%W1PRM("HZM") I HZM<1 Q 0
 Q ($$TOCUSNAME^W4HZMST(HZM)'="")
 ;
 ;
HEAD ;
                  ;$$NIK;&03                  >
     ;$$SHORTNAME&'$$NIK;#&01                  >#
                      ;1;
     ;'$$SHORTNAME!$$NIK;&01                                  >
                      ;1;
                      ;1;&10        >:lh  &05                 >
                      ;1;                  &15        > : &12 >
               ;$$MEUHAD;        {16        } :cge`n dyxen wqer
                      ;1;
 Q  ;
 ;
NIK(STAM) ; 
 Q $$NIK^W4SHPORD 
 ;
SHORTNAME(STAM) ; 
 Q $$SHORTNAME^W4SHPORD 
 ;
MEUHAD(STAM) ; 
 Q $$MEUHAD^W4SHPORD 
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
