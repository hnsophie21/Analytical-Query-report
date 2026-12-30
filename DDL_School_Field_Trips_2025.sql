
Drop Table Field_Trip;
Drop Table School;
Drop Table Field_Trip;

Drop Table School;
Create Table School (
School_Id Number(5),
School_Name Varchar2(40),
School_Type Varchar2(15),
Patron_Body Varchar2(20),
Gender Varchar2(15),
Town Varchar2(20),
County Varchar2(20),
Yr_Established Number(4),
Student_Pop Number(6),
Num_Teachers Number(3),
State_Grant Number(12,2),
Yr_Running_Cost Number(12,2),
Funding_Model Varchar2(15),
Academic_Track_Record Varchar2(10),
Teaching_Approach Varchar2(15),
Primary_Educational_Focus Varchar2(35),
Main_Sport Varchar2(15),
Non_Sport_Activity Varchar2(15),
Sports_Facilities_Level Varchar2(10),
Science_Facilities_Level Varchar2(12),
Digital_Learning_Level Varchar2(10),
Language_Of_Instruction Varchar2(10),
School_Size_Category Varchar2(12),
Field_Trip_Frequency Number(10),
Annual_Trip_Budget Number(12,2));





Drop Table Field_Trip;
Create Table Field_Trip(
Trip_Id Number(6),
School_Id Number(5),
Trip_Name Varchar2(30),
Student_Category Varchar2(20),
Destination Varchar2(50),
Trip_Type Varchar2(20),
Main_Activity Varchar2(35),
Activity_Category Varchar2(15),
Transport Varchar2(10),
Trip_Date Date,
Num_Students Number(6),
Num_Teachers Number(6),
Contribution_Per_Student Number(6,2),
Total_Trip_Cost Number(10,2),
Risk_Assessment_Level Varchar2(6),
Trip_Status Varchar2(10));



 --primary keys (PK)
Alter table   School  Add constraint   pk_school Primary Key  (School_Id);
Alter table   Field_Trip  Add constraint   pk_field_trip Primary Key  (Trip_Id);

  -- Foreign Keys (FK)
Alter table   Field_Trip  Add constraint fk_trip_school Foreign Key  (School_Id) references School (School_Id);

  -- Check Constraints (CK)
Alter table   School  Add constraint ck_school_type check  (School_Type in ('Primary','Secondary','Special','Community'));
Alter table   School  Add constraint ck_gender check  (Gender in ('Boys','Girls','Co-Educational'));
Alter table   School  Add constraint ck_county check  (County in ('Galway','Mayo','Roscommon','Sligo','Leitrim'));
Alter table   School  Add constraint ck_funding check  (Funding_Model in ('State-Funded','Private','Charitable','Mixed'));
Alter table   School  Add constraint ck_pop check  (Student_Pop > 0);
Alter table   Field_Trip  Add constraint ck_risk check  (Risk_Assessment_Level in ('Low','Medium','High'));
Alter table   Field_Trip  Add constraint ck_status check  (Trip_Status in ('Planned','Approved','Completed','Cancelled','Postponed'));



  -- Unique Constraints (UQ)--
--Alter table   Field_Trip  Add constraint uq_trip_name Unique (School_Id, Trip_Name);

  -- Not Null Constraints (NN)
Alter table   School Modify School_Name  NOT NULL;
Alter table   School Modify School_Type NOT NULL;
Alter table   Field_Trip Modify Trip_Name NOT NULL;
Alter table   Field_Trip Modify School_Id NOT NULL;

Describe Field_Trip;
Describe School;


Select * from Field_Trip;
Select * from School;


Select count(*) from Field_Trip;
Select count(*) from School;

/* Table Name:School  */

  /*School_Id,School_Name,School_Type,Patron_Body,Gender,Town,County,Yr_Established,Student_Pop,Num_Teachers,State_Grant,Yr_Running_Cost,Funding_Model,Academic_Track_Record,Teaching_Approach,Primary_Educational_Focus,Main_Sport,Non_Sport_Activity,Sports_Facilities_Level,Science_Facilities_Level,Digital_Learning_Level,Language_Of_Instruction,School_Size_Category,Field_Trip_Frequency,Annual_Trip_Budget */
Insert Into  School Values (1001,'St Vincents C.B.S. Glasnevin','Secondary','ETB','Co-Educational','Clifden','Galway',1964,450,36,2990000,3400000,'State-Funded','Fair','Mixed','STEM','Basketball','Art','Basic','Moderate','Moderate','Bilingual','Large',3,3000);
Insert Into  School Values (1002,'Muckross Park College','Secondary','Catholic','Girls','Boyle','Roscommon',1952,346,26,2179000,2506000,'State-Funded','Good','Mixed','Languages','Rugby','Music','Extensive','Extensive','Advanced','English','Medium',5,11100);
Insert Into  School Values (1003,'Mount Carmel Secondary School','Secondary','Catholic','Co-Educational','Claremorris','Mayo',1918,741,57,3090000,5400000,'Mixed','Very Good','Traditional','Business and Enterprise','Gaelic Football','Art','Basic','Extensive','Basic','English','Large',3,8000);
Insert Into  School Values (1004,'Loreto Abbey Secondary School','Secondary','Catholic','Boys','Boyle','Roscommon',1950,854,61,5308000,5732000,'State-Funded','Good','Other','Arts and Humanities','Gaelic Football','Coding','Extensive','Specialist','Advanced','English','Very Large',4,7000);
Insert Into  School Values (1005,'St Dominics College','Special','Independent','Co-Educational','Tuam','Galway',1985,38,5,21600,1110000,'Private','Very Good','Specialist','Communication Skills','Tennis','Charity_Work','Extensive','Basic','Moderate','English','Small',2,1900);
Insert Into  School Values (1006,'St Vincents C.B.S. Glasnevin','Community','ETB','Co-Educational','Ballaghaderreen','Roscommon',1911,553,43,3610000,3946000,'State-Funded','Fair','Traditional','General Curriculum','Swimming','Coding','Basic','Basic','Moderate','English','Large',5,14900);
Insert Into  School Values (1007,'Christian Brothers, Synge St.','Primary','Independent','Co-Educational','Belmullet','Mayo',1969,174,8,32100,1080000,'Private','Very Good','Project_Based','General Curriculum','Soccer','Music','Basic','Moderate','Advanced','Irish','Medium',5,5200);
Insert Into  School Values (1008,'Loreto College','Primary','ETB','Co-Educational','Tuam','Galway',1962,121,6,584000,594000,'State-Funded','Very Good','Project_Based','STEM','Basketball','Music','Elite','Basic','Advanced','English','Small',5,6000);
Insert Into  School Values (1009,'St Pauls College','Primary','Catholic','Co-Educational','Enniscrone','Sligo',1989,51,3,165000,286000,'Mixed','Fair','Project_Based','Irish Language','Tennis','Drama','Extensive','Moderate','Basic','English','Small',3,2800);
Insert Into  School Values (1010,'Colaiste Eoin','Primary','ETB','Co-Educational','Manorhamilton','Leitrim',1998,145,9,754000,871000,'State-Funded','Good','Specialist','STEM','Gaelic Football','Coding','Elite','Moderate','Moderate','English','Small',5,3000);
Insert Into  School Values (1011,'St Johns College De La Salle','Primary','Educate Together','Co-Educational','Westport','Mayo',1975,203,11,1040000,1109000,'State-Funded','Fair','Montessori','Irish Language','Rugby','Debating','Elite','Moderate','Advanced','Irish','Medium',4,3800);
Insert Into  School Values (1012,'St Laurence College','Primary','Church_Of_Ireland','Co-Educational','Castlerea','Roscommon',1979,384,19,1570000,1740000,'State-Funded','Excellent','Traditional','STEM','Gaelic Football','Science_Club','Moderate','Moderate','Advanced','English','Medium',4,9000);
Insert Into  School Values (1013,'St Benildus College','Primary','Methodist','Co-Educational','Ballaghaderreen','Roscommon',1963,374,20,1676000,1897000,'State-Funded','Good','Mixed','Sports and Wellbeing','Soccer','Music','Basic','Basic','Advanced','Irish','Medium',2,2900);
Insert Into  School Values (1014,'Assumption Secondary School','Special','ETB','Co-Educational','Carrick-on-Shannon','Leitrim',1941,48,8,873000,961000,'State-Funded','Fair','Specialist','Life Skills','Soccer','Coding','Extensive','Basic','Advanced','English','Small',5,9000);
Insert Into  School Values (1015,'Ardscoil Ris','Community','Catholic','Co-Educational','Manorhamilton','Leitrim',1913,481,31,2860000,3300000,'State-Funded','Good','Specialist','General Curriculum','Hurling','Drama','Extensive','Extensive','Moderate','Irish','Large',5,8500);
Insert Into  School Values (1016,'Colaiste Eoin','Primary','Church_Of_Ireland','Co-Educational','Ballymote','Sligo',1952,387,23,1066000,1970000,'Mixed','Very Good','Traditional','STEM','Hurling','Drama','Basic','Moderate','Excellent','English','Medium',4,8000);
Insert Into  School Values (1017,'St Conleths College','Primary','Catholic','Co-Educational','Roscommon','Roscommon',1983,273,13,1130000,1240000,'State-Funded','Excellent','Traditional','STEM','Soccer','Charity_Work','Moderate','Basic','Basic','English','Medium',4,5100);
Insert Into  School Values (1018,'St Michaels Secondary School','Secondary','Catholic','Girls','Castlerea','Roscommon',1947,516,35,3113000,3325000,'State-Funded','Very Good','Traditional','Languages','Soccer','Science_Club','Moderate','Moderate','Advanced','English','Large',5,8800);
Insert Into  School Values (1019,'Mount Carmel Secondary School','Secondary','ETB','Co-Educational','Claremorris','Mayo',1993,529,38,3450000,3840000,'State-Funded','Very Good','Specialist','Business and Enterprise','Rugby','Coding','Basic','Extensive','Excellent','English','Large',4,9000);
Insert Into  School Values (1020,'St Marys Secondary School','Special','Catholic','Co-Educational','Boyle','Roscommon',1976,108,15,2450000,2577000,'State-Funded','Good','Specialist','Life Skills','Soccer','Drama','Extensive','Moderate','Advanced','Irish','Small',5,11900);
Insert Into  School Values (1021,'Maryfield College','Primary','Independent','Co-Educational','Tubbercurry','Sligo',1963,335,19,106000,1670000,'Private','Very Good','Mixed','STEM','Rugby','Literature','Extensive','Moderate','Advanced','English','Medium',2,2000);
Insert Into  School Values (1022,'Colaiste Bride','Special','Catholic','Co-Educational','Westport','Mayo',1948,39,6,868000,967000,'State-Funded','Very Good','Specialist','Sensory and Therapeutic Learning','Gaelic Football','Art','Moderate','Basic','Moderate','English','Small',2,2000);
Insert Into  School Values (1023,'St Vincents C.B.S. Glasnevin','Primary','Church_Of_Ireland','Girls','Claremorris','Mayo',1987,441,22,575000,2151000,'Charitable','Very Good','Traditional','STEM','Basketball','Charity_Work','Moderate','Moderate','Moderate','English','Large',4,3200);
Insert Into  School Values (1024,'Moyle Park College','Secondary','Church_Of_Ireland','Boys','Ballymote','Sligo',1971,678,43,4140000,4320000,'State-Funded','Very Good','Mixed','Languages','Hockey','Debating','Basic','Moderate','Moderate','English','Large',5,13700);
Insert Into  School Values (1025,'Dominican College','Secondary','Catholic','Boys','Castlerea','Roscommon',1916,631,49,4017000,4350000,'State-Funded','Fair','Other','Agricultural Science','Gaelic Football','Drama','Elite','Moderate','Basic','English','Large',2,10100);
Insert Into  School Values (1026,'Rosary College','Primary','Educate Together','Co-Educational','Ballina','Mayo',1991,338,14,1290000,1360000,'State-Funded','Excellent','Montessori','General Curriculum','Soccer','Science_Club','Moderate','Basic','Excellent','English','Medium',4,2000);
Insert Into  School Values (1027,'St Benildus College','Secondary','Church_Of_Ireland','Co-Educational','Castlebar','Mayo',1986,991,75,4491000,7307000,'Mixed','Good','Mixed','Business and Enterprise','Gaelic Football','Coding','Basic','Basic','Moderate','English','Very Large',3,4100);
Insert Into  School Values (1028,'The High School','Secondary','Church_Of_Ireland','Boys','Ballymote','Sligo',1961,380,25,2330000,2590000,'State-Funded','Very Good','Project_Based','Sports Excellence','Gaelic Football','Charity_Work','Extensive','Moderate','Basic','Irish','Medium',5,11000);
Insert Into  School Values (1029,'St Louis High School','Secondary','Educate Together','Co-Educational','Claremorris','Mayo',1902,544,45,3926000,4188000,'State-Funded','Very Good','Mixed','Business and Enterprise','Soccer','Charity_Work','Basic','Moderate','Advanced','English','Large',5,8000);
Insert Into  School Values (1030,'Rathdown School','Secondary','ETB','Co-Educational','Galway City','Galway',1958,501,39,3470000,3770000,'State-Funded','Excellent','Project_Based','Sports Excellence','Hurling','Literature','Basic','Moderate','Moderate','English','Large',3,5200);
Insert Into  School Values (1031,'Our Ladys School','Primary','ETB','Co-Educational','Westport','Mayo',1975,440,21,2128000,2165000,'State-Funded','Very Good','Montessori','Arts and Music','Gaelic Football','Debating','Moderate','Moderate','Advanced','English','Large',2,1000);
Insert Into  School Values (1032,'Clonkeen College','Secondary','Educate Together','Co-Educational','Galway City','Galway',1937,329,23,2090000,2200000,'State-Funded','Fair','Traditional','STEM','Gaelic Football','Literature','Basic','Moderate','Basic','English','Medium',3,1900);
Insert Into  School Values (1033,'St Vincents C.B.S. Glasnevin','Primary','Church_Of_Ireland','Girls','Carrick-on-Shannon','Leitrim',1965,177,11,1066000,1129000,'State-Funded','Excellent','Traditional','Arts and Music','Hockey','Art','Moderate','Moderate','Advanced','English','Medium',5,6600);
Insert Into  School Values (1034,'Rathdown School','Secondary','Catholic','Co-Educational','Tuam','Galway',1923,377,27,2680000,2780000,'State-Funded','Very Good','Project_Based','Agricultural Science','Hockey','Music','Moderate','Basic','Excellent','English','Medium',2,1000);
Insert Into  School Values (1035,'St Columbas College','Primary','ETB','Co-Educational','Castlebar','Mayo',1927,80,5,396000,435000,'State-Funded','Very Good','Traditional','Arts and Music','Rugby','Literature','Moderate','Basic','Moderate','Irish','Small',3,2700);
Insert Into  School Values (1036,'Sancta Maria College','Primary','Catholic','Co-Educational','Castlerea','Roscommon',1970,344,17,1062000,1659000,'Mixed','Good','Montessori','Sports and Wellbeing','Swimming','Debating','Elite','Basic','Moderate','Irish','Medium',4,4000);
Insert Into  School Values (1037,'Loreto College','Primary','Catholic','Co-Educational','Loughrea','Galway',1966,132,7,1070000,1080000,'State-Funded','Fair','Mixed','Arts and Music','Hurling','Art','Extensive','Moderate','Advanced','English','Small',3,3000);
Insert Into  School Values (1038,'Ardscoil La Salle','Primary','Catholic','Co-Educational','Ballinamore','Leitrim',1974,305,15,1232000,1380000,'State-Funded','Fair','Specialist','STEM','Basketball','Debating','Moderate','Moderate','Basic','English','Medium',5,7000);
Insert Into  School Values (1039,'Da La Salle College','Primary','Catholic','Co-Educational','Castlebar','Mayo',1987,416,24,2190000,2250000,'State-Funded','Good','Project_Based','STEM','Rugby','Debating','Extensive','Moderate','Moderate','English','Large',4,6200);
Insert Into  School Values (1040,'St Raphaelas Secondary School','Community','ETB','Co-Educational','Ballymote','Sligo',1987,302,23,2025000,2205000,'State-Funded','Good','Project_Based','Business and Enterprise','Soccer','Art','Moderate','Basic','Moderate','English','Medium',2,4100);
  /* Table Name:Field_Trip  */
Select count(*) from School;

  /* Table Name:Field_Trip  */

  /*Trip_Id,School_Id,Trip_Name,Student_Category,Destination,Trip_Type,Main_Activity,Activity_Category,Transport,Trip_Date,Num_Students,Num_Teachers,Contribution_Per_Student,Total_Trip_Cost,Risk_Assessment_Level,Trip_Status, */
Insert Into  Field_Trip Values (7001,1001,'ATU Sligo Visit','Transition Year','Atlantic TU, Sligo','College Visit','Campus tour and open day','Educational','Minibus','17-Mar-26',20,2,15,310,'Low','Completed');
Insert Into  Field_Trip Values (7002,1001,'UCH Limerick Concert','Junior Cycle','Univ. Concert Hall, Limerick','Concert','Attending a live concert','Cultural','Train','22-Apr-26',27,2,45,1270,'Medium','Completed');
Insert Into  Field_Trip Values (7003,1001,'Aran Islands Field Study','Mixed','Inis Mor, Aran Islands','Field Study','Geography fieldwork','Educational','Ferry','23-Mar-26',24,2,40,1040,'Medium','Completed');
Insert Into  Field_Trip Values (7004,1002,'Country Life Museum Visit','Mixed','Country Life Museum, Mayo','Museum','Exhibition tour','Educational','Minibus','26-Jan-26',19,2,15,340,'Low','Completed');
Insert Into  Field_Trip Values (7005,1002,'Kilmainham Gaol Tour','Mixed','Kilmainham Gaol, Dublin','History Tour','Guided historical tour','Cultural','Coach','13-Oct-26',36,3,40,1380,'Low','Completed');
Insert Into  Field_Trip Values (7006,1002,'Atlantaquaria Visit','Senior Cycle','Galway Atlantaquaria, Galway','Science Visit','Guided laboratory tour','Educational','Coach','20-Nov-26',82,6,30,2400,'Low','Approved');
Insert Into  Field_Trip Values (7007,1002,'Gaiety Theatre Trip','Transition Year','Gaiety Theatre, Dublin','Theatre','Backstage tour and workshop','Cultural','Coach','27-Apr-26',74,5,35,2710,'Low','Completed');
Insert Into  Field_Trip Values (7008,1002,'Cuilcagh Trail Hike','Transition Year','Cuilcagh Trail, Fermanagh','Hiking','Nature trail walk','Outdoor','Minibus','22-Apr-26',90,6,25,2650,'Medium','Completed');
Insert Into  Field_Trip Values (7009,1003,'Newgrange History Tour','Mixed','Newgrange, Co. Meath','History Tour','Archaeological workshop','Cultural','Coach','12-Sep-25',88,6,25,2390,'Low','Completed');
Insert Into  Field_Trip Values (7010,1003,'Derry City Walls Tour','Junior Cycle','Derry City Walls, Derry','History Tour','Heritage site exploration','Cultural','Minibus','16-Oct-26',78,6,40,3620,'Medium','Completed');
Insert Into  Field_Trip Values (7011,1003,'EPIC Museum Visit','Transition Year','EPIC Museum, Dublin','Museum','Exhibition tour','Educational','Minibus','14-Apr-26',27,2,25,680,'Medium','Completed');
Insert Into  Field_Trip Values (7012,1004,'Galway City Museum Visit','Junior Cycle','Galway City Museum, Galway','Museum','Interactive workshop','Educational','Minibus','15-May-26',68,5,15,1000,'Low','Completed');
Insert Into  Field_Trip Values (7013,1004,'Lough Corrib Field Study','Senior Cycle','Lough Corrib, Co. Galway','Field Study','Geography fieldwork','Educational','Minibus','22-Sep-26',58,4,25,1430,'Medium','Completed');
Insert Into  Field_Trip Values (7014,1004,'Abbey Theatre Trip','Mixed','Abbey Theatre, Dublin','Theatre','Backstage tour and workshop','Cultural','Coach','13-Jan-26',65,5,35,2400,'Low','Completed');
Insert Into  Field_Trip Values (7015,1004,'Newgrange History Tour','Senior Cycle','Newgrange, Co. Meath','History Tour','Archaeological workshop','Cultural','Coach','23-Dec-25',18,2,40,770,'Low','Completed');
Insert Into  Field_Trip Values (7016,1005,'Lough Corrib Field Study','Mixed','Lough Corrib, Co. Galway','Field Study','Geography fieldwork','Educational','Coach','30-Oct-25',32,4,15,470,'Low','Completed');
Insert Into  Field_Trip Values (7017,1005,'Teagasc Research Visit','Mixed','Teagasc Centre, Co. Carlow','Science Visit','Hands-on science workshop','Educational','Minibus','01-Apr-26',38,4,30,1160,'Low','Completed');
Insert Into  Field_Trip Values (7018,1006,'Rock of Cashel Tour','Senior Cycle','Rock of Cashel, Co. Tipperary','History Tour','Guided historical tour','Cultural','Coach','03-Mar-26',71,5,25,1650,'Low','Completed');
Insert Into  Field_Trip Values (7019,1006,'Cuilcagh Trail Hike','Transition Year','Cuilcagh Trail, Fermanagh','Hiking','Nature trail walk','Outdoor','Coach','08-Oct-26',42,4,20,770,'High','Completed');
Insert Into  Field_Trip Values (7020,1006,'Delphi Adventure Day','Transition Year','Delphi Resort, Co. Mayo','Adventure Centre','Raft building','Outdoor','Coach','09-Oct-26',90,6,70,6840,'Medium','Completed');
Insert Into  Field_Trip Values (7021,1006,'UCH Limerick Concert','Transition Year','Univ. Concert Hall, Limerick','Concert','Attending a live concert','Cultural','Train','03-Mar-26',37,3,60,2130,'Low','Completed');
Insert Into  Field_Trip Values (7022,1006,'National Concert Hall Trip','Junior Cycle','National Concert Hall, Dublin','Concert','Attending a live concert','Cultural','Coach','05-Mar-26',31,3,45,1650,'Medium','Completed');
Insert Into  Field_Trip Values (7023,1007,'Abbey Theatre Trip','Primary','Abbey Theatre, Dublin','Theatre','Backstage tour and workshop','Cultural','Minibus','10-Dec-26',16,2,35,560,'Low','Approved');
Insert Into  Field_Trip Values (7024,1007,'Killary Adventure Day','Primary','Killary Centre, Co. Galway','Adventure Centre','Archery and climbing','Outdoor','Coach','29-Jan-26',19,2,60,1300,'Medium','Completed');
Insert Into  Field_Trip Values (7025,1007,'Kilmainham Gaol Tour','Primary','Kilmainham Gaol, Dublin','History Tour','Heritage site exploration','Cultural','Minibus','26-Dec-25',50,5,25,1160,'Medium','Completed');
Insert Into  Field_Trip Values (7026,1007,'Country Life Museum Visit','Primary','Country Life Museum, Mayo','Museum','Interactive workshop','Educational','Minibus','18-Nov-25',21,3,20,370,'Low','Completed');
Insert Into  Field_Trip Values (7027,1007,'Ceide Fields Tour','Primary','Ceide Fields, Co. Mayo','History Tour','Archaeological workshop','Cultural','Coach','15-Jun-26',38,4,30,1300,'Medium','Completed');
Insert Into  Field_Trip Values (7028,1008,'Lough Corrib Field Study','Primary','Lough Corrib, Co. Galway','Field Study','Geography fieldwork','Educational','Coach','18-Dec-25',33,4,25,800,'Medium','Completed');
Insert Into  Field_Trip Values (7029,1008,'Burren Field Study','Primary','Burren National Park, Co. Clare','Field Study','Ecology and habitat survey','Educational','Minibus','19-Oct-26',50,5,35,1930,'Medium','Completed');
Insert Into  Field_Trip Values (7030,1008,'Birr Castle Science Visit','Primary','Birr Castle, Co. Offaly','Science Visit','Hands-on science workshop','Educational','Coach','27-Feb-26',26,3,30,990,'Low','Completed');
Insert Into  Field_Trip Values (7031,1008,'Teagasc Research Visit','Primary','Teagasc Centre, Co. Carlow','Science Visit','Guided laboratory tour','Educational','Coach','12-Mar-26',24,3,35,850,'Medium','Completed');
Insert Into  Field_Trip Values (7032,1008,'Lough Key Adventure Day','Primary','Lough Key Park, Roscommon','Adventure Centre','Raft building','Outdoor','Minibus','26-Sep-25',20,3,40,910,'High','Completed');
Insert Into  Field_Trip Values (7033,1009,'Country Life Museum Visit','Primary','Country Life Museum, Mayo','Museum','Interactive workshop','Educational','Train','27-Oct-25',32,4,25,720,'Low','Completed');
Insert Into  Field_Trip Values (7034,1009,'Birr Castle Science Visit','Primary','Birr Castle, Co. Offaly','Science Visit','Hands-on science workshop','Educational','Coach','02-Feb-26',29,3,30,750,'Low','Completed');
Insert Into  Field_Trip Values (7035,1009,'Lough Key Adventure Day','Primary','Lough Key Park, Roscommon','Adventure Centre','Raft building','Outdoor','Coach','15-May-26',15,2,50,770,'Medium','Completed');
Insert Into  Field_Trip Values (7036,1010,'National Museum Visit','Primary','National Museum, Dublin','Museum','Interactive workshop','Educational','Train','08-Apr-26',16,2,15,210,'Low','Completed');
Insert Into  Field_Trip Values (7037,1010,'Delphi Adventure Day','Primary','Delphi Resort, Co. Mayo','Adventure Centre','Raft building','Outdoor','Minibus','24-Apr-26',16,3,40,780,'High','Completed');
Insert Into  Field_Trip Values (7038,1010,'National Museum Visit','Primary','National Museum, Dublin','Museum','Interactive workshop','Educational','Coach','06-Feb-26',42,5,25,970,'Low','Completed');
Insert Into  Field_Trip Values (7039,1010,'Derry City Walls Tour','Primary','Derry City Walls, Derry','History Tour','Archaeological workshop','Cultural','Minibus','27-Feb-26',22,3,20,540,'Low','Cancelled');
Insert Into  Field_Trip Values (7040,1010,'Croagh Patrick Hike','Primary','Croagh Patrick, Co. Mayo','Hiking','Guided mountain hike','Outdoor','Coach','09-Oct-25',31,4,20,700,'Medium','Cancelled');
Insert Into  Field_Trip Values (7041,1011,'Lough Corrib Field Study','Primary','Lough Corrib, Co. Galway','Field Study','Ecology and habitat survey','Educational','Minibus','03-Feb-26',35,4,15,480,'Low','Completed');
Insert Into  Field_Trip Values (7042,1011,'Dublin Zoo Visit','Primary','Dublin Zoo, Dublin','Science Visit','Hands-on science workshop','Educational','Minibus','10-Oct-25',44,5,15,740,'Low','Completed');
Insert Into  Field_Trip Values (7043,1011,'National Museum Visit','Primary','National Museum, Dublin','Museum','Interactive workshop','Educational','Train','02-Oct-25',27,3,20,560,'Low','Completed');
Insert Into  Field_Trip Values (7044,1011,'Town Hall Theatre Trip','Primary','Town Hall Theatre, Galway','Theatre','Live theatre performance','Cultural','Train','27-May-26',26,3,40,1260,'Low','Completed');
Insert Into  Field_Trip Values (7045,1012,'Galway City Museum Visit','Primary','Galway City Museum, Galway','Museum','Interactive workshop','Educational','Minibus','17-Mar-26',18,2,25,430,'Medium','Completed');
Insert Into  Field_Trip Values (7046,1012,'Delphi Adventure Day','Primary','Delphi Resort, Co. Mayo','Adventure Centre','Raft building','Outdoor','Coach','06-Nov-25',37,4,60,2640,'Medium','Completed');
Insert Into  Field_Trip Values (7047,1012,'Killary Adventure Day','Primary','Killary Centre, Co. Galway','Adventure Centre','Raft building','Outdoor','Minibus','14-Sep-26',36,5,65,2710,'High','Completed');
Insert Into  Field_Trip Values (7048,1012,'Hawks Well Theatre Trip','Primary','Hawks Well Theatre, Sligo','Theatre','Backstage tour and workshop','Cultural','Train','28-Sep-26',38,4,30,1290,'Low','Completed');
Insert Into  Field_Trip Values (7049,1013,'Rock of Cashel Tour','Primary','Rock of Cashel, Co. Tipperary','History Tour','Archaeological workshop','Cultural','Coach','20-Feb-26',47,5,40,2140,'Medium','Completed');
Insert Into  Field_Trip Values (7050,1013,'Diamond Hill Hike','Primary','Diamond Hill, Connemara','Hiking','Guided mountain hike','Outdoor','Coach','04-Sep-26',25,4,10,250,'High','Cancelled');
Insert Into  Field_Trip Values (7051,1014,'Glendalough Hike','Mixed','Glendalough, Co. Wicklow','Hiking','Nature trail walk','Outdoor','Coach','09-Dec-25',48,6,25,1310,'High','Completed');
Insert Into  Field_Trip Values (7052,1014,'Birr Castle Science Visit','Mixed','Birr Castle, Co. Offaly','Science Visit','Hands-on science workshop','Educational','Minibus','16-Oct-26',48,5,35,2050,'Low','Completed');
Insert Into  Field_Trip Values (7053,1014,'Lough Corrib Field Study','Mixed','Lough Corrib, Co. Galway','Field Study','Ecology and habitat survey','Educational','Minibus','03-Nov-25',48,6,35,1740,'High','Completed');
Insert Into  Field_Trip Values (7054,1014,'Country Life Museum Visit','Mixed','Country Life Museum, Mayo','Museum','Interactive workshop','Educational','Minibus','27-Nov-26',33,4,15,500,'Medium','Planned');
Insert Into  Field_Trip Values (7055,1014,'Ceide Fields Tour','Mixed','Ceide Fields, Co. Mayo','History Tour','Heritage site exploration','Cultural','Minibus','15-Sep-25',48,5,40,2130,'Low','Cancelled');
Insert Into  Field_Trip Values (7056,1015,'Aran Islands Field Study','Senior Cycle','Inis Mor, Aran Islands','Field Study','Ecology and habitat survey','Educational','Ferry','11-Nov-25',32,3,40,1380,'Low','Completed');
Insert Into  Field_Trip Values (7057,1015,'Croagh Patrick Hike','Junior Cycle','Croagh Patrick, Co. Mayo','Hiking','Nature trail walk','Outdoor','Minibus','29-May-26',42,4,20,890,'High','Completed');
Insert Into  Field_Trip Values (7058,1015,'National Concert Hall Trip','Senior Cycle','National Concert Hall, Dublin','Concert','Attending a live concert','Cultural','Coach','03-Oct-25',21,2,50,1190,'Low','Completed');
Insert Into  Field_Trip Values (7059,1015,'Town Hall Theatre Trip','Mixed','Town Hall Theatre, Galway','Theatre','Backstage tour and workshop','Cultural','Train','01-Sep-25',80,6,40,3260,'Low','Completed');
Insert Into  Field_Trip Values (7060,1015,'Croagh Patrick Hike','Mixed','Croagh Patrick, Co. Mayo','Hiking','Guided mountain hike','Outdoor','Minibus','18-May-26',23,3,20,500,'High','Completed');
Insert Into  Field_Trip Values (7061,1016,'Lough Key Adventure Day','Primary','Lough Key Park, Roscommon','Adventure Centre','Raft building','Outdoor','Coach','24-Oct-25',37,5,50,2060,'High','Completed');
Insert Into  Field_Trip Values (7062,1016,'Croagh Patrick Hike','Primary','Croagh Patrick, Co. Mayo','Hiking','Guided mountain hike','Outdoor','Minibus','04-May-26',49,5,20,1160,'Medium','Completed');
Insert Into  Field_Trip Values (7063,1016,'Hawks Well Theatre Trip','Primary','Hawks Well Theatre, Sligo','Theatre','Backstage tour and workshop','Cultural','Coach','09-Feb-26',33,4,40,1650,'Low','Completed');
Insert Into  Field_Trip Values (7064,1016,'Delphi Adventure Day','Primary','Delphi Resort, Co. Mayo','Adventure Centre','Archery and climbing','Outdoor','Coach','17-Feb-26',33,4,70,2710,'Medium','Completed');
Insert Into  Field_Trip Values (7065,1017,'Hawks Well Theatre Trip','Primary','Hawks Well Theatre, Sligo','Theatre','Backstage tour and workshop','Cultural','Minibus','18-Dec-26',36,4,35,1300,'Medium','Planned');
Insert Into  Field_Trip Values (7066,1017,'Ceide Fields Tour','Primary','Ceide Fields, Co. Mayo','History Tour','Heritage site exploration','Cultural','Minibus','30-Jan-26',26,3,25,620,'Low','Completed');
Insert Into  Field_Trip Values (7067,1017,'Cuilcagh Trail Hike','Primary','Cuilcagh Trail, Fermanagh','Hiking','Guided mountain hike','Outdoor','Minibus','19-Jan-26',43,5,25,1090,'Low','Completed');
Insert Into  Field_Trip Values (7068,1017,'Killary Adventure Day','Primary','Killary Centre, Co. Galway','Adventure Centre','Kayaking and team challenges','Outdoor','Coach','18-Sep-25',16,2,60,1140,'Medium','Completed');
Insert Into  Field_Trip Values (7069,1018,'Country Life Museum Visit','Senior Cycle','Country Life Museum, Mayo','Museum','Interactive workshop','Educational','Minibus','10-Mar-26',19,2,25,580,'Low','Completed');
Insert Into  Field_Trip Values (7070,1018,'Clew Bay Field Study','Transition Year','Clew Bay, Co. Mayo','Field Study','Ecology and habitat survey','Educational','Minibus','05-Dec-25',55,4,20,1000,'Medium','Completed');
Insert Into  Field_Trip Values (7071,1018,'Galway City Museum Visit','Junior Cycle','Galway City Museum, Galway','Museum','Exhibition tour','Educational','Minibus','12-Dec-25',72,5,25,1940,'Low','Completed');
Insert Into  Field_Trip Values (7072,1018,'Aran Islands Field Study','Junior Cycle','Inis Mor, Aran Islands','Field Study','Ecology and habitat survey','Educational','Ferry','11-Feb-26',71,6,35,3150,'High','Completed');
Insert Into  Field_Trip Values (7073,1018,'EPIC Museum Visit','Senior Cycle','EPIC Museum, Dublin','Museum','Exhibition tour','Educational','Minibus','12-Dec-25',37,3,25,780,'Medium','Completed');
Insert Into  Field_Trip Values (7074,1019,'University of Limerick Visit','Senior Cycle','Univ. of Limerick, Limerick','College Visit','Campus tour and open day','Educational','Minibus','15-Oct-25',74,5,15,1170,'Medium','Completed');
Insert Into  Field_Trip Values (7075,1019,'Hawks Well Theatre Trip','Mixed','Hawks Well Theatre, Sligo','Theatre','Backstage tour and workshop','Cultural','Minibus','27-Apr-26',88,6,45,4650,'Low','Completed');
Insert Into  Field_Trip Values (7076,1019,'National Concert Hall Trip','Transition Year','National Concert Hall, Dublin','Concert','Music workshop with performers','Cultural','Coach','25-Dec-25',30,2,40,1130,'Low','Cancelled');
Insert Into  Field_Trip Values (7077,1019,'Burren Field Study','Senior Cycle','Burren National Park, Co. Clare','Field Study','Geography fieldwork','Educational','Minibus','03-Feb-26',40,3,30,1110,'Medium','Completed');
Insert Into  Field_Trip Values (7078,1020,'Glendalough Hike','Mixed','Glendalough, Co. Wicklow','Hiking','Nature trail walk','Outdoor','Minibus','30-Sep-26',87,9,25,2030,'Low','Completed');
Insert Into  Field_Trip Values (7079,1020,'Town Hall Theatre Trip','Mixed','Town Hall Theatre, Galway','Theatre','Backstage tour and workshop','Cultural','Minibus','19-Oct-26',84,9,45,4220,'Low','Completed');
Insert Into  Field_Trip Values (7080,1020,'Burren Field Study','Mixed','Burren National Park, Co. Clare','Field Study','Ecology and habitat survey','Educational','Coach','13-Nov-25',71,8,25,1880,'Medium','Completed');
Insert Into  Field_Trip Values (7081,1020,'Clew Bay Field Study','Mixed','Clew Bay, Co. Mayo','Field Study','Ecology and habitat survey','Educational','Minibus','02-Jan-26',31,4,30,820,'Medium','Completed');
Insert Into  Field_Trip Values (7082,1020,'Diamond Hill Hike','Mixed','Diamond Hill, Connemara','Hiking','Guided mountain hike','Outdoor','Coach','06-Jan-26',21,3,15,370,'Medium','Completed');
Insert Into  Field_Trip Values (7083,1021,'Diamond Hill Hike','Primary','Diamond Hill, Connemara','Hiking','Nature trail walk','Outdoor','Minibus','17-Oct-25',47,5,25,1240,'Medium','Completed');
Insert Into  Field_Trip Values (7084,1021,'Glendalough Hike','Primary','Glendalough, Co. Wicklow','Hiking','Nature trail walk','Outdoor','Minibus','29-Apr-26',18,2,20,380,'Low','Completed');
Insert Into  Field_Trip Values (7085,1022,'Benbulben Hike','Mixed','Benbulben, Co. Sligo','Hiking','Nature trail walk','Outdoor','Minibus','09-Dec-25',39,4,15,680,'Medium','Completed');
Insert Into  Field_Trip Values (7086,1022,'Teagasc Research Visit','Mixed','Teagasc Centre, Co. Carlow','Science Visit','Hands-on science workshop','Educational','Train','05-Nov-25',39,4,30,1220,'Medium','Completed');
Insert Into  Field_Trip Values (7087,1023,'Birr Castle Science Visit','Primary','Birr Castle, Co. Offaly','Science Visit','Guided laboratory tour','Educational','Coach','10-Nov-25',27,3,25,590,'Low','Completed');
Insert Into  Field_Trip Values (7088,1023,'Glendalough Hike','Primary','Glendalough, Co. Wicklow','Hiking','Nature trail walk','Outdoor','Coach','14-Sep-26',35,5,15,530,'High','Completed');
Insert Into  Field_Trip Values (7089,1023,'Abbey Theatre Trip','Primary','Abbey Theatre, Dublin','Theatre','Backstage tour and workshop','Cultural','Minibus','26-Jun-26',16,2,40,750,'Low','Completed');
Insert Into  Field_Trip Values (7090,1023,'Teagasc Research Visit','Primary','Teagasc Centre, Co. Carlow','Science Visit','Guided laboratory tour','Educational','Minibus','02-Oct-26',29,3,30,780,'Medium','Completed');
Insert Into  Field_Trip Values (7091,1024,'Diamond Hill Hike','Junior Cycle','Diamond Hill, Connemara','Hiking','Nature trail walk','Outdoor','Coach','30-Mar-26',71,5,15,910,'Medium','Completed');
Insert Into  Field_Trip Values (7092,1024,'UCH Limerick Concert','Junior Cycle','Univ. Concert Hall, Limerick','Concert','Music workshop with performers','Cultural','Coach','28-Nov-25',86,6,50,4800,'Low','Completed');
Insert Into  Field_Trip Values (7093,1024,'TUS Athlone Visit','Senior Cycle','TUS, Athlone','College Visit','Course information session','Educational','Train','25-Dec-25',48,4,10,410,'Low','Completed');
Insert Into  Field_Trip Values (7094,1024,'Abbey Theatre Trip','Transition Year','Abbey Theatre, Dublin','Theatre','Live theatre performance','Cultural','Minibus','26-Jan-26',59,4,45,3110,'Low','Completed');
Insert Into  Field_Trip Values (7095,1024,'Birr Castle Science Visit','Mixed','Birr Castle, Co. Offaly','Science Visit','Guided laboratory tour','Educational','Coach','18-Dec-26',52,4,35,1810,'Low','Approved');
Insert Into  Field_Trip Values (7096,1025,'Killary Adventure Day','Transition Year','Killary Centre, Co. Galway','Adventure Centre','Kayaking and team challenges','Outdoor','Minibus','01-Jan-26',86,7,40,3690,'High','Completed');
Insert Into  Field_Trip Values (7097,1025,'Delphi Adventure Day','Transition Year','Delphi Resort, Co. Mayo','Adventure Centre','Kayaking and team challenges','Outdoor','Coach','10-Nov-25',67,5,55,4140,'Medium','Cancelled');
Insert Into  Field_Trip Values (7098,1026,'Country Life Museum Visit','Primary','Country Life Museum, Mayo','Museum','Exhibition tour','Educational','Train','01-Oct-25',27,3,20,470,'Medium','Completed');
Insert Into  Field_Trip Values (7099,1026,'Dublin Zoo Visit','Primary','Dublin Zoo, Dublin','Science Visit','Guided laboratory tour','Educational','Coach','03-Nov-26',41,5,20,840,'Medium','Approved');
Insert Into  Field_Trip Values (7100,1026,'Abbey Theatre Trip','Primary','Abbey Theatre, Dublin','Theatre','Backstage tour and workshop','Cultural','Coach','19-Feb-26',15,2,35,660,'Low','Completed');
Insert Into  Field_Trip Values (7101,1026,'Glendalough Hike','Primary','Glendalough, Co. Wicklow','Hiking','Nature trail walk','Outdoor','Minibus','23-Apr-26',32,4,10,340,'Medium','Completed');
Insert Into  Field_Trip Values (7102,1027,'Clew Bay Field Study','Senior Cycle','Clew Bay, Co. Mayo','Field Study','Ecology and habitat survey','Educational','Coach','07-Apr-26',37,3,30,1220,'Medium','Completed');
Insert Into  Field_Trip Values (7103,1027,'3Arena Concert','Junior Cycle','3Arena, Dublin','Concert','Music workshop with performers','Cultural','Train','17-Apr-26',56,4,30,1580,'Medium','Cancelled');
Insert Into  Field_Trip Values (7104,1027,'University of Limerick Visit','Senior Cycle','Univ. of Limerick, Limerick','College Visit','Course information session','Educational','Coach','31-Oct-25',48,4,20,760,'Low','Completed');
Insert Into  Field_Trip Values (7105,1028,'Town Hall Theatre Trip','Senior Cycle','Town Hall Theatre, Galway','Theatre','Backstage tour and workshop','Cultural','Train','18-Nov-25',52,4,25,1610,'Low','Completed');
Insert Into  Field_Trip Values (7106,1028,'Teagasc Research Visit','Senior Cycle','Teagasc Centre, Co. Carlow','Science Visit','Hands-on science workshop','Educational','Train','09-Oct-26',42,3,30,1370,'Medium','Completed');
Insert Into  Field_Trip Values (7107,1028,'Derry City Walls Tour','Senior Cycle','Derry City Walls, Derry','History Tour','Guided historical tour','Cultural','Coach','02-Jun-26',22,2,40,880,'Medium','Completed');
Insert Into  Field_Trip Values (7108,1028,'Newgrange History Tour','Mixed','Newgrange, Co. Meath','History Tour','Heritage site exploration','Cultural','Minibus','29-Sep-25',89,6,40,3790,'Low','Completed');
Insert Into  Field_Trip Values (7109,1028,'Dublin Zoo Visit','Mixed','Dublin Zoo, Dublin','Science Visit','Hands-on science workshop','Educational','Train','09-Jan-26',74,5,20,1430,'Low','Completed');
Insert Into  Field_Trip Values (7110,1029,'Abbey Theatre Trip','Junior Cycle','Abbey Theatre, Dublin','Theatre','Live theatre performance','Cultural','Train','30-Apr-26',23,2,20,580,'Low','Completed');
Insert Into  Field_Trip Values (7111,1029,'UCH Limerick Concert','Transition Year','Univ. Concert Hall, Limerick','Concert','Music workshop with performers','Cultural','Train','09-Dec-26',62,5,40,3010,'Medium','Approved');
Insert Into  Field_Trip Values (7112,1029,'Dublin Zoo Visit','Transition Year','Dublin Zoo, Dublin','Science Visit','Hands-on science workshop','Educational','Coach','02-Nov-26',83,6,15,1610,'Low','Approved');
Insert Into  Field_Trip Values (7113,1029,'Teagasc Research Visit','Senior Cycle','Teagasc Centre, Co. Carlow','Science Visit','Hands-on science workshop','Educational','Train','20-Jan-26',63,5,20,1240,'Medium','Cancelled');
Insert Into  Field_Trip Values (7114,1029,'Ceide Fields Tour','Junior Cycle','Ceide Fields, Co. Mayo','History Tour','Archaeological workshop','Cultural','Minibus','17-Apr-26',17,2,20,340,'Low','Completed');
Insert Into  Field_Trip Values (7115,1030,'Ceide Fields Tour','Transition Year','Ceide Fields, Co. Mayo','History Tour','Archaeological workshop','Cultural','Coach','11-Nov-25',44,3,35,1840,'Low','Cancelled');
Insert Into  Field_Trip Values (7116,1030,'Birr Castle Science Visit','Transition Year','Birr Castle, Co. Offaly','Science Visit','Guided laboratory tour','Educational','Coach','31-Mar-26',53,4,35,2130,'Medium','Completed');
Insert Into  Field_Trip Values (7117,1030,'University of Limerick Visit','Transition Year','Univ. of Limerick, Limerick','College Visit','Course information session','Educational','Minibus','08-Oct-26',21,2,20,490,'Medium','Completed');
Insert Into  Field_Trip Values (7118,1031,'EPIC Museum Visit','Primary','EPIC Museum, Dublin','Museum','Interactive workshop','Educational','Minibus','13-Nov-25',45,5,15,830,'Low','Completed');
Insert Into  Field_Trip Values (7119,1031,'EPIC Museum Visit','Primary','EPIC Museum, Dublin','Museum','Exhibition tour','Educational','Train','09-Mar-26',30,3,20,520,'Low','Completed');
Insert Into  Field_Trip Values (7120,1032,'Country Life Museum Visit','Junior Cycle','Country Life Museum, Mayo','Museum','Exhibition tour','Educational','Minibus','04-May-26',20,2,15,340,'Medium','Completed');
Insert Into  Field_Trip Values (7121,1032,'National Museum Visit','Senior Cycle','National Museum, Dublin','Museum','Exhibition tour','Educational','Coach','04-May-26',39,3,15,630,'Medium','Completed');
Insert Into  Field_Trip Values (7122,1032,'ATU Sligo Visit','Transition Year','Atlantic TU, Sligo','College Visit','Course information session','Educational','Train','03-Mar-26',56,4,15,700,'Medium','Completed');
Insert Into  Field_Trip Values (7123,1033,'National Museum Visit','Primary','National Museum, Dublin','Museum','Exhibition tour','Educational','Minibus','31-Mar-26',45,5,20,790,'Medium','Completed');
Insert Into  Field_Trip Values (7124,1033,'Gaiety Theatre Trip','Primary','Gaiety Theatre, Dublin','Theatre','Live theatre performance','Cultural','Coach','30-Jan-26',31,4,35,1280,'Low','Completed');
Insert Into  Field_Trip Values (7125,1033,'EPIC Museum Visit','Primary','EPIC Museum, Dublin','Museum','Interactive workshop','Educational','Train','26-Oct-26',50,5,25,1280,'Low','Cancelled');
Insert Into  Field_Trip Values (7126,1033,'EPIC Museum Visit','Primary','EPIC Museum, Dublin','Museum','Exhibition tour','Educational','Minibus','14-Dec-26',37,4,25,1040,'Low','Approved');
Insert Into  Field_Trip Values (7127,1033,'Burren Field Study','Primary','Burren National Park, Co. Clare','Field Study','Geography fieldwork','Educational','Coach','17-Nov-25',41,5,30,1210,'Low','Completed');
Insert Into  Field_Trip Values (7128,1034,'Lough Corrib Field Study','Junior Cycle','Lough Corrib, Co. Galway','Field Study','Ecology and habitat survey','Educational','Coach','19-Jan-26',15,2,25,340,'Medium','Completed');
Insert Into  Field_Trip Values (7129,1034,'Croagh Patrick Hike','Mixed','Croagh Patrick, Co. Mayo','Hiking','Nature trail walk','Outdoor','Coach','23-Oct-26',82,6,15,1070,'Medium','Completed');
Insert Into  Field_Trip Values (7130,1035,'Country Life Museum Visit','Primary','Country Life Museum, Mayo','Museum','Exhibition tour','Educational','Minibus','09-Nov-26',30,3,15,530,'Medium','Approved');
Insert Into  Field_Trip Values (7131,1035,'Ceide Fields Tour','Primary','Ceide Fields, Co. Mayo','History Tour','Guided historical tour','Cultural','Coach','27-Nov-25',39,4,20,650,'Low','Completed');
Insert Into  Field_Trip Values (7132,1035,'Abbey Theatre Trip','Primary','Abbey Theatre, Dublin','Theatre','Backstage tour and workshop','Cultural','Train','19-Nov-26',21,3,45,970,'Medium','Approved');
Insert Into  Field_Trip Values (7133,1036,'Dublin Zoo Visit','Primary','Dublin Zoo, Dublin','Science Visit','Guided laboratory tour','Educational','Coach','26-Oct-26',35,4,20,620,'Low','Cancelled');
Insert Into  Field_Trip Values (7134,1036,'Glendalough Hike','Primary','Glendalough, Co. Wicklow','Hiking','Guided mountain hike','Outdoor','Coach','14-Sep-26',39,5,20,750,'High','Completed');
Insert Into  Field_Trip Values (7135,1036,'Birr Castle Science Visit','Primary','Birr Castle, Co. Offaly','Science Visit','Guided laboratory tour','Educational','Coach','29-Sep-26',21,3,35,730,'Low','Cancelled');
Insert Into  Field_Trip Values (7136,1036,'Rock of Cashel Tour','Primary','Rock of Cashel, Co. Tipperary','History Tour','Archaeological workshop','Cultural','Coach','05-Dec-25',46,5,30,1480,'Low','Completed');
Insert Into  Field_Trip Values (7137,1037,'Aran Islands Field Study','Primary','Inis Mor, Aran Islands','Field Study','Ecology and habitat survey','Educational','Ferry','18-Nov-25',19,2,15,340,'Low','Completed');
Insert Into  Field_Trip Values (7138,1037,'Kilmainham Gaol Tour','Primary','Kilmainham Gaol, Dublin','History Tour','Heritage site exploration','Cultural','Coach','05-Dec-25',43,5,25,980,'Low','Completed');
Insert Into  Field_Trip Values (7139,1037,'Kilmainham Gaol Tour','Primary','Kilmainham Gaol, Dublin','History Tour','Heritage site exploration','Cultural','Coach','17-Nov-26',37,4,30,1370,'Low','Approved');
Insert Into  Field_Trip Values (7140,1038,'Gaiety Theatre Trip','Primary','Gaiety Theatre, Dublin','Theatre','Backstage tour and workshop','Cultural','Train','02-Feb-26',48,5,30,1420,'Low','Completed');
Insert Into  Field_Trip Values (7141,1038,'Cuilcagh Trail Hike','Primary','Cuilcagh Trail, Fermanagh','Hiking','Nature trail walk','Outdoor','Minibus','05-Jan-26',41,5,25,970,'Medium','Completed');
Insert Into  Field_Trip Values (7142,1038,'National Museum Visit','Primary','National Museum, Dublin','Museum','Interactive workshop','Educational','Coach','16-Nov-26',34,4,20,770,'Low','Approved');
Insert Into  Field_Trip Values (7143,1038,'Aran Islands Field Study','Primary','Inis Mor, Aran Islands','Field Study','Ecology and habitat survey','Educational','Ferry','23-Mar-26',34,4,40,1390,'Low','Completed');
Insert Into  Field_Trip Values (7144,1038,'Atlantaquaria Visit','Primary','Galway Atlantaquaria, Galway','Science Visit','Hands-on science workshop','Educational','Minibus','16-Jun-26',39,4,35,1310,'Low','Completed');
Insert Into  Field_Trip Values (7145,1039,'Hawks Well Theatre Trip','Primary','Hawks Well Theatre, Sligo','Theatre','Backstage tour and workshop','Cultural','Train','09-Nov-26',28,3,30,880,'Low','Approved');
Insert Into  Field_Trip Values (7146,1039,'Abbey Theatre Trip','Primary','Abbey Theatre, Dublin','Theatre','Backstage tour and workshop','Cultural','Coach','08-Oct-25',31,4,40,1440,'Low','Cancelled');
Insert Into  Field_Trip Values (7147,1039,'Teagasc Research Visit','Primary','Teagasc Centre, Co. Carlow','Science Visit','Guided laboratory tour','Educational','Train','19-Sep-25',47,5,35,1700,'Medium','Completed');
Insert Into  Field_Trip Values (7148,1039,'Newgrange History Tour','Primary','Newgrange, Co. Meath','History Tour','Heritage site exploration','Cultural','Minibus','24-Mar-26',37,4,35,1320,'Low','Cancelled');
Insert Into  Field_Trip Values (7149,1040,'Benbulben Hike','Junior Cycle','Benbulben, Co. Sligo','Hiking','Nature trail walk','Outdoor','Coach','23-Dec-25',80,7,20,1690,'High','Completed');
Insert Into  Field_Trip Values (7150,1040,'Aran Islands Field Study','Mixed','Inis Mor, Aran Islands','Field Study','Geography fieldwork','Educational','Ferry','16-Dec-26',59,5,25,1580,'High','Approved');

Select count(*) from School;
Select count(*) from Field_Trip;