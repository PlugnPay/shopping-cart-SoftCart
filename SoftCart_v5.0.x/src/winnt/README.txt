This is the README file for the Plugnpay Payment Solution
for Mercantec's Softcart for NT.  This application was
compiled with Microsoft VC++.

Copyright Plugnpay Technology Inc. 2000
Credits:
	Bryant Ibana
	Eric Mayer
	Chris Olsen

Included with this README are the following:

	pnpsoftcart.exe:
		The Plugnpay Application.

	SSLPostLib.dll:
		A library to perform secure transactions.

	pnpsoftcart.cfg
		The config file for use by the Plugnpay
		Application.  

	pnpsoftcart.tpl
		A template file used by Softcart.


Instructions:

	Step 1. Once the file is unzipped, copy or move all of the 
		files to the cgi-bin directory where Softcart
		resides.  The files are:
			pnpsoftcart.tpl
			pnpsoftcart.exe
			pnpsoftcart.cfg
			SSLPostLib.dll

	Step 2. Open the file pnpsoftcart.cfg with a text editor 
		(ex. Notepad).  Change the "publisher-email" to 
		where ever you need the confirmation email from 
		Plugnpay to be sent.  Now change the "publisher-name"
		to your Plugnpay username and "publisher-password"
		to the Remote Client Password from Merchant Admin.

		ex:

		publisher-name	myusername
		publisher-password	myremotepassword
		publisher-email	me@myserver.com

		There is one other field in this file called
		"mode".  Set it to "debug".  This will allow
		you to test your store with test credit cards
		provided to you by Plugnpay. 

		**Note**When setting the fields.  Please separate
			them with a tab.  DO NOT USE SPACES.

			ex: publisher-name<tab>myusername 

		When done, save the file.  Make sure you
		save it to the correct directory.  It should
		be in the cgi-bin directory.

		You can also comment lines out.  That is, allow
		you to place extra lines in the file without
		the Plugnpay Application reading it.  To do this,
		just place a semi-colon (;) at the begining of any
		line.  Comments can only be used on a per line
		basis.

	Step 3. Open your store config file.  This file is made by 
		the Softcart installation.  It should be named the
		same as your store.  With Softcart 5.0, the default
		might be called "scstore.cfg".  Once this is opened,
		you must place the following three lines in that
		file.
		
			CCAuthProgram	c:\www\cgi-bin\pnpsoftcart.exe
			CCAuthConfig	c:\www\cgi-bin\pnpsoftcart.cfg
			CCAuthTemplate	c:\www\cgi-bin\pnpsoftcart.tpl

		when placing these lines, please remember to use a 
		tab and not spaces.  

		**Note** The paths used in the examples should be 
			 replaced with the actual path to your 
			 cgi-bin directory.  Please be careful
			 with copying and pasting.  It could 
			 replace the tabs with spaces by accident.
			 Please be sure that there are tabs 
			 separating the key words from the paths
			 and not spaces.

		 When done editing, save this file.  Again, make sure 
		 you save it in your cgi-bin directory.

	Step 4. Make money.		