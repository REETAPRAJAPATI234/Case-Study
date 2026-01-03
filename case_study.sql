SQL> create table customer(customer_id number primary key,
  2  name varchar(25)not null,
  3  email varchar(15)unique,
  4  phone number(10)not null,
  5  address varchar(50)not null);

Table created.

SQL> insert into customer values(&customer_id,'&name','&email',&phone,'&address');
Enter value for customer_id: 10
Enter value for name: reeta
Enter value for email: reeta@123
Enter value for phone: 1234562514
Enter value for address: devand socity
old   1: insert into customer values(&customer_id,'&name','&email',&phone,'&address')
new   1: insert into customer values(10,'reeta','reeta@123',1234562514,'devand socity')

1 row created.

SQL> /
Enter value for customer_id: 20
Enter value for name: aarti
Enter value for email: arti@421
Enter value for phone: 2545145623
Enter value for address: rameshwar hills society
old   1: insert into customer values(&customer_id,'&name','&email',&phone,'&address')
new   1: insert into customer values(20,'aarti','arti@421',2545145623,'rameshwar hills society')

1 row created.

SQL> /
Enter value for customer_id: 30
Enter value for name: santosh
Enter value for email: san23@host.com
Enter value for phone: 4732152947
Enter value for address: jogeswari appartment
old   1: insert into customer values(&customer_id,'&name','&email',&phone,'&address')
new   1: insert into customer values(30,'santosh','san23@host.com',4732152947,'jogeswari appartment')

1 row created.

SQL> .
SQL> /
Enter value for customer_id: 40
Enter value for name: rohit
Enter value for email: ro@viho.com
Enter value for phone: 5789
Enter value for address: 
old   1: insert into customer values(&customer_id,'&name','&email',&phone,'&address')
new   1: insert into customer values(40,'rohit','ro@viho.com',5789,'')
insert into customer values(40,'rohit','ro@viho.com',5789,'')
                                                          *
ERROR at line 1:
ORA-01400: cannot insert NULL into ("HR"."CUSTOMER"."ADDRESS") 


SQL> /
Enter value for customer_id: 40
Enter value for name: rohit
Enter value for email: ro@562gi.com
Enter value for phone: 2578944752
Enter value for address: joyeshwari appartment
old   1: insert into customer values(&customer_id,'&name','&email',&phone,'&address')
new   1: insert into customer values(40,'rohit','ro@562gi.com',2578944752,'joyeshwari appartment')

1 row created.

SQL> select * from costomer;
select * from costomer
              *
ERROR at line 1:
ORA-00942: table or view does not exist 


SQL> select * from customer;

CUSTOMER_ID NAME                      EMAIL                PHONE                
----------- ------------------------- --------------- ----------                
ADDRESS                                                                         
--------------------------------------------------                              
         10 reeta                     reeta@123       1234562514                
devand socity                                                                   
                                                                                
         20 aarti                     arti@421        2545145623                
rameshwar hills society                                                         
                                                                                
         30 santosh                   san23@host.com  4732152947                
jogeswari appartment                                                            
                                                                                

CUSTOMER_ID NAME                      EMAIL                PHONE                
----------- ------------------------- --------------- ----------                
ADDRESS                                                                         
--------------------------------------------------                              
         40 rohit                     ro@562gi.com    2578944752                
joyeshwari appartment                                                           
                                                                                

SQL> set linesize 200
SQL> set pagesize 200
SQL> /

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         10 reeta                     reeta@123       1234562514 devand socity                                                                                                                          
         20 aarti                     arti@421        2545145623 rameshwar hills society                                                                                                                
         30 santosh                   san23@host.com  4732152947 jogeswari appartment                                                                                                                   
         40 rohit                     ro@562gi.com    2578944752 joyeshwari appartment                                                                                                                  

SQL> create table account(accountid  number primary key,
  2  customerid number,
  3  account_type varchar(20)not null,
  4  balance number default (balance>=0),
  5  foreign key customerid reference costomer(customerid));
balance number default (balance>=0),
                        *
ERROR at line 4:
ORA-00984: column not allowed here 


SQL> ed
Wrote file afiedt.buf

  1  create table account(accountid  number primary key,
  2  customerid number,
  3  account_type varchar(20)not null,
  4  balance number default balance>=0,
  5* foreign key customerid reference costomer(customerid))
SQL> /
balance number default balance>=0,
                       *
ERROR at line 4:
ORA-00984: column not allowed here 


SQL> ed
Wrote file afiedt.buf

  1  create table account(accountid  number primary key,
  2  customerid number,
  3  account_type varchar(20)not null,
  4  balance number default  check balance>=0,
  5* foreign key customerid references costomer(customerid))
SQL> /
balance number default  check balance>=0,
                        *
ERROR at line 4:
ORA-00936: missing expression 


SQL> ed
Wrote file afiedt.buf

  1  create table account(accountid  number primary key,
  2  customerid number,
  3  account_type varchar(20)not null,
  4  balance number check balance>=0,
  5* foreign key customerid references costomer(customerid))
SQL> /
balance number check balance>=0,
                     *
ERROR at line 4:
ORA-00906: missing left parenthesis 


SQL> ed
Wrote file afiedt.buf

  1  create table account(accountid  number primary key,
  2  customerid number,
  3  account_type varchar(20)not null,
  4  balance number CHECK balance>=0,
  5* foreign key customerid references costomer(customerid))
SQL> /
balance number CHECK balance>=0,
                     *
ERROR at line 4:
ORA-00906: missing left parenthesis 


SQL> ED
Wrote file afiedt.buf

  1  create table account(accountid  number primary key,
  2  customerid number,
  3  account_type varchar(20)not null,
  4  balance number CHECK (balance >= 0),
  5* foreign key customerid references costomer(customerid))
SQL> /
foreign key customerid references costomer(customerid))
            *
ERROR at line 5:
ORA-00906: missing left parenthesis 


SQL> ED
Wrote file afiedt.buf

  1  create table account(accountid  number primary key,
  2  customerid number,
  3  account_type varchar(20)not null,
  4  balance number CHECK (balance >= 0),
  5* foreign key customerid references customer(customerid))
SQL> /
foreign key customerid references customer(customerid))
            *
ERROR at line 5:
ORA-00906: missing left parenthesis 


SQL> ed
Wrote file afiedt.buf

  1  create table account(accountid  number primary key,
  2  customerid number,
  3  account_type varchar(20)not null,
  4  balance number CHECK (balance >= 0),
  5* foreign key customerid references customer(customer_id))
SQL> /
foreign key customerid references customer(customer_id))
            *
ERROR at line 5:
ORA-00906: missing left parenthesis 


SQL> ed
Wrote file afiedt.buf

  1  create table account(accountid  number primary key,
  2  customerid number,
  3  account_type varchar(20)not null,
  4  balance number CHECK (balance >= 0),
  5* foreign key customer_id references customer(customer_id))
SQL> /
foreign key customer_id references customer(customer_id))
            *
ERROR at line 5:
ORA-00906: missing left parenthesis 


SQL> ed
Wrote file afiedt.buf

  1  create table account(accountid  number primary key,
  2  customerid number,
  3  account_type varchar(20)not null,
  4  balance number CHECK (balance >= 0),
  5* foreign key customer_id references customer(customerid))
SQL> /
foreign key customer_id references customer(customerid))
            *
ERROR at line 5:
ORA-00906: missing left parenthesis 


SQL> ed
Wrote file afiedt.buf

  1  create table account(accountid  number primary key,
  2  customer_id number,
  3  account_type varchar(20)not null,
  4  balance number CHECK (balance >= 0),
  5* foreign key customer_id references customer(customer_id))
SQL> /
foreign key customer_id references customer(customer_id))
            *
ERROR at line 5:
ORA-00906: missing left parenthesis 


SQL> ed
Wrote file afiedt.buf

  1  create table account(accountid  number primary key,
  2  customer_id number,
  3  account_type varchar(20)not null,
  4  balance number CHECK (balance >= 0),
  5* foreign key (customer_id) references customer(customer_id))
SQL> /

Table created.

SQL> insert into account values(&accountid,&customer_id,'&account_type',&balance);
Enter value for accountid: 101
Enter value for customer_id: 60
Enter value for account_type: saving
Enter value for balance: 50000
old   1: insert into account values(&accountid,&customer_id,'&account_type',&balance)
new   1: insert into account values(101,60,'saving',50000)
insert into account values(101,60,'saving',50000)
*
ERROR at line 1:
ORA-02291: integrity constraint (HR.SYS_C007378) violated - parent key not found 


SQL> /
Enter value for accountid: 100
Enter value for customer_id: 10
Enter value for account_type: saving
Enter value for balance: 50000
old   1: insert into account values(&accountid,&customer_id,'&account_type',&balance)
new   1: insert into account values(100,10,'saving',50000)

1 row created.

SQL> /
Enter value for accountid: 101
Enter value for customer_id: 20
Enter value for account_type: saving
Enter value for balance: 25000
old   1: insert into account values(&accountid,&customer_id,'&account_type',&balance)
new   1: insert into account values(101,20,'saving',25000)

1 row created.

SQL> /
Enter value for accountid: 102
Enter value for customer_id: 30
Enter value for account_type: current
Enter value for balance: 66000
old   1: insert into account values(&accountid,&customer_id,'&account_type',&balance)
new   1: insert into account values(102,30,'current',66000)

1 row created.

SQL> /
Enter value for accountid: 103
Enter value for customer_id: 40
Enter value for account_type: saving
Enter value for balance: 90000
old   1: insert into account values(&accountid,&customer_id,'&account_type',&balance)
new   1: insert into account values(103,40,'saving',90000)

1 row created.

SQL> /
Enter value for accountid: 104
Enter value for customer_id: 50
Enter value for account_type: saving
Enter value for balance: 54000
old   1: insert into account values(&accountid,&customer_id,'&account_type',&balance)
new   1: insert into account values(104,50,'saving',54000)
insert into account values(104,50,'saving',54000)
*
ERROR at line 1:
ORA-02291: integrity constraint (HR.SYS_C007378) violated - parent key not found 


SQL> select* from account;

 ACCOUNTID CUSTOMER_ID ACCOUNT_TYPE            BALANCE                                                                                                                                                  
---------- ----------- -------------------- ----------                                                                                                                                                  
       100          10 saving                    50000                                                                                                                                                  
       101          20 saving                    25000                                                                                                                                                  
       102          30 current                   66000                                                                                                                                                  
       103          40 saving                    90000                                                                                                                                                  

SQL> select* from customer;

CUSTOMER_ID NAME                      EMAIL                PHONE ADDRESS                                                                                                                                
----------- ------------------------- --------------- ---------- --------------------------------------------------                                                                                     
         10 reeta                     reeta@123       1234562514 devand socity                                                                                                                          
         20 aarti                     arti@421        2545145623 rameshwar hills society                                                                                                                
         30 santosh                   san23@host.com  4732152947 jogeswari appartment                                                                                                                   
         40 rohit                     ro@562gi.com    2578944752 joyeshwari appartment                                                                                                                  

SQL> create table Transactions(
  2  transaction_id number primary key,
  3  account_id number,
  4  Tdate date not null,
  5  amount number not null check (amount > 0),
  6  foreign key account_id references account(accountid));
foreign key account_id references account(accountid))
            *
ERROR at line 6:
ORA-00906: missing left parenthesis 


SQL> ed
Wrote file afiedt.buf

  1  create table Transactions(
  2  transaction_id number primary key,
  3  account_id number,
  4  Tdate date not null,
  5  amount number not null check (amount > 0),
  6* foreign key (account_id) references account(accountid))
SQL> /

Table created.

SQL> insert into Transactions values(&transaction_id,&account_id,'Tdate',&amount);
Enter value for transaction_id: 200
Enter value for account_id: 100
Enter value for amount: 5000.00
old   1: insert into Transactions values(&transaction_id,&account_id,'Tdate',&amount)
new   1: insert into Transactions values(200,100,'Tdate',5000.00)
insert into Transactions values(200,100,'Tdate',5000.00)
                                        *
ERROR at line 1:
ORA-01858: a non-numeric character was found where a numeric was expected 


SQL> ed
Wrote file afiedt.buf

  1* insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount)
SQL> /
Enter value for transaction_id: 200
Enter value for account_id: 100
Enter value for tdate: 20-feb-2025
Enter value for amount: 55000
old   1: insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount)
new   1: insert into Transactions values(200,100,'20-feb-2025',55000)

1 row created.

SQL> /
Enter value for transaction_id: 201
Enter value for account_id: 250
Enter value for tdate: 25-feb-2023
Enter value for amount: 5800
old   1: insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount)
new   1: insert into Transactions values(201,250,'25-feb-2023',5800)
insert into Transactions values(201,250,'25-feb-2023',5800)
*
ERROR at line 1:
ORA-02291: integrity constraint (HR.SYS_C007383) violated - parent key not found 


SQL> /
Enter value for transaction_id: 201
Enter value for account_id: 101
Enter value for tdate: 06-jun-2012
Enter value for amount: 5600.00
old   1: insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount)
new   1: insert into Transactions values(201,101,'06-jun-2012',5600.00)

1 row created.

SQL> /
Enter value for transaction_id: 202
Enter value for account_id: 102
Enter value for tdate: 09-jan-2018
Enter value for amount: 450.00
old   1: insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount)
new   1: insert into Transactions values(202,102,'09-jan-2018',450.00)

1 row created.

SQL> /
Enter value for transaction_id: 
Enter value for account_id: 
Enter value for tdate: 
Enter value for amount: 
old   1: insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount)
new   1: insert into Transactions values(,,'',)
insert into Transactions values(,,'',)
                                *
ERROR at line 1:
ORA-00936: missing expression 


SQL> drop table transactions purge;

Table dropped.

SQL> ed
Wrote file afiedt.buf

  1  create table Transactions(
  2    transaction_id number primary key,
  3     account_id number,
  4     Tdate date not null,
  5   amount number not null check (amount > 0),
  6   transaction_type varchar(20)not null,
  7*   foreign key (account_id) references account(accountid))
SQL> /

Table created.

SQL> insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount,'&transaction_type');
Enter value for transaction_id: 201
Enter value for account_id: 100
Enter value for tdate: 20-aug-2015
Enter value for amount: 5200
Enter value for transaction_type: deposite
old   1: insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount,'&transaction_type')
new   1: insert into Transactions values(201,100,'20-aug-2015',5200,'deposite')

1 row created.

SQL> /
Enter value for transaction_id: 201
Enter value for account_id: 101
Enter value for tdate: 06-feb-2023
Enter value for amount: 5500.00
Enter value for transaction_type: credit
old   1: insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount,'&transaction_type')
new   1: insert into Transactions values(201,101,'06-feb-2023',5500.00,'credit')
insert into Transactions values(201,101,'06-feb-2023',5500.00,'credit')
*
ERROR at line 1:
ORA-00001: unique constraint (HR.SYS_C007388) violated 


SQL> /
Enter value for transaction_id: 201
Enter value for account_id: 101
Enter value for tdate: 16-jun-2015
Enter value for amount: 4500
Enter value for transaction_type: deposit
old   1: insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount,'&transaction_type')
new   1: insert into Transactions values(201,101,'16-jun-2015',4500,'deposit')
insert into Transactions values(201,101,'16-jun-2015',4500,'deposit')
*
ERROR at line 1:
ORA-00001: unique constraint (HR.SYS_C007388) violated 


SQL> /
Enter value for transaction_id: 202
Enter value for account_id: 101
Enter value for tdate: 16-jun-2015
Enter value for amount: 55000
Enter value for transaction_type: credit
old   1: insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount,'&transaction_type')
new   1: insert into Transactions values(202,101,'16-jun-2015',55000,'withdwal')

1 row created.

SQL> /
Enter value for transaction_id: 203
Enter value for account_id: 100
Enter value for tdate: 16-jun-2024
Enter value for amount: 2500
Enter value for transaction_type: deposit
old   1: insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount,'&transaction_type')
new   1: insert into Transactions values(203,100,'16-jun-2024',2500,'deposit')

1 row created.

SQL> /
Enter value for transaction_id: 204
Enter value for account_id: 103
Enter value for tdate: 18-dec-2008
Enter value for amount: 8500
Enter value for transaction_type: deposite
old   1: insert into Transactions values(&transaction_id,&account_id,'&Tdate',&amount,'&transaction_type')
new   1: insert into Transactions values(204,103,'18-dec-2008',8500,'deposite')

1 row created.

SQL> select* from Transactions;

TRANSACTION_ID ACCOUNT_ID TDATE         AMOUNT TRANSACTION_TYPE                                                                                                                                         
-------------- ---------- --------- ---------- --------------------                                                                                                                                     
           201        100 20-AUG-15       5200 deposit                                                                                                                                                 
           202        101 16-JUN-15      55000 withdwal                                                                                                                                                   
           203        100 16-JUN-24       2500 deposit                                                                                                                                                  
           204        103 18-DEC-08       8500 deposit                                                                                                                                                 

SQL> spool on
