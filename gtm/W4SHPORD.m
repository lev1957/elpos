W4SHPORD(CODSHP) ; [ 27.12.26 09:26 ] [ 03.11.26 11:23 ] [ 31.12.25 14:00 ] 
 N I,K,T,US; -- TEST
 ;;M ^AA("W4SHPORD","MS1")=%SCV("MS1")
 I $E(CODSHP,$L(CODSHP))'="E",$$^%W1LNG="E",'$D(NOPCLOAZ) S CODSHP=CODSHP_"E"
 K %SCV("MSHP") S K=0
 F I=1:1 S T=$T(@CODSHP+I) Q:T=""  Q:T["Q  ;"  D
 .S US=$P(T,";",2)
 .S US=$$SPA^%L1FRM(US)
 .I @US S K=K+1,%SCV("MSHP",K)=$P(T,";",3,20)
 Q
 ;
 ;
KOTMS ;
                      ;1;**************************************
                  ;$$NIK;{                  03}  
 ;1;
     ;$$SHORTNAME&'$$NIK;  {                01}
     ;'$$SHORTNAME!$$NIK;{                                  01}
                      ;1;
                      ;1;{10        }:lh  {                 05}
                      ;1;                  {15        } : {12 }
               ;$$MEUHAD;        {16        } :cge`n dyxen wqer
                      ;0;{81                                  }
                      ;1;
                      ;1;{25   } : dry {20      } : dqtcd jix`z
                      ;1;{27           } : xewn zwtd drye jix`z
                      ;1;
              ;$$MSPYOMM;?^                   ^?
              ;$$MSPYOMM;?^      {85}         ^?
              ;$$MSPYOMM;?^                   ^?
              ;$$MSPYOMM;
              ;$$MSPYOMM;
    ;$$HESHBON&$$BIGHBHD;#{                 35}#
   ;$$HESHBON&'$$BIGHBHD;          {               35}
            ;$$TOCUSNAME;                                 ceakl     
            ;$$TOCUSNAME; #{             31}#
            ;$$TOCUSNAME;
             ;'$$HESHBON; #{              35}#
 ;'$$HESHBON&'$D(P1HZHB1); # {30  }{40   }{33}#
            ;$$HESHBONIT;{                                  36}
             ; 
             ;'$$HESHBON; {                                 80}
                      ;1;
          ;'$$POS^W4MTAW;{                52} #{51 }#: ogley
           ;$$POS^W4MTAW;                     #{51 }#:  dtew
             ;'$$HESHBON;            #{57    }#:'qn dpnfd
          ;'$$POS^W4MTAW;                 #{53 }# micreq 'qn
                      ;1;
                      ;1;  -------------------------------------
                      ;1;
 Q  ;
 ;
 ;
KOT ;
                  ;1;**************************************
              ;$$NIK;{                 03}
 ;$$SHORTNAME&'$$NIK; #{               01}#
 ;1;
 ;'$$SHORTNAME!$$NIK;{                                  01}
                  ;1;
                  ;1;{10        }:lh  {                 05}
                  ;1;                   {15        }: {12 }
           ;$$MEUHAD;        {16        } :cge`n dyxen wqer
                  ;0;{                                  81}
                  ;1;
                  ;1;{25   } : dry {20       } : dwtd jix`z
                  ;1;     
    ;'$$ADSHAA^W4PRM;{27   } : dry {26     } : jix`zl onfed
     ;$$ADSHAA^W4PRM;   {27           } {26     } - l onfed
                  ;1;
        ;$$TOCUSNAME;                                 ceakl     
        ;$$TOCUSNAME; #{             31}#
        ;$$TOCUSNAME;
                  ;1;#{             35}#
         ;'$$HESHBON;#{30 }{40    }{33}#
        ;$$HESHBONIT;{                                  36}
                  ;1;
                  ;1;               {75        } : gewld lh
          ;$$COMPANY; {                      55} :  dxag my
     ;'$$MAZMINEQLAK!'$$TOCUSNAME;        {               59} :   oinfnd
         ;'$$HESHBON;         #{57     }# :'qn dpnfd 
                  ;1;
                  ;1; mekq :------- hixt xe`ze cew -------:
                  ;1;
 Q  ;
 ;
 ;
KOTE ;
                  ;1;**************************************
              ;$$NIK; #{03               }#
 ;$$SHORTNAME&'$$NIK; #{01               }#
 ;'$$SHORTNAME!$$NIK;{                                  01}
                  ;1;
                  ;1;{05                 } Tel:{10        }
                  ;1;{12 }: {15        }
           ;$$MEUHAD;United Business ID : {16             }
                  ;0;{                                  81}
                  ;1;
                  ;1;Issue Time {20       } {25   }
                  ;1;     
    ;'$$ADSHAA^W4PRM;Invited to Time {26       } {27      }
     ;$$ADSHAA^W4PRM;Invited to {26      } {27            }
                  ;1;
                  ;1;#{35             }#
         ;'$$HESHBON;#{33 }{40    }{30}#
                  ;1;Cust. Tel : {75        }
          ;$$COMPANY;Company Name {55                     }
     ;'$$MAZMINEQLAK;Cust. Name {               59}
         ;'$$HESHBON;Order No.        #{57     }#
                  ;1;
                  ;1;                                      1$
                  ;1; Code and Name of Dish :    Sum 
                  ;1; $1
 Q  ;
 ;
 ; 
KOTTM ;
      ;$$DELIS^W4PRM;
      ;$$DELIS^W4PRM;?^{               07}^?  
      ;$$DELIS^W4PRM;
                  ;1;#!!!!!!!!!!!!!!!!!!!#
  ;$$MSPYOM&$$NOIKOT;?                   
  ;$$MSPYOM&$$NOIKOT;?      { 85}        
  ;$$MSPYOM&$$NOIKOT;?                   
 ;$$MSPYOM&'$$NOIKOT;?^      { 85}        ^?  
           ;$$MSPYOM;
    ;0;$$WOLT&'$$IWOLT;?     {45   } : WOLT
    ;$$WOLT&$$IWOLT;?^    {45   } : WOLT ^?
    ;0;         ;$$WOLT;?
              ;$$NIK;{               03}
              ;$$NIK;
 ;$$SHORTNAME&'$$NIK;{               01}
 ;'$$SHORTNAME!$$NIK; {                                 01}
                  ;1;
                  ;1; {10        }:lh {                 05}
                  ;1;                    {15        }:{12 }
           ;$$MEUHAD;        {16        } :cge`n dyxen wqer
                  ;1;  {25     }:dry {20       }:dwtd jix`z
 ;1;
                  ;1;    #{             35}#
        ;$$DOCNUMBER;#{30  }  {40   }{33}#
        ;$$HESHBONIT;{                                  36}
        ;$$DOCNUMBER;
        ;$$TOCUSNAME;                                 ceakl     
        ;$$TOCUSNAME; #{             31}#
        ;$$TOCUSNAME;
      ;'$$CHECKERDAY&$G(@$$^W4PRM@("INVHZ"));^?{57    } :'qn dpnfd?^
      ;'$$CHECKERDAY&$G(@$$^W4PRM@("INVHZ"));
      ;'$$CHECKERDAY&'$G(@$$^W4PRM@("INVHZ"));#{57    } :'qn dpnfd#
      ;'$$CHECKERDAY&'$G(@$$^W4PRM@("INVHZ"));
       ;$$CHECKERDAY;          {57    } :'qn dpnfd
       ;$$CHECKERDAY;
 ;$$MKRDLV^W4HZMST(HZM)&'$$WOLT;#{         44}#: dpnfd xewn
 ;$$MKRDLV^W4HZMST(HZM)&'$$WOLT;#{45         }#
 ;$$MKRDLV^W4HZMST(HZM)&'$$WOLT;
 ;$$SAHHZMLK^W4PRM;  #{46   }# : gewl ly zepnfd k"dq
 ;$$SAHHZMLK^W4PRM;
 ;$$POOLED^W4HZMST(HZM);# ** zfkexn dpnfd **#
 ;$$POOLED^W4HZMST(HZM);
    ;'$$ADSHAA^W4PRM;          #: jix`zl onfed#
    ;'$$ADSHAA^W4PRM;      #{27  } {26     }#
     ;$$ADSHAA^W4PRM;   {27           } {26     } - l onfed
                  ;1;
          ;$$COMPANY;                 {         51} :  dxag 
          ;$$COMPANY;#{               32}#
         ;'$$COMPANY;                 {         51} : gewld
         ;'$$COMPANY;#{                55}#
                  ;1;
            ;$$IFTEL;   #{75        }# : gewld lh
           ;$$IFPELE;   #{77        }# :     ciip
     ;'$$MAZMINEQLAK;#{          59}# :  oinfnd
 ;$$MSLSD^W4PRM&'$$SDSAK^W4PRM;                #{53 }#  zegewl 'qn 
                  ;1;#{56               }#
       ;$$TAW&'$$WOLT;#         invr seqi`#
  ;'$$BAITDIRA&'$$TAW;#{               60}#
   ;$$BAITDIRA&'$$TAW;#{               60}#
   ;$$BAITDIRA&'$$TAW;      #{ 63}# :dxic #{ 61}# :zia
  ;$$CNISAKOMA&'$$TAW;      #{62 }# :dnew #{64}# :dqipk
             ;'$$TAW;  #{           65}# : xir
          ;$$AZOR&'$$TAW;                #{    67}# :xef`
 ;$$MSLSD^W4PRM&$$SDSAK^W4PRM;
 ;$$MSLSD^W4PRM&$$SDSAK^W4PRM;  #{53 } :  zeiwy 'qn #
 ;$L($G(%SCV("MS1",83)));
 ;$L($G(%SCV("MS1",83)));{                                  83}
 ;$L($G(%SCV("MS1",84)));{                                  84}
                  ;1;
                  ;1;  -------------------------------------
                  ;1; $1
 Q  ;
 ;
 ;
KOTTME ;
                  ;1; #!!!!!!!!!!!!!!!!!!!#
           ;$$MSPYOM;^?#{               85}#
              ;$$NIK; #{               03}#
 ;$$SHORTNAME&'$$NIK; #{               01}#
 ;'$$SHORTNAME!$$NIK;{                                  01}
                  ;1;{05                 } Tel:{10        }
                  ;1;{12 }: {15        }
           ;$$MEUHAD;United Business ID : {16             }
                  ;1;Issue Time {20       } {25   }
                  ;1;     
    ;'$$ADSHAA^W4PRM;Invited to Time {26       } {27      }
     ;$$ADSHAA^W4PRM;Invited to {26      } {27            }
                  ;1;    #{             35}#
                  ;1;#Order No. {57     }#
                  ;1; 
          ;$$COMPANY;Company {51                     }
          ;$$COMPANY;#{               32}#
         ;'$$COMPANY;Customer {         51}
         ;'$$COMPANY;#{               55}#
                  ;1;
                  ;1;Cust. Tel.  #{75        }#
                  ;1;Mobile : #{77        }#
          ;$$COMPANY;Cust. Name : #{          59}#
      ;$$MSLSD^W4PRM;Diners : #{53 }#
                  ;1;
                  ;1; #{56               }#
                  ;1; #{60               }#
 ;$$CNISAKOMA&'$$TAW;Floor #{62 }# Entrance :#{64 }#
             ;'$$TAW;Sity #{           65}#
      ;$$AZOR&'$$TAW;District : #{     67}#
                  ;1;
                  ;1;{                                  83}
                  ;1;{                                  84}
                  ;1;  -------------------------------------
                  ;1; $1
 Q  ;
 ;
 ;
KOTTMS ;
                  ;1;#!!!!!!!!!!!!!!!!!!!#
  ;$$MSPYOM&$$NOIKOT;?                   
  ;$$MSPYOM&$$NOIKOT;?      { 85}        
  ;$$MSPYOM&$$NOIKOT;?                   
 ;$$MSPYOM&'$$NOIKOT;?^                   ^?
 ;$$MSPYOM&'$$NOIKOT;?^      { 85}        ^?  
 ;$$MSPYOM&'$$NOIKOT;?^                   ^?
           ;$$MSPYOM;                   
              ;$$NIK;{               03}
 ;$$SHORTNAME&'$$NIK;{               01}
 ;'$$SHORTNAME!$$NIK; {                                 01}
                  ;1; {10        }:lh {                 05}
                  ;1;                    {15        }:{12 }
           ;$$MEUHAD;        {16        } :cge`n dyxen wqer
                  ;1;  {25     }:dry {20       }:dwtd jix`z
                  ;1;
                  ;1;    #{             35}#
        ;$$DOCNUMBER;#{30  }  {40   }{33}#
        ;$$HESHBONIT;{                                  36}
        ;$$DOCNUMBER;
      ;'$$CHECKERDAY&$G(@$$^W4PRM@("INVHZ"));^?{57    } :'qn dpnfd?^
      ;'$$CHECKERDAY&$G(@$$^W4PRM@("INVHZ"));
      ;'$$CHECKERDAY&'$G(@$$^W4PRM@("INVHZ"));#{57    } :'qn dpnfd#
      ;'$$CHECKERDAY&'$G(@$$^W4PRM@("INVHZ"));
       ;$$CHECKERDAY;         {57    } :'qn dpnfd
       ;$$CHECKERDAY;
 ;$$MKRDLV^W4HZMST(HZM)&'$$WOLT;#{         44}#: dpnfd xewn
 ;$$MKRDLV^W4HZMST(HZM)&'$$WOLT;#{               45}#
 ;$$MKRDLV^W4HZMST(HZM)&'$$WOLT;
 ;$$POOLED^W4HZMST(HZM);# ** zfkexn dpnfd **#
 ;$$POOLED^W4HZMST(HZM);
    ;'$$ADSHAA^W4PRM;          #: jix`zl onfed#
    ;'$$ADSHAA^W4PRM;      #{27  } {26     }#
     ;$$ADSHAA^W4PRM;   {27           } {26     } - l onfed
                  ;1;
          ;$$COMPANY;                 {         51} :  dxag 
          ;$$COMPANY;#{               32}#
         ;'$$COMPANY;                               : gewld
         ;'$$COMPANY;#{               55}#
            ;$$IFTEL;   #{75        }# : gewld lh
           ;$$IFPELE;   #{77        }# :     ciip
          ;$$COMPANY;#{          59}# :  oinfnd
      ;$$MSLSD^W4PRM;                #{53 }#  zegewl 'qn 
                  ;1; #{56               }#
              ;$$TAW;#          invr seqi`#
             ;'$$TAW;#{                60}#
             ;'$$TAW;  #{           65}# : xir
              ;$$TAW;  #{           65}#
             ;'$$TAW;      #{ 63}# :dxic #{ 61}# :zia
 ;$$CNISAKOMA&'$$TAW;      #{62 }# :dnew #{64}# :dqipk
      ;$$AZOR&'$$TAW;                #{    67}# :xef`
                  ;1;{                                  83}
                  ;1;{                                  84}
                  ;1;  -------------------------------------
                  ;1; $1
 Q  ;
 ;
KOTMSE ;
                  ;1;**************************************
              ;$$NIK; #{03               }#
        ;$$SHORTNAME;  {01               }
       ;'$$SHORTNAME;{01                                  }
                  ;1;
                  ;1;{                 05} TEL:{10        }
                  ;1;Business ID : {15        }
           ;$$MEUHAD;United Business ID {16       }
                  ;1;{81                     }
                  ;1;Date {20      }   Time {25  }
           ;$$MSPYOM; #{             85}#
                  ;1;
                  ;1;{                         35}
         ;'$$HESHBON; #{33}{40   }{30  }#
         ;'$$HESHBON; {                                 80}
                  ;1;
      ;'$$POS^W4MTAW;Table     : #{51 }#
       ;$$POS^W4MTAW;POS Number: #{51 }#
         ;'$$HESHBON;Order No. : #{57    }#
      ;'$$POS^W4MTAW;Custs No. : #{53 }#
                  ;1;{                                  83}
                  ;1;{                                  84}
                  ;1;                                      1$
                  ;1;-------  Dish Name  ---------: Sum 
                  ;1; $1
 Q  ;
 ;
HD ;
                      ;1;**************************************
                  ;$$NIK;{                  03}  
     ;$$SHORTNAME&'$$NIK;  {                01}
     ;'$$SHORTNAME!$$NIK;{                                  01}
                      ;1;
                      ;1;{10        }:lh  {                 05}
                      ;1;                  {15        } : {12 }
 Q  ;
 ;
SHORTNAME(STAM) ;
 N A S A=$G(%SCV("MS","NESEK"))
 S A=$$RPL^%L1FRM(A,$G(%MDP("BB")),"")
 S A=$$RPL^%L1FRM(A,$G(%MDP("B")),"")
 S A=$$RPL^%L1FRM(A,$G(%MDP("N")),"")
 I $L(A)<21 Q 1
 Q 0
 ;
NIK(STAM) ;
 N A S A=$$SPA^%L1FRM($TR($G(@$$^W4PL@("ESEK",1.5)),"#_",""))
 Q $L(A)
 ;
HESHBON(STAM);
 I $D(P1HZHB1),P1HZHB1'="M",P1HZHB1'="R" Q 1
 Q 0
 ;
HESHBONIT(STAM);
 I $D(P1HZHB),$$SHUL^W4HZMST(HZM) Q 1
 Q 0
 ;
SHULHN(STAM);
 Q $L($$^W4SHULHN(NMB))>0
 ;
BIGHBHD(STAM) ;
 Q $G(@$$^W4PRM@("BIGHBHD"))
 ;
MSPYOM(STAM)
 I $G(@$$^W4PRM@("MSPYOM")) Q 1
 Q 0
 ;
MSPYOMM(STAM)
 I $G(@$$^W4PRM@("MSPYOMM"))&$$MSPYOM Q 1
 Q 0
 ;
LKHN1(STAM) ;
 I '$G(HZM) Q 0
 I $$LKHN1^W4HZMST(HZM)?.P Q 0
 Q 1
 ;
MEUHAD(STAM) ;
 Q $$MEUHAD^W4PRM
 ;
TOCUSNAME(STAM) ;
 N TOCUSNAME S TOCUSNAME=$$TOCUSNAME^W4HZMST(HZM)
 ;;I $$SPA^%L1FRM(TOCUSNAME)=$$SPA^%L1FRM($$NAME^W4HZMST(HZM)) Q 0  ; -- 28.07.24 -> COMMENT
 Q (TOCUSNAME'="")
 ;
TAW(STAM) ; 
 Q $$TAKEAWAY^W4HZMST(HZM)
 ;
COMPANY(STAM) ; 
 Q $$COMP^W4HZMST(HZM)'?.P
 ;
MAZMIN(STAM) ; 
 Q $$MAZMIN^W4HZMST(HZM)'?.P
 ;
CNISAKOMA(STAM) ; 
 I $$CNISA^W4HZMST(HZM)'=""!($$KOMA^W4HZMST(HZM)'="") Q 1
 Q 0
 ;
AZOR(STAM) ; 
 Q ($$SCV(67)'="")
 I $$AZOR^W4HZMST(HZM)'="" Q 1
 Q 0 
 ;
SCV(N) ;
 Q $$SPA^%L1FRM($G(%SCV("MS1",N)))
 ;
SCVL(N) ;
 Q $L($$SCV(N))
 ;
MAZMINEQLAK(STAM) ; 
 ;;I $G(CODSHP)="MSLKZR" Q 0
 I $$COMPANY,$E($G(CODSHP),1,5)="KOTTM" Q $$SCV(32)=$$SCV(59)
 I $$SCV(59)=$$SCV(55) Q 1
 I $L($$SCV(31)),$$SCV(59)=$$SCV(31) Q 1
 Q 0
 ;
CHECKERDAY(STAM) ; 
 I $$CHECKER&$$MSPYOM Q 1 
 Q 0 
 ;
CHECKER(STAM) ;
 Q ($G(P1HZHB1)="M")
 ;
DOCNUMBER(STAM)
 I '$$HESHBON,'$$CHECKER Q 1
 Q 0
 ;
IFTEL(STAM) ; 
 Q $$SCV(75)'?.P
 ;
IFPELE(STAM) ; 
 Q ($TR($$SCV(75),"-+","")'=$TR($$SCV(77),"-+",""))&($$SCV(77)'?.P)
 ;
NOIKOT(STAM) ; 
 I $$IWOLT Q 1
 Q $$NOIKOT^W4PRM 
 ;
WOLT() ; 
 Q $$WOLT^W4HZPCHD(HZM)
 ;
IWOLT(STAM) ; 
 Q $$IWOLT^W4PRM 
 ;
 ;
MSLKZR ; 
  ;$$MSPYOM&$$NOIKOT;?                   
  ;$$MSPYOM&$$NOIKOT;?      { 85}        
  ;$$MSPYOM&$$NOIKOT;?                   
 ;$$MSPYOM&'$$NOIKOT;?^      { 85}        ^?  
           ;$$MSPYOM;
    ;0;$$WOLT&'$$IWOLT;?     {45   } : WOLT
    ;0;$$WOLT&$$IWOLT;?^    {45   } : WOLT ^?
    ;0;       ;$$WOLT;?
                  ;1;  {25     }:dry {20       }:dwtd jix`z
 ;1;
                  ;1;    #{             35}#
        ;$$DOCNUMBER;#{30  }  {40   }{33}#
        ;$$DOCNUMBER;
        ;$$TOCUSNAME;                                 ceakl     
        ;$$TOCUSNAME; #{             31}#
        ;$$TOCUSNAME;
      ;'$$CHECKERDAY&$G(@$$^W4PRM@("INVHZ"));^?{57    } :'qn dpnfd?^
      ;'$$CHECKERDAY&$G(@$$^W4PRM@("INVHZ"));
      ;'$$CHECKERDAY&'$G(@$$^W4PRM@("INVHZ"));#{57    } :'qn dpnfd#
      ;'$$CHECKERDAY&'$G(@$$^W4PRM@("INVHZ"));
       ;$$CHECKERDAY;          {57    } :'qn dpnfd
       ;$$CHECKERDAY;
 ;$$MKRDLV^W4HZMST(HZM)&'$$WOLT;#{         44}#: dpnfd xewn
 ;$$MKRDLV^W4HZMST(HZM)&'$$WOLT;#{45         }#
 ;$$MKRDLV^W4HZMST(HZM)&'$$WOLT;
 ;$$SAHHZMLK^W4PRM;  #{46   }# : gewl ly zepnfd k"dq
 ;$$SAHHZMLK^W4PRM;
 ;$$POOLED^W4HZMST(HZM);# ** zfkexn dpnfd **#
 ;$$POOLED^W4HZMST(HZM);
    ;'$$ADSHAA^W4PRM;          #: jix`zl onfed#
    ;'$$ADSHAA^W4PRM;      #{27  } {26     }#
     ;$$ADSHAA^W4PRM;   {27           } {26     } - l onfed
                  ;1;
          ;$$COMPANY;                 {         51} :  dxag 
          ;$$COMPANY;#{               32}#
                  ;1;
            ;$$IFTEL;   #{75        }# : gewld lh
           ;$$IFPELE;   #{77        }# :     ciip
     ;'$$MAZMINEQLAK;#{          59}# :  oinfnd
 ;$$MSLSD^W4PRM&'$$SDSAK^W4PRM;                #{53 }#  zegewl 'qn 
                  ;1;#{56               }#
                     ;$$TAW;#         invr seqi`#
  ;'$$BAITDIRA&'$$TAW;#{               60}#
   ;$$BAITDIRA&'$$TAW;#{               60}#
   ;$$BAITDIRA&'$$TAW;      #{ 63}# :dxic #{ 61}# :zia
  ;$$CNISAKOMA&'$$TAW;      #{62 }# :dnew #{64}# :dqipk
             ;'$$TAW;  #{           65}# : xir
          ;$$AZOR&'$$TAW;                #{    67}# :xef`
 ;$$MSLSD^W4PRM&$$SDSAK^W4PRM;
 ;$$MSLSD^W4PRM&$$SDSAK^W4PRM;  #{53 } :  zeiwy 'qn #
 ;$L($G(%SCV("MS1",83)));
 ;$L($G(%SCV("MS1",83)));{                                  83}
 ;$L($G(%SCV("MS1",84)));{                                  84}
                  ;1;
                  ;1;  -------------------------------------
                  ;1; $1
 Q  ;
 ;
BAITDIRA() ; 
 I $G(@$$^W4PRM@("NOPCADR")) Q 0
 Q $$BAITDIRA^W4PRM 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


