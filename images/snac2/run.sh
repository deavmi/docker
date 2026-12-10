#!/bin/bash

function init
{
	echo "$SNAC_BASEDIR" > /tmp/f.txt
	echo "$SNAC_BIND_ADDR" >> /tmp/f.txt
	echo "$SNAC_BIND_PORT" >> /tmp/f.txt
	echo "$SNAC_HOSTNAME" >> /tmp/f.txt
	echo "$SNAC_URL_PREFIX" >> /tmp/f.txt
	echo "$SNAC_ADMIN_EMAIL" >> /tmp/f.txt

	echo "Initializing the base directory at '$SNAC_BASEDIR'..."
	cat /tmp/f.txt | snac init
	echo "Initialization is done"
	rm /tmp/f.txt
}

# Check if the base directory exists
echo "Checking for base directory at '$SNAC_BASEDIR'..."
if [ ! -d "$SNAC_BASEDIR" ]
then
	init
fi

echo "Now starting snac..."
snac httpd "$SNAC_BASEDIR"
