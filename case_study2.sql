SQL> desc customer
 Name                                                                                                              Null?    Type
 ----------------------------------------------------------------------------------------------------------------- -------- ----------------------------------------------------------------------------
 CUSTOMER_ID                                                                                                       NOT NULL NUMBER
 NAME                                                                                                              NOT NULL VARCHAR2(25)
 EMAIL                                                                                                                      VARCHAR2(15)
 PHONE                                                                                                             NOT NULL NUMBER(10)
 ADDRESS                                                                                                           NOT NULL VARCHAR2(50)

SQL> insert into customer values(&customer,'&name','&email',&phone,'&address');
Enter value for customer: 50
Enter value for name: sneha
Enter value for email: sne@56gamil.com
Enter value for phone: 2562429512
Enter value for address: hills socity
old   1: insert into customer values(&customer,'&name','&email',&phone,'&address')
new   1: insert into customer values(50,'sneha','sne@56gamil.com',2562429512,'hills socity')

1 row created.

SQL> /
Enter value for customer: 60
Enter value for name: priyanka
Enter value for email: pri@gamil.com
Enter value for phone: 8956451542
Enter value for address: 3,krishna vidik socity
old   1: insert into customer values(&customer,'&name','&email',&phone,'&address')
new   1: insert into customer values(60,'priyanka','pri@gamil.com',8956451542,'3,krishna vidik socity')

1 row created.

SQL> /
Enter value for customer: 70
Enter value for name: nikhil
Enter value for email: nik@gamil.com
Enter value for phone: 5614789517
Enter value for address: golden socity
old   1: insert into customer values(&customer,'&name','&email',&phone,'&address')
new   1: insert into customer values(70,'nikhil','nik@gamil.com',5614789517,'golden socity')

1 row created.

SQL> /
Enter value for customer: 80
Enter value for name: mihir
Enter value for email: hir@12gamil.com
Enter value for phone: 8576148465
Enter value for address: dildrone socity
old   1: insert into customer values(&customer,'&name','&email',&phone,'&address')
new   1: insert into customer values(80,'mihir','hir@12gamil.com',8576148465,'dildrone socity')

1 row created.

SQL> /
Enter value for customer: 90
Enter value for name: nikita
Enter value for email: neek@gamil.com
Enter value for phone: 8945764526
Enter value for address: jivuyk socity
old   1: insert into customer values(&customer,'&name','&email',&phone,'&address')
new   1: insert into customer values(90,'nikita','neek@gamil.com',8945764526,'jivuyk socity')

1 row created.

SQL> /
Enter value for customer: 100
Enter value for name: sumit
Enter value for email: sumi@gamil.com
Enter value for phone: 7895124789
Enter value for address: crown village socity
old   1: insert into customer values(&customer,'&name','&email',&phone,'&address')
new   1: insert into customer values(100,'sumit','sumi@gamil.com',7895124789,'crown village socity')

1 row created.

SQL> select * from customer;

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         10 reeta                     reeta@123       1234562514 devand socity                                                                                                                          
         20 aarti                     arti@421        2545145623 rameshwar hills society                                                                                                                
         30 santosh                   san23@host.com  4732152947 jogeswari appartment                                                                                                                   
         40 rohit                     ro@562gi.com    2578944752 joyeshwari appartment                                                                                                                  
         50 sneha                     sne@56gamil.com 2562429512 hills socity                                                                                                                           
         60 priyanka                  pri@gamil.com   8956451542 3,krishna vidik socity                                                                                                                 
         70 nikhil                    nik@gamil.com   5614789517 golden socity                                                                                                                          
         80 mihir                     hir@12gamil.com 8576148465 dildrone socity                                                                                                                        
         90 nikita                    neek@gamil.com  8945764526 jivuyk socity                                                                                                                          
        100 sumit                     sumi@gamil.com  7895124789 crown village socity                                                                                                                   

10 rows selected.

SQL> update customer
  2  set email='rita@45gamil.com' where customer_id=10;
set email='rita@45gamil.com' where customer_id=10
          *
ERROR at line 2:
ORA-12899: value too large for column "HR"."CUSTOMER"."EMAIL" (actual: 16, maximum: 15) 


SQL> update customer
  2  set email='rit@45gamil.com' where customer_id=10;

1 row updated.

SQL> update customer
  2  set email='arti@gamil.com' where customer_id=20;

1 row updated.

SQL> update customer
  2  set email='san@gamil.com' where customer_id=30;

1 row updated.

SQL> update customer
  2  set email='ro@58gamil.com' where customer_id=40;

1 row updated.

SQL> select * from customer;

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         10 reeta                     rit@45gamil.com 1234562514 devand socity                                                                                                                          
         20 aarti                     arti@gamil.com  2545145623 rameshwar hills society                                                                                                                
         30 santosh                   san@gamil.com   4732152947 jogeswari appartment                                                                                                                   
         40 rohit                     ro@58gamil.com  2578944752 joyeshwari appartment                                                                                                                  
         50 sneha                     sne@56gamil.com 2562429512 hills socity                                                                                                                           
         60 priyanka                  pri@gamil.com   8956451542 3,krishna vidik socity                                                                                                                 
         70 nikhil                    nik@gamil.com   5614789517 golden socity                                                                                                                          
         80 mihir                     hir@12gamil.com 8576148465 dildrone socity                                                                                                                        
         90 nikita                    neek@gamil.com  8945764526 jivuyk socity                                                                                                                          
        100 sumit                     sumi@gamil.com  7895124789 crown village socity                                                                                                                   

10 rows selected.

SQL> commit
  2  /

Commit complete.

SQL> select * from account;

 ACCOUNTID CUSTOMER_ID ACCOUNT_TYPE            BALANCE                                                                                                                                                  
---------- ----------- -------------------- ----------                                                                                                                                                  
       100          10 saving                    50000                                                                                                                                                  
       101          20 saving                    25000                                                                                                                                                  
       102          30 current                   66000                                                                                                                                                  
       103          40 saving                    90000                                                                                                                                                  

SQL> insert into account values(&account_id,&customer_id,'&account_type',&balance);
Enter value for account_id: 104
Enter value for customer_id: 100
Enter value for account_type: current
Enter value for balance: 55000
old   1: insert into account values(&account_id,&customer_id,'&account_type',&balance)
new   1: insert into account values(104,100,'current',55000)

1 row created.

SQL> /
Enter value for account_id: 105
Enter value for customer_id: 20
Enter value for account_type: saving
Enter value for balance: 45000
old   1: insert into account values(&account_id,&customer_id,'&account_type',&balance)
new   1: insert into account values(105,20,'saving',45000)

1 row created.

SQL> /
Enter value for account_id: 106
Enter value for customer_id: 60
Enter value for account_type: saving
Enter value for balance: 78000
old   1: insert into account values(&account_id,&customer_id,'&account_type',&balance)
new   1: insert into account values(106,60,'saving',78000)

1 row created.

SQL> /
Enter value for account_id: 107
Enter value for customer_id: 50
Enter value for account_type: current
Enter value for balance: 20000
old   1: insert into account values(&account_id,&customer_id,'&account_type',&balance)
new   1: insert into account values(107,50,'current',20000)

1 row created.

SQL> /
Enter value for account_id: 108
Enter value for customer_id: 80
Enter value for account_type: 15000
Enter value for balance: /
old   1: insert into account values(&account_id,&customer_id,'&account_type',&balance)
new   1: insert into account values(108,80,'15000',/)
insert into account values(108,80,'15000',/)
                                          *
ERROR at line 1:
ORA-00936: missing expression 


SQL> /
Enter value for account_id: 108
Enter value for customer_id: 80
Enter value for account_type: saving
Enter value for balance: 15000
old   1: insert into account values(&account_id,&customer_id,'&account_type',&balance)
new   1: insert into account values(108,80,'saving',15000)

1 row created.

SQL> /
Enter value for account_id: 109
Enter value for customer_id: 90
Enter value for account_type: current
Enter value for balance: //
old   1: insert into account values(&account_id,&customer_id,'&account_type',&balance)
new   1: insert into account values(109,90,'current',//)
insert into account values(109,90,'current',//)
                                            *
ERROR at line 1:
ORA-00936: missing expression 


SQL> 109
SP2-0226: Invalid line number 
SQL> /
Enter value for account_id: 109
Enter value for customer_id: saving
Enter value for account_type: 
Enter value for balance: 
old   1: insert into account values(&account_id,&customer_id,'&account_type',&balance)
new   1: insert into account values(109,saving,'',)
insert into account values(109,saving,'',)
                                         *
ERROR at line 1:
ORA-00936: missing expression 


SQL> /
Enter value for account_id: 109
Enter value for customer_id: 100
Enter value for account_type: saving
Enter value for balance: 50000
old   1: insert into account values(&account_id,&customer_id,'&account_type',&balance)
new   1: insert into account values(109,100,'saving',50000)

1 row created.

SQL> select * from account;

 ACCOUNTID CUSTOMER_ID ACCOUNT_TYPE            BALANCE                                                                                                                                                  
---------- ----------- -------------------- ----------                                                                                                                                                  
       100          10 saving                    50000                                                                                                                                                  
       101          20 saving                    25000                                                                                                                                                  
       102          30 current                   66000                                                                                                                                                  
       103          40 saving                    90000                                                                                                                                                  
       104         100 current                   55000                                                                                                                                                  
       105          20 saving                    45000                                                                                                                                                  
       106          60 saving                    78000                                                                                                                                                  
       107          50 current                   20000                                                                                                                                                  
       108          80 saving                    15000                                                                                                                                                  
       109         100 saving                    50000                                                                                                                                                  

10 rows selected.

SQL> commit;

Commit complete.

SQL> desc transactions;
 Name                                                                                                              Null?    Type
 ----------------------------------------------------------------------------------------------------------------- -------- ----------------------------------------------------------------------------
 TRANSACTION_ID                                                                                                    NOT NULL NUMBER
 ACCOUNT_ID                                                                                                                 NUMBER
 TDATE                                                                                                             NOT NULL DATE
 AMOUNT                                                                                                            NOT NULL NUMBER
 TRANSACTION_TYPE                                                                                                  NOT NULL VARCHAR2(20)

SQL> insert into transactions values(&traction_id,&account_id,'&date',&amount,'&transaction_type');
Enter value for traction_id: 201
Enter value for account_id: 100
Enter value for date: 20-AUG-16
Enter value for amount: 2000
Enter value for transaction_type: CREDIT
old   1: insert into transactions values(&traction_id,&account_id,'&date',&amount,'&transaction_type')
new   1: insert into transactions values(201,100,'20-AUG-16',2000,'CREDIT')

1 row created.

SQL> /
Enter value for traction_id: 202
Enter value for account_id: 102
Enter value for date: 20-JUN-22
Enter value for amount: 5000
Enter value for transaction_type: DEPOSIT
old   1: insert into transactions values(&traction_id,&account_id,'&date',&amount,'&transaction_type')
new   1: insert into transactions values(202,102,'20-JUN-22',5000,'DEPOSIT')

1 row created.

SQL> /
Enter value for traction_id: 203
Enter value for account_id: 101
Enter value for date: 02-FEB-23
Enter value for amount: 5000
Enter value for transaction_type: CREDIT
old   1: insert into transactions values(&traction_id,&account_id,'&date',&amount,'&transaction_type')
new   1: insert into transactions values(203,101,'02-FEB-23',5000,'CREDIT')

1 row created.

SQL> /
Enter value for traction_id: 204
Enter value for account_id: 103
Enter value for date: 05-JUN-21
Enter value for amount: 2300
Enter value for transaction_type: DEBITE
old   1: insert into transactions values(&traction_id,&account_id,'&date',&amount,'&transaction_type')
new   1: insert into transactions values(204,103,'05-JUN-21',2300,'DEBITE')

1 row created.

SQL> /
Enter value for traction_id: 205
Enter value for account_id: 104
Enter value for date: 10-DEC-14
Enter value for amount: 3000
Enter value for transaction_type: CREDIT
old   1: insert into transactions values(&traction_id,&account_id,'&date',&amount,'&transaction_type')
new   1: insert into transactions values(205,104,'10-DEC-14',3000,'CREDIT')

1 row created.

SQL> /
Enter value for traction_id: 206
Enter value for account_id: 105
Enter value for date: 13-JAN-20
Enter value for amount: 6000
Enter value for transaction_type: DEBIT
old   1: insert into transactions values(&traction_id,&account_id,'&date',&amount,'&transaction_type')
new   1: insert into transactions values(206,105,'13-JAN-20',6000,'DEBIT')

1 row created.

SQL> /
Enter value for traction_id: 207
Enter value for account_id: 106
Enter value for date: 18-MAY-22
Enter value for amount: 450
Enter value for transaction_type: CREDIT
old   1: insert into transactions values(&traction_id,&account_id,'&date',&amount,'&transaction_type')
new   1: insert into transactions values(207,106,'18-MAY-22',450,'CREDIT')

1 row created.

SQL> /
Enter value for traction_id: 208
Enter value for account_id: 108
Enter value for date: 19-APR-14
Enter value for amount: 600
Enter value for transaction_type: DEBIT
old   1: insert into transactions values(&traction_id,&account_id,'&date',&amount,'&transaction_type')
new   1: insert into transactions values(208,108,'19-APR-14',600,'DEBIT')

1 row created.

SQL> /
Enter value for traction_id: 209
Enter value for account_id: 109
Enter value for date: 06-FEB-12
Enter value for amount: 5000
Enter value for transaction_type: CREDIT
old   1: insert into transactions values(&traction_id,&account_id,'&date',&amount,'&transaction_type')
new   1: insert into transactions values(209,109,'06-FEB-12',5000,'CREDIT')

1 row created.

SQL> SELECT * FROM TRANSACTIONS;

TRANSACTION_ID ACCOUNT_ID TDATE         AMOUNT TRANSACTION_TYPE                                                                                                                                         
-------------- ---------- --------- ---------- --------------------                                                                                                                                     
           201        100 20-AUG-16       2000 CREDIT                                                                                                                                                   
           202        102 20-JUN-22       5000 DEPOSIT                                                                                                                                                  
           203        101 02-FEB-23       5000 CREDIT                                                                                                                                                   
           204        103 05-JUN-21       2300 DEBITE                                                                                                                                                   
           205        104 10-DEC-14       3000 CREDIT                                                                                                                                                   
           206        105 13-JAN-20       6000 DEBIT                                                                                                                                                    
           207        106 18-MAY-22        450 CREDIT                                                                                                                                                   
           208        108 19-APR-14        600 DEBIT                                                                                                                                                    
           209        109 06-FEB-12       5000 CREDIT                                                                                                                                                   

9 rows selected.

SQL> insert into transactions values(210,100,'06-MAR-12',4000,'CREDIT')
  2  /

1 row created.

SQL> SELECT * FROM TRANSACTIONS;

TRANSACTION_ID ACCOUNT_ID TDATE         AMOUNT TRANSACTION_TYPE                                                                                                                                         
-------------- ---------- --------- ---------- --------------------                                                                                                                                     
           201        100 20-AUG-16       2000 CREDIT                                                                                                                                                   
           202        102 20-JUN-22       5000 DEPOSIT                                                                                                                                                  
           203        101 02-FEB-23       5000 CREDIT                                                                                                                                                   
           204        103 05-JUN-21       2300 DEBITE                                                                                                                                                   
           205        104 10-DEC-14       3000 CREDIT                                                                                                                                                   
           206        105 13-JAN-20       6000 DEBIT                                                                                                                                                    
           207        106 18-MAY-22        450 CREDIT                                                                                                                                                   
           208        108 19-APR-14        600 DEBIT                                                                                                                                                    
           209        109 06-FEB-12       5000 CREDIT                                                                                                                                                   
           210        100 06-MAR-12       4000 CREDIT                                                                                                                                                   

10 rows selected.

SQL> COMMIT
  2  /

Commit complete.

SQL> SELECT * FROM CUSTOMER;

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         10 reeta                     rit@45gamil.com 1234562514 devand socity                                                                                                                          
         20 aarti                     arti@gamil.com  2545145623 rameshwar hills society                                                                                                                
         30 santosh                   san@gamil.com   4732152947 jogeswari appartment                                                                                                                   
         40 rohit                     ro@58gamil.com  2578944752 joyeshwari appartment                                                                                                                  
         50 sneha                     sne@56gamil.com 2562429512 hills socity                                                                                                                           
         60 priyanka                  pri@gamil.com   8956451542 3,krishna vidik socity                                                                                                                 
         70 nikhil                    nik@gamil.com   5614789517 golden socity                                                                                                                          
         80 mihir                     hir@12gamil.com 8576148465 dildrone socity                                                                                                                        
         90 nikita                    neek@gamil.com  8945764526 jivuyk socity                                                                                                                          
        100 sumit                     sumi@gamil.com  7895124789 crown village socity                                                                                                                   

10 rows selected.

SQL> SELECT * FROM ACCOUNT;

 ACCOUNTID CUSTOMER_ID ACCOUNT_TYPE            BALANCE                                                                                                                                                  
---------- ----------- -------------------- ----------                                                                                                                                                  
       100          10 saving                    50000                                                                                                                                                  
       101          20 saving                    25000                                                                                                                                                  
       102          30 current                   66000                                                                                                                                                  
       103          40 saving                    90000                                                                                                                                                  
       104         100 current                   55000                                                                                                                                                  
       105          20 saving                    45000                                                                                                                                                  
       106          60 saving                    78000                                                                                                                                                  
       107          50 current                   20000                                                                                                                                                  
       108          80 saving                    15000                                                                                                                                                  
       109         100 saving                    50000                                                                                                                                                  

10 rows selected.

SQL> SELECT NAME,EMAIL FROM EMPLOYEES;
SELECT NAME,EMAIL FROM EMPLOYEES
       *
ERROR at line 1:
ORA-00904: "NAME": invalid identifier 


SQL> SELECT NAME,EMAIL FROM CUSTOMER;

NAME                      EMAIL                                                                                                                                                                         
------------------------- ---------------                                                                                                                                                               
reeta                     rit@45gamil.com                                                                                                                                                               
aarti                     arti@gamil.com                                                                                                                                                                
santosh                   san@gamil.com                                                                                                                                                                 
rohit                     ro@58gamil.com                                                                                                                                                                
sneha                     sne@56gamil.com                                                                                                                                                               
priyanka                  pri@gamil.com                                                                                                                                                                 
nikhil                    nik@gamil.com                                                                                                                                                                 
mihir                     hir@12gamil.com                                                                                                                                                               
nikita                    neek@gamil.com                                                                                                                                                                
sumit                     sumi@gamil.com                                                                                                                                                                

10 rows selected.

SQL> SELECT ACCOUNTID,BALANCE FROM CUSTOMER;
SELECT ACCOUNTID,BALANCE FROM CUSTOMER
                 *
ERROR at line 1:
ORA-00904: "BALANCE": invalid identifier 


SQL> SELECT ACCOUNTID,BALANCE FROM CUSTOMER;
SELECT ACCOUNTID,BALANCE FROM CUSTOMER
                 *
ERROR at line 1:
ORA-00904: "BALANCE": invalid identifier 


SQL> SELECT ACCOUNTID,BALANCE FROM ACCOUNT;

 ACCOUNTID    BALANCE                                                                                                                                                                                   
---------- ----------                                                                                                                                                                                   
       100      50000                                                                                                                                                                                   
       101      25000                                                                                                                                                                                   
       102      66000                                                                                                                                                                                   
       103      90000                                                                                                                                                                                   
       104      55000                                                                                                                                                                                   
       105      45000                                                                                                                                                                                   
       106      78000                                                                                                                                                                                   
       107      20000                                                                                                                                                                                   
       108      15000                                                                                                                                                                                   
       109      50000                                                                                                                                                                                   

10 rows selected.

SQL> SELECT CUSTOMERID,NAME,EMAIL FROM CUSTOMER;
SELECT CUSTOMERID,NAME,EMAIL FROM CUSTOMER
       *
ERROR at line 1:
ORA-00904: "CUSTOMERID": invalid identifier 


SQL> SELECT CUSTOMER_ID,NAME,EMAIL FROM CUSTOMER;

CUSTOMER_ID NAME                      EMAIL                                                                                                                                                             
----------- ------------------------- ---------------                                                                                                                                                   
         10 reeta                     rit@45gamil.com                                                                                                                                                   
         20 aarti                     arti@gamil.com                                                                                                                                                    
         30 santosh                   san@gamil.com                                                                                                                                                     
         40 rohit                     ro@58gamil.com                                                                                                                                                    
         50 sneha                     sne@56gamil.com                                                                                                                                                   
         60 priyanka                  pri@gamil.com                                                                                                                                                     
         70 nikhil                    nik@gamil.com                                                                                                                                                     
         80 mihir                     hir@12gamil.com                                                                                                                                                   
         90 nikita                    neek@gamil.com                                                                                                                                                    
        100 sumit                     sumi@gamil.com                                                                                                                                                    

10 rows selected.

SQL> SELECT * FROM CUSTOMER;

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         10 reeta                     rit@45gamil.com 1234562514 devand socity                                                                                                                          
         20 aarti                     arti@gamil.com  2545145623 rameshwar hills society                                                                                                                
         30 santosh                   san@gamil.com   4732152947 jogeswari appartment                                                                                                                   
         40 rohit                     ro@58gamil.com  2578944752 joyeshwari appartment                                                                                                                  
         50 sneha                     sne@56gamil.com 2562429512 hills socity                                                                                                                           
         60 priyanka                  pri@gamil.com   8956451542 3,krishna vidik socity                                                                                                                 
         70 nikhil                    nik@gamil.com   5614789517 golden socity                                                                                                                          
         80 mihir                     hir@12gamil.com 8576148465 dildrone socity                                                                                                                        
         90 nikita                    neek@gamil.com  8945764526 jivuyk socity                                                                                                                          
        100 sumit                     sumi@gamil.com  7895124789 crown village socity                                                                                                                   

10 rows selected.

SQL> SELECT * FROM TRANSACTION WHERE AMOUNT>15000;
SELECT * FROM TRANSACTION WHERE AMOUNT>15000
              *
ERROR at line 1:
ORA-00942: table or view does not exist 


SQL> SELECT * FROM TRANSACTIONS WHERE AMOUNT>15000;

no rows selected

SQL> SELECT * FROM TRANSACTIONS WHERE AMOUNT>1500;

TRANSACTION_ID ACCOUNT_ID TDATE         AMOUNT TRANSACTION_TYPE                                                                                                                                         
-------------- ---------- --------- ---------- --------------------                                                                                                                                     
           201        100 20-AUG-16       2000 CREDIT                                                                                                                                                   
           202        102 20-JUN-22       5000 DEPOSIT                                                                                                                                                  
           203        101 02-FEB-23       5000 CREDIT                                                                                                                                                   
           204        103 05-JUN-21       2300 DEBITE                                                                                                                                                   
           205        104 10-DEC-14       3000 CREDIT                                                                                                                                                   
           206        105 13-JAN-20       6000 DEBIT                                                                                                                                                    
           209        109 06-FEB-12       5000 CREDIT                                                                                                                                                   
           210        100 06-MAR-12       4000 CREDIT                                                                                                                                                   

8 rows selected.

SQL> SELECT * FROM TRANSACTIONS WHERE AMOUNT>2000;

TRANSACTION_ID ACCOUNT_ID TDATE         AMOUNT TRANSACTION_TYPE                                                                                                                                         
-------------- ---------- --------- ---------- --------------------                                                                                                                                     
           202        102 20-JUN-22       5000 DEPOSIT                                                                                                                                                  
           203        101 02-FEB-23       5000 CREDIT                                                                                                                                                   
           204        103 05-JUN-21       2300 DEBITE                                                                                                                                                   
           205        104 10-DEC-14       3000 CREDIT                                                                                                                                                   
           206        105 13-JAN-20       6000 DEBIT                                                                                                                                                    
           209        109 06-FEB-12       5000 CREDIT                                                                                                                                                   
           210        100 06-MAR-12       4000 CREDIT                                                                                                                                                   

7 rows selected.

SQL> SELECT CUSTOMER_ID,NAME,EMAIL,PHONE,ADDRESS FROM CUSTOMER;

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         10 reeta                     rit@45gamil.com 1234562514 devand socity                                                                                                                          
         20 aarti                     arti@gamil.com  2545145623 rameshwar hills society                                                                                                                
         30 santosh                   san@gamil.com   4732152947 jogeswari appartment                                                                                                                   
         40 rohit                     ro@58gamil.com  2578944752 joyeshwari appartment                                                                                                                  
         50 sneha                     sne@56gamil.com 2562429512 hills socity                                                                                                                           
         60 priyanka                  pri@gamil.com   8956451542 3,krishna vidik socity                                                                                                                 
         70 nikhil                    nik@gamil.com   5614789517 golden socity                                                                                                                          
         80 mihir                     hir@12gamil.com 8576148465 dildrone socity                                                                                                                        
         90 nikita                    neek@gamil.com  8945764526 jivuyk socity                                                                                                                          
        100 sumit                     sumi@gamil.com  7895124789 crown village socity                                                                                                                   

10 rows selected.

SQL> SELECT * FROM TRANSACTIONS WHERE ACCOUNTID=101;
SELECT * FROM TRANSACTIONS WHERE ACCOUNTID=101
                                 *
ERROR at line 1:
ORA-00904: "ACCOUNTID": invalid identifier 


SQL> SELECT * FROM TRANSACTIONS WHERE ACCOUNT_ID=101;

TRANSACTION_ID ACCOUNT_ID TDATE         AMOUNT TRANSACTION_TYPE                                                                                                                                         
-------------- ---------- --------- ---------- --------------------                                                                                                                                     
           203        101 02-FEB-23       5000 CREDIT                                                                                                                                                   

SQL> SELECT * FROM CUSTOMER WHERE ISACTIVE=1;
SELECT * FROM CUSTOMER WHERE ISACTIVE=1
                             *
ERROR at line 1:
ORA-00904: "ISACTIVE": invalid identifier 


SQL> SELECT * FROM CUSTOMER WHERE ISACTIVE = 1;
SELECT * FROM CUSTOMER WHERE ISACTIVE = 1
                             *
ERROR at line 1:
ORA-00904: "ISACTIVE": invalid identifier 


SQL> SELECT * FROM CUSTOMER WHERE 'IsACTIVE' = 1;
SELECT * FROM CUSTOMER WHERE 'IsACTIVE' = 1
                             *
ERROR at line 1:
ORA-01722: invalid number 


SQL> SELECT * FROM CUSTOMER WHERE IsACTIVE = 1;
SELECT * FROM CUSTOMER WHERE IsACTIVE = 1
                             *
ERROR at line 1:
ORA-00904: "ISACTIVE": invalid identifier 


SQL> SELECT * FROM CUSTOMER WHERE name like 's%';

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         30 santosh                   san@gamil.com   4732152947 jogeswari appartment                                                                                                                   
         50 sneha                     sne@56gamil.com 2562429512 hills socity                                                                                                                           
        100 sumit                     sumi@gamil.com  7895124789 crown village socity                                                                                                                   

SQL> SELECT * FROM CUSTOMER WHERE name like 's%s';

no rows selected

SQL> SELECT * FROM CUSTOMER WHERE name like 'r%s';

no rows selected

SQL> SELECT * FROM CUSTOMER WHERE name like 'r%';

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         10 reeta                     rit@45gamil.com 1234562514 devand socity                                                                                                                          
         40 rohit                     ro@58gamil.com  2578944752 joyeshwari appartment                                                                                                                  

SQL> SELECT * FROM CUSTOMER WHERE email like '%gmail.com';

no rows selected

SQL> SELECT * FROM CUSTOMER WHERE email like 'gmail.com%';

no rows selected

SQL> SELECT * FROM CUSTOMER WHERE email like 'gamil.com%';

no rows selected

SQL> SELECT * FROM CUSTOMER WHERE email like '%gamil.com';

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         20 aarti                     arti@gamil.com  2545145623 rameshwar hills society                                                                                                                
         80 mihir                     hir@12gamil.com 8576148465 dildrone socity                                                                                                                        
         90 nikita                    neek@gamil.com  8945764526 jivuyk socity                                                                                                                          
         70 nikhil                    nik@gamil.com   5614789517 golden socity                                                                                                                          
         60 priyanka                  pri@gamil.com   8956451542 3,krishna vidik socity                                                                                                                 
         10 reeta                     rit@45gamil.com 1234562514 devand socity                                                                                                                          
         40 rohit                     ro@58gamil.com  2578944752 joyeshwari appartment                                                                                                                  
         30 santosh                   san@gamil.com   4732152947 jogeswari appartment                                                                                                                   
         50 sneha                     sne@56gamil.com 2562429512 hills socity                                                                                                                           
        100 sumit                     sumi@gamil.com  7895124789 crown village socity                                                                                                                   

10 rows selected.

SQL> SELECT * FROM TRANSACTIONS WHERE  WHERE tDATE BETWEEN TO_DATE ('01-01-12') AND ('31-12-20')
  2  /
SELECT * FROM TRANSACTIONS WHERE  WHERE tDATE BETWEEN TO_DATE ('01-01-12') AND ('31-12-20')
                                  *
ERROR at line 1:
ORA-00936: missing expression 


SQL> SELECT * FROM TRANSACTIONS WHERE tDATE BETWEEN TO_DATE ('01-01-12') AND ('31-12-20')
  2  /
SELECT * FROM TRANSACTIONS WHERE tDATE BETWEEN TO_DATE ('01-01-12') AND ('31-12-20')
                                                        *
ERROR at line 1:
ORA-01843: not a valid month 


SQL> SELECT * FROM TRANSACTIONS WHERE tDATE BETWEEN TO_DATE ('01-JAN-12') AND ('31-DEC-20')
  2  /

TRANSACTION_ID ACCOUNT_ID TDATE         AMOUNT TRANSACTION_TYPE                                                                                                                                         
-------------- ---------- --------- ---------- --------------------                                                                                                                                     
           201        100 20-AUG-16       2000 CREDIT                                                                                                                                                   
           205        104 10-DEC-14       3000 CREDIT                                                                                                                                                   
           206        105 13-JAN-20       6000 DEBIT                                                                                                                                                    
           208        108 19-APR-14        600 DEBIT                                                                                                                                                    
           209        109 06-FEB-12       5000 CREDIT                                                                                                                                                   
           210        100 06-MAR-12       4000 CREDIT                                                                                                                                                   

6 rows selected.

SQL> SELECT * FROM TRANSACTIONS WHERE tDATE BETWEEN TO_DATE ('01-JAN-12') AND ('31-DEC-20') ORDER BY TDATE;

TRANSACTION_ID ACCOUNT_ID TDATE         AMOUNT TRANSACTION_TYPE                                                                                                                                         
-------------- ---------- --------- ---------- --------------------                                                                                                                                     
           209        109 06-FEB-12       5000 CREDIT                                                                                                                                                   
           210        100 06-MAR-12       4000 CREDIT                                                                                                                                                   
           208        108 19-APR-14        600 DEBIT                                                                                                                                                    
           205        104 10-DEC-14       3000 CREDIT                                                                                                                                                   
           201        100 20-AUG-16       2000 CREDIT                                                                                                                                                   
           206        105 13-JAN-20       6000 DEBIT                                                                                                                                                    

6 rows selected.

SQL> SELECT * FROM ACCOUNT WHERE BALANCE >3000;

 ACCOUNTID CUSTOMER_ID ACCOUNT_TYPE            BALANCE                                                                                                                                                  
---------- ----------- -------------------- ----------                                                                                                                                                  
       100          10 saving                    50000                                                                                                                                                  
       101          20 saving                    25000                                                                                                                                                  
       102          30 current                   66000                                                                                                                                                  
       103          40 saving                    90000                                                                                                                                                  
       104         100 current                   55000                                                                                                                                                  
       105          20 saving                    45000                                                                                                                                                  
       106          60 saving                    78000                                                                                                                                                  
       107          50 current                   20000                                                                                                                                                  
       108          80 saving                    15000                                                                                                                                                  
       109         100 saving                    50000                                                                                                                                                  

10 rows selected.

SQL> SELECT * FROM ACCOUNT WHERE BALANCE <30000;

 ACCOUNTID CUSTOMER_ID ACCOUNT_TYPE            BALANCE                                                                                                                                                  
---------- ----------- -------------------- ----------                                                                                                                                                  
       101          20 saving                    25000                                                                                                                                                  
       107          50 current                   20000                                                                                                                                                  
       108          80 saving                    15000                                                                                                                                                  

SQL> SELECT * FROM ACCOUNT WHERE BALANCE <50000;

 ACCOUNTID CUSTOMER_ID ACCOUNT_TYPE            BALANCE                                                                                                                                                  
---------- ----------- -------------------- ----------                                                                                                                                                  
       101          20 saving                    25000                                                                                                                                                  
       105          20 saving                    45000                                                                                                                                                  
       107          50 current                   20000                                                                                                                                                  
       108          80 saving                    15000                                                                                                                                                  

SQL> SELECT * FROM ACCOUNT WHERE BALANCE <50000 ORDER BY BALANCE;

 ACCOUNTID CUSTOMER_ID ACCOUNT_TYPE            BALANCE                                                                                                                                                  
---------- ----------- -------------------- ----------                                                                                                                                                  
       108          80 saving                    15000                                                                                                                                                  
       107          50 current                   20000                                                                                                                                                  
       101          20 saving                    25000                                                                                                                                                  
       105          20 saving                    45000                                                                                                                                                  

SQL> SELECT * FROM CUSTOMER WHERE PHONE LIKE '%25%';

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         10 reeta                     rit@45gamil.com 1234562514 devand socity                                                                                                                          
         20 aarti                     arti@gamil.com  2545145623 rameshwar hills society                                                                                                                
         40 rohit                     ro@58gamil.com  2578944752 joyeshwari appartment                                                                                                                  
         50 sneha                     sne@56gamil.com 2562429512 hills socity                                                                                                                           

SQL> SELECT * FROM CUSTOMER WHERE PHONE LIKE '%89%';

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         40 rohit                     ro@58gamil.com  2578944752 joyeshwari appartment                                                                                                                  
         60 priyanka                  pri@gamil.com   8956451542 3,krishna vidik socity                                                                                                                 
         70 nikhil                    nik@gamil.com   5614789517 golden socity                                                                                                                          
         90 nikita                    neek@gamil.com  8945764526 jivuyk socity                                                                                                                          
        100 sumit                     sumi@gamil.com  7895124789 crown village socity                                                                                                                   

SQL> SELECT * FROM CUSTOMER WHERE ADDRESS LIKE 'APPARTMENT%';

no rows selected

SQL> SELECT * FROM CUSTOMER WHERE ADDRESS LIKE '%APPARTMENT%';

no rows selected

SQL> SELECT * FROM CUSTOMER WHERE ADDRESS LIKE 'CROWN%';

no rows selected

SQL> SELECT * FROM CUSTOMER WHERE ADDRESS LIKE 'crown%';

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
        100 sumit                     sumi@gamil.com  7895124789 crown village socity                                                                                                                   

SQL> SELECT * FROM CUSTOMER WHERE ADDRESS LIKE 'appartment%';

no rows selected

SQL> SELECT * FROM CUSTOMER WHERE ADDRESS LIKE '___________appartment%';

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         40 rohit                     ro@58gamil.com  2578944752 joyeshwari appartment                                                                                                                  

SQL> select * from transactions where transaction_type >'saving';

no rows selected

SQL> select * from transactions where transaction_type='saving';

no rows selected

SQL> select transaction_type from transactions group by transaction_type
  2  /

TRANSACTION_TYPE                                                                                                                                                                                        
--------------------                                                                                                                                                                                    
CREDIT                                                                                                                                                                                                  
DEPOSIT                                                                                                                                                                                                 
DEBIT                                                                                                                                                                                                   
DEBITE                                                                                                                                                                                                  

SQL> select * from transactions where transaction_type='deposit';

no rows selected

SQL> select * from transactions where transaction_type='debit';

no rows selected

SQL> select transaction_type,count(*) trans_type from transactions group by transaction_type
  2  /

TRANSACTION_TYPE     TRANS_TYPE                                                                                                                                                                         
-------------------- ----------                                                                                                                                                                         
CREDIT                        6                                                                                                                                                                         
DEPOSIT                       1                                                                                                                                                                         
DEBIT                         2                                                                                                                                                                         
DEBITE                        1                                                                                                                                                                         

SQL> select * from transactions where transaction_type in(deposit,credit);
select * from transactions where transaction_type in(deposit,credit)
                                                             *
ERROR at line 1:
ORA-00904: "CREDIT": invalid identifier 


SQL> select * from transactions where transaction_type in(debite,credit);
select * from transactions where transaction_type in(debite,credit)
                                                            *
ERROR at line 1:
ORA-00904: "CREDIT": invalid identifier 


SQL> select * from transactions where transaction_type in (debite,credit);
select * from transactions where transaction_type in (debite,credit)
                                                             *
ERROR at line 1:
ORA-00904: "CREDIT": invalid identifier 


SQL> select * from transactions where transaction_type in ('debite','credit');

no rows selected

SQL> select * from transactions where transaction_type in ('CREDIT','DEPOSIT');

TRANSACTION_ID ACCOUNT_ID TDATE         AMOUNT TRANSACTION_TYPE                                                                                                                                         
-------------- ---------- --------- ---------- --------------------                                                                                                                                     
           201        100 20-AUG-16       2000 CREDIT                                                                                                                                                   
           202        102 20-JUN-22       5000 DEPOSIT                                                                                                                                                  
           203        101 02-FEB-23       5000 CREDIT                                                                                                                                                   
           205        104 10-DEC-14       3000 CREDIT                                                                                                                                                   
           207        106 18-MAY-22        450 CREDIT                                                                                                                                                   
           209        109 06-FEB-12       5000 CREDIT                                                                                                                                                   
           210        100 06-MAR-12       4000 CREDIT                                                                                                                                                   

7 rows selected.

SQL> select * from account where accountid in(102,105,109);

 ACCOUNTID CUSTOMER_ID ACCOUNT_TYPE            BALANCE                                                                                                                                                  
---------- ----------- -------------------- ----------                                                                                                                                                  
       102          30 current                   66000                                                                                                                                                  
       105          20 saving                    45000                                                                                                                                                  
       109         100 saving                    50000                                                                                                                                                  

SQL> select * from account where balance between(20000) and(45000);

 ACCOUNTID CUSTOMER_ID ACCOUNT_TYPE            BALANCE                                                                                                                                                  
---------- ----------- -------------------- ----------                                                                                                                                                  
       101          20 saving                    25000                                                                                                                                                  
       105          20 saving                    45000                                                                                                                                                  
       107          50 current                   20000                                                                                                                                                  

SQL> select * from customer where phone is null;

no rows selected

SQL> select * from customer where address is null;

no rows selected

SQL> select balance from account where accountid is null;

no rows selected

SQL> spool on
