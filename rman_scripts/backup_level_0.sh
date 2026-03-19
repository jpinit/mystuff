#!/bin/sh

# Specify a valid path to Oracle installation
export ORACLE_HOME=/app/oracle/product/19.3.0/dbhome_1
export PATH=/usr/local/bin:/bin:/usr/bin:/usr/local/sbin:/usr/sbin:$ORACLE_HOME/bin

# Oracle instance (SID) name that is being exported
export ORACLE_SID=testdb

export DATE=`date '+%Y-%m-%d'`
export NLS_DATE_FORMAT="YYYY-MM-DD HH24:MI:SS"

export HOST=`uname -n`

REPORT_RECIPIENT="\
test@gmail.com\
"

rman target=/ log=/app/oracle/work/scripts/log/level0_output/testdb_full_bck_${DATE}.log @/app/oracle/work/scripts/rman/backup_level_0.rman

cp /app/oracle/work/scripts/log/level0_output/testdb_full_bck_${DATE}.log /backup/oracle/testdb/rman/full


# --------------------------------------------------
# Email log file
cat /app/oracle/work/scripts/log/level0_output/testdb_full_bck_${DATE}.log | \
mailx -s "$HOST: RMAN Backup Level-0 Report" $REPORT_RECIPIENT

exit
