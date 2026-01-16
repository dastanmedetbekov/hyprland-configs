#!/bin/bash
uptime -p | sed 's/up /⏱️  /' | sed 's/,//'

