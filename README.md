# DBA Automation – DBAD26

En simulerad databasdriftmiljö för kursen Automation och skripting.
Alla data, loggar och konfigurationsvärden är fiktiva. Ingen databashanterare behövs.

## Startfiler
- `logs/demo.log`: demonstrationslogg för lärarens exempel.
- `logs/database.log`: loggfil för studentens praktiska arbete.
- `config/database.conf`: simulerad konfiguration.
- `data/`: fiktiva CSV-filer för backupövningar.

## Körinstruktioner
Komplettera denna del med instruktioner för dina egna skript och playbooks under kursen.
Kör kommandon från projektets rotkatalog om inget annat anges.

--------------------
för att köra skript utan argument1, men MED argument2; sätt "" istället för argument1.
--------------------
- analyze-log.sh:

läser logs/database.log eller valfri loggfil och filtrerar resultat innehållandes 
'ERROR' (som standard) eller valfritt argument till reports/errors.txt.

bash scripts/analyze-log.sh <argument1> <argument2>
--------------------
- configure.sh

läser config/database.conf eller valfri konfigurationsfil och väljer mellan 'true/false' 
för inställningen 'backup_enabled=' genom ett argument ('true' eller 'false').


bash scripts/configure.sh <argument1> <argument2>
--------------------

Publicera aldrig autentiseringsuppgifter, känslig information eller verkliga personuppgifter.

## Log Analysis
