#!/bin/bash

#gpg (gluprivacygaurd) in kalilinux
echo "This is simple file encryter and decrypter"
echo "please choose what you want to do: "

choice="Encrpyt Decrpyt"

select option in $choice; do
	if [ $REPLY = 1 ];
then 
	echo "you have selected Encryption"
	echo "enter file name"
	read file;
	gpg -c $file
	echo "The file has been encrpted"
else 
	echo "you have selected Decryption"
	echo "please enter the file name"
	read file2;
	gpg -d $file2
	echo "The file has been decrypted"
fi

done

