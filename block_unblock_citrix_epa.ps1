#jefferson2026
#Citrix Endpoint Analysis (EPA) client blocks
#Comment out the action you want to avoid and reverse and rerun to reverse action

########file read block-------------------###----------------

$E=@("epaclient.exe","nsepa.exe")
$E | % { icacls "C:\Program Files (x86)\Citrix\EPA\$_" /deny *S-1-5-32-545:(R) /c }

#Write-Output "Citrix EPA executables blocked"

#########file read unblock-------------------###----------------


$E=@("epaclient.exe","nsepa.exe")
$E | % { icacls "C:\Program Files (x86)\Citrix\EPA\$_" /remove:deny *S-1-5-32-545 /c }

#Write-Output "Citrix EPA executable restrictions removed."

#########network read block-------------------###----------------

$E=@("epaclient.exe","nsepa.exe")
$E | % { 
  netsh advfirewall firewall add rule name="Blk_EPA_$_" dir=out program="C:\Program Files (x86)\Citrix\EPA\$_" action=block
  netsh advfirewall firewall add rule name="Blk_EPA_$_" dir=in program="C:\Program Files (x86)\Citrix\EPA\$_" action=block
}

#Write-output "EPA network blocked"

##########network read unblock-------------------###----------------

$E=@("epaclient.exe","nsepa.exe")
$E | % { netsh advfirewall firewall delete rule name="Blk_EPA_$_" }

#Write-Output "network restrictions removed"


##########registry read block-------------------###----------------

$E=@("epaclient.exe","nsepa.exe")
$E | % { reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\$_" /v MitigationOptions /t REG_QWORD /d 0x1000 /f }

#Write-output "EPA registry read blocked"

##########registry read unblock-------------------###----------------

$E=@("epaclient.exe","nsepa.exe")
$E | % { reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\$_" /v MitigationOptions /f }

#write-output "EPA registry unblocked"



