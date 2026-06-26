#!/bin/bash

SERVICE=cron

if systemctl is-active --quiet $SERVICE
then
	echo "$SERVICE Service: Running"
else
	echo "$SERVICE Service: Stopped"
fi

