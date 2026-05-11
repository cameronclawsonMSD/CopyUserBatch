@ECHO OFF
TITLE User Folder Copier Program

::For Grabbing Username
SET /P user=Please enter your folder name:

::Makes folder
SET storageFolder=%USERPROFILE%\Desktop\%user%Backup
IF NOT EXIST %storageFolder% (MKDIR %storageFolder% & MKDIR %storageFolder%\Downloads & MKDIR %storageFolder%\Documents & MKDIR %storageFolder%\Pictures & MKDIR %storageFolder%\Desktop & MKDIR %storageFolder%\Pictures)
timeout /t 3 /nobreak
IF EXIST C:\Users\%user% (XCOPY C:\Users\%user%\Downloads %storageFolder%\Downloads /H /e /y /C & XCOPY C:\Users\%user%\Documents %storageFolder%\Documents /H /e /y /C & XCOPY C:\Users\%user%\Desktop %storageFolder%\Desktop /H /e /y /C & XCOPY C:\Users\%user%\Pictures %storageFolder%\Pictures /H /e /y /C)  ELSE (ECHO Not a correct location)

pause
