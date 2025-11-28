#!/bin/bash

choice=$(printf "Servermeow\nAWS EC2" | rofi -dmenu -i -p "SSH connect: ")

case "$choice" in
  "Servermeow") gnome-terminal -- bash -c "ssh -i ~/.keys/servermeowkey lena@192.168.0.19; exec bash" ;;
  "AWS EC2") gnome-terminal -- bash -c "ssh -i /home/lena/.keys/wikitouch.pem ec2-user@ec2-18-208-131-86.compute-1.amazonaws.com; exec bash" ;;
esac

