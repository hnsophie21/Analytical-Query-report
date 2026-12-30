--- Oracle SQL Script File to Create User Accounts: October 6th 2021	
--- This file can be used to setup Oracle Accounts in labs or on student machines
--- In order to run the commands below DBA level priviliges are required
--- Therefore login as system/system or as system/root for 2021 students in college labs

--- The only new command added is "alter profile DEFAULT" to prevent passwords expiring:

alter profile DEFAULT limit password_life_time UNLIMITED;
			
GRANT connect, resource, DBA TO HNUser identified BY HNUser;