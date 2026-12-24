%L4GCH2 ;MDS;MSM GLOBAL CHANGE UTILITY HELP INFO [ 10/20/97  4:43 PM ]
 ;Copyright Micronetics Design Corp. @1990
 ;
 ;THIS ROUTINE WRITES THE HELP RESPONSES FOR THE
 ;GLOBAL CHANGE UTILS
 ;
 N ID,F S ID=$P($P($ZV,","),"-")
 S $Y=0 W !! F %I=0:1 S %X=$P($T(@("HLP"_%HLP)+%I),";",2) Q:%X="*"  D  Q:%X=94
 .F  S F=$F(%X,"@ID") Q:'F  S %X=$E(%X,1,F-4)_ID_$E(%X,F,$L(%X))
 .W %X,! I $Y>21 D CONT Q:%X=94  W #
 W "Enter <RETURN> to continue" R *%X F %Y=$X:-1:1 W $C(8,32,8)
 K %X,%Y Q
CONT W "Enter <RETURN> to continue, '^' to quit." R *%X F %Y=$X:-1:1 W *8,*32,*8
 Q
%HELP ;
HLP2 ;Enter '^' to back up to the previous question, or
 ;Enter '^Q' to exit, or
 ;Enter 'Y' or <RETURN> to create global, or enter 'N' to select another global.
 ;*
HLP3 ;Enter '^' or <RETURN> to back up to the previous question, or
 ;Enter '^Q' to exit, or
 ;Enter C-Collating Sequence, P-Protection, G-Global Growth,
 ;      J-Journaling, A-Allow/Prevent KILL
 ;or Enter the Option number.
 ;*
HLP4 ;Enter '^' or <RETURN> to back up to the previous question, or
 ;Enter '^Q' to exit, or
 ;Enter N-None, R-Read, RW-Read/Write, RWD-Read/Write/Delete
 ;or Enter the Protection number.
 ;
 ;None means that no access is possible to the class to be specified.
 ;Read means that the class can read the global, but not write or
 ;delete nodes.
 ;Read/Write means that the class can read from and write to the global.
 ;Read/Write/Delete means that the class can also delete nodes.
 ;*
HLP5 ;Enter '^' or <RETURN> to back up to the previous question, or
 ;Enter '^Q' to exit, or
 ;Enter the class of user that you wish to apply the protection
 ;previously entered as follows:  S-System, U-User, G-Group, W-World
 ;or Enter the Class number.
 ;
 ;To enter more than one class, separate by commas,
 ;i.e.  U,S <RETURN> or 4,1 <RETURN>  for User and System classes.
 ;
 ;The user classes are as defined as follows.
 ;
 ;System is the manager's UCI
 ;User is the UCI in which the global resides.
 ;Group is the set of all UCI's in this Volume Group.
 ;World is the set of all UCI's in other Volume Groups.
 ;
 ;Protection status is maintained in the following priority
 ;order: System,User,Group,World.  For example, if a global
 ;in the manager's UCI has no access for SYSTEM, but has RWD access
 ;for USER, a <PROT > error will be generated when this global
 ;is accessed from the manager's UCI.  In this example, when the global
 ;is accessed, @ID first checks the protection status for SYSTEM
 ;(MGR) and finds that no access is allowed.  Even though USER access
 ;is allowed, @ID preferentially uses the SYSTEM class protection
 ;status in determining global access.
 ;*
HLP6 ;Enter '^' to back up to the previous question, or
 ;Enter '^Q' to exit, or
 ;Enter N-Numeric, S-String
 ;*
HLP7 ;Enter '^' to back up to the previous question, or
 ;Enter '^Q' to exit, or
 ;Enter a Map Number for global growth.  The Map Number
 ;     can be specified as "Volume Number:Relative Map"
 ;     if the actual Map Number is not known, or
 ;Enter '0' to remove the global growth pointer.
 ;*
HLP8 ;Enter '^' to back up to the previous question, or
 ;Enter '^Q' to exit, or
 ;Select option 1 to journal selected global(s) regardless of the
 ; journal status for the UCI.
 ;Select option 2 to journal selected global(s) when the UCI
 ; is journalled.
 ;Select option 3 to disable journaling for the global(s)
 ; regardless of the journaling status for the UCI.
 ;*
HLP9 ;Enter '^' to back up to the previous question, or
 ;Enter '^Q' to exit, or
 ;Enter YES to prevent unsubscripted KILLs to the selected global(s), or
 ;Enter NO to allow unsubscripted KILLs (i.e., allow the global(s) to be deleted)
 ;*
