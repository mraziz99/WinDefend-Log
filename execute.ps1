$values = @(
  'Microsoft Defender Antivirus',              # 1  Product Name
  '4.18.26110.10',                             # 2  Product Version
  '{B3233ZF5-33XC-1D79-735D-978BQW11344B}',    # 3  Scan ID
  '2',                                         # 4  Scan Type Index
  'Antimalware',                               # 5  Scan Type
  '2',                                         # 6  Scan Parameters Index
  'Full Scan',                                 # 7  Scan Parameters
  'LAPTOP-BFED5T4',                           # 8  Domain
  'Your Laptop',                                      # 9  User
  'S-1-5-33',                                  # 10 SID
  '01',                                        # 11 Scan Time Hours
  '01',                                        # 12 Scan Time Minutes
  '14'                                         # 13 Scan Time Seconds
)

$payload = $values -join "`0"    # must be double quotes

New-WinEvent -ProviderName 'Microsoft-Windows-Windows Defender' -Id 1001 -Payload $payload -WarningAction SilentlyContinue
