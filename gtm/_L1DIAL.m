%L1DIAL(PORT,PHONE) ; [ 24.11.05 09:40 ] [ 01.02.04 13:41 ] [ 08.08.03 16:32 ] [
 D DELLOCK^%L2MOUSE($G(@$$^W4DEV@(PORT)))
 ZSY "/etc/ppp/ppp-on "_PHONE_" "_^[$$^%L1GLD]dev(PORT)
 U $P W !!,$S($ZSY:"ERROR "_$ZSY,1:"CONNECTION ESTABLISHED")
 Q
OFF
 ZSY "/etc/ppp/ppp-off"
 U $P W !!,$S($ZSY:"ERROR "_$ZSY,1:"CONNECTION CLOSED")
 Q
