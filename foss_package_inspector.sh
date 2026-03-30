#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: [Your Name] | Course: Open Source Software
# checks if my chosen software is installed and shows some info about it

PACKAGE="python3"    # my chosen package - python

echo "================================"
echo "  FOSS Package Inspector"
echo "================================"
echo ""

# check if the package is installed using dpkg and grep
if dpkg -l | grep -q "^ii  $PACKAGE "; then
    echo "$PACKAGE is installed."
    echo ""

    # show version and some details
    dpkg -l | grep "^ii  $PACKAGE " | awk '{print "  Version: " $3}'
    echo ""

    # case statement - prints a one-line philosophy note about the package
    case $PACKAGE in
        python3)
            echo "  Python: open source at the heart of AI, web, and science"
            echo "  It uses a permissive license - PSF License"
            ;;
        mysql-server)
            echo "  MySQL: open source at the heart of millions of apps"
            ;;
        apache2)
            echo "  Apache: the web server that built the open internet"
            ;;
        firefox)
            echo "  Firefox: a nonprofit browser fighting for the open web"
            ;;
        *)
            echo "  No description found for this package."
            ;;
    esac
else
    echo "$PACKAGE is NOT installed."
    echo "You can install it with: sudo apt install $PACKAGE"
fi

echo ""
echo "================================"
