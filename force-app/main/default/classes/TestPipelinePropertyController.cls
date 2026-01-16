@isTest(SeeAllData=true)
public class TestPipelinePropertyController {
    public static Meeting_Event__c me1; 
    public static Id meId;
    
    public static testMethod void testschedule() {
        
        Test.StartTest();
         
        Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        Acc.BillingCity = 'SALT LAKE CITY';
        Acc.BillingStreet = '1930 E LOGAN AVE';
        Acc.BillingState = 'UT';
        Acc.BillingPostalCode = '84108';
        acc.Phone = '123456789';
        acc.Title_of_Properties_Owned__c = 1;
        acc.Title_Unit_Number__c = '1';
        acc.Languages__c = 'Spanish';
        acc.Status__c = 'Unreachable w/ Provided Info';
        insert Acc;

        Contact con = new Contact();
        con.FirstName = 'test';
        con.LastName = 'test';
        con.AccountId = acc.Id;
        insert con;

        Opportunity opp = new Opportunity();
        opp.Name = 'test';
        opp.AccountId = Acc.Id;
        opp.CloseDate = System.today();
        opp.StageName = 'First Meeting';
        insert opp;
        
        Property__c P = new Property__c();
        P.Title_Owner__c = Acc.Id;
        P.Name = 'ROBERT SENOUR';
        P.Title_Street__c = 'ROBERT SENOUR';
        P.Title_State__c = 'ROBERT SENOUR';
        P.Title_City__c = 'SALT LAKE CITY';
        P.Title_Zip_Code__c ='';
        P.Adjacent_to_Beach__c = 'Yes';
        p.Reonomy_Sf_of_Building_Area__c = 22.0;
        P.Title_Zoning__c = '10';
        P.Title_Year_built__c = '2010';
        P.Title_Number_of_Units__c = 450.0;
        Insert P; 
        
        Letter_Email__c lee = new Letter_Email__c();
        lee.Name = 'test';
        lee.Property__c = P.id;
        lee.Owners__c = Acc.id;
        insert lee;
       
        Note__c N = new Note__c();
        N.Property__c = P.Id;
        N.Name = 'TestName';
        N.Content__c = 'TestContent';
        Insert N;
        
        Save_Searches__c save = new Save_Searches__c();
        save.Name = 'test';
        insert save;
        
        Property_Owner__c PO = new Property_Owner__c();
        PO.Name = 'Test Name';
        PO.Owners__c = Acc.Id;
        PO.Property__c = P.Id;
        Insert PO;
        
        Log_A_Call__c lac = new Log_A_Call__c();
        lac.Comments__c = 'save.Id';
        lac.Outcome__c = 'open';
        lac.Owner__c =Acc.id;
        Insert lac;
        Letter_Email__c le = new Letter_Email__c();
        le.Name = 'test';
        insert le;
        Id meetingRecord = Schema.SObjectType.Meeting_Event__c.getRecordTypeInfosByName().get('First Meeting').getRecordTypeId();
        List<Property__c> proList = new List<Property__c>();
        proList.add(P);
        Meeting_Event__c me = new Meeting_Event__c();
        me.Name = 'test';
        me.Opportunity__c  = opp.ID;
        me.RecordTypeId = meetingRecord;//0124v000001Nft6AAC
        me.Start_Date__c = datetime.newInstance(2014, 9, 15, 12, 30, 0);
        me.End_Date__c =  datetime.newInstance(2014, 9, 15, 12, 30, 0);
        insert me;
        
        me.Start_Date__c = Date.newInstance(1960, 2, 17); 
        me.End_Date__c = Date.newInstance(1960, 2, 17); 
        me.Name = 'testing';
        update me;
        
     	me1 = new Meeting_Event__c();
        me1.Name = 'test';
        me1.RecordTypeId = meetingRecord;
        me1.Start_Date__c = datetime.newInstance(2014, 9, 15, 12, 30, 0);
        me1.End_Date__c =  datetime.newInstance(2014, 9, 15, 12, 30, 0);
        insert me1;
        meId = me1.Id;
        
        
        //String meID = String.valueOf(me.Id);
         Profile prof = [select id from profile where name LIKE '%System Administrator%'];
        User user = new User();
        user.profileId = prof.id;
        user.email = 'test@test.com';
        user.Username = 'test951357@test.com';
        user.Alias = 'test';
        user.TimeZoneSidKey = 'America/Los_Angeles';
        user.LocaleSidKey= 'en_US';
        user.LanguageLocaleKey ='en_US';
		user.EmailEncodingKey = 'ISO-8859-1';
        user.IsActive = true;
        user.FirstName= 'test1';
        user.LastName= 'test1';
        insert user;
        
        ContentVersion contentVersion = new ContentVersion(
        Title          = 'a picture',
        PathOnClient   = 'Pic.jpg',
        VersionData    = Blob.valueOf('Test Content'),
        IsMajorVersion = true);
        insert contentVersion;

        ContentVersion contentVersion_2 = [SELECT Id, Title, ContentDocumentId 
                            FROM ContentVersion WHERE Id = :contentVersion.Id LIMIT 1];
        
        
        Co_Agent__c ca = new Co_Agent__c();
        ca.Name = 'test';
        insert ca;
        
        Pipeline_Property__c pp = new Pipeline_Property__c();
        pp.Name  = 'test';
        pp.Meeting_Event__c = me.Id;
        insert pp;
        pp.Name  = 'test1';
        update pp;
        
        Property_Income_Expenses__c pie = new Property_Income_Expenses__c();
        pie.Name = 'test';
        insert pie;
        
        Propety_Units__c pu = new Propety_Units__c();
        pu.Name = 'test';
        insert pu;
        
        Property_Other_Income__c poi = new Property_Other_Income__c();
        poi.Name = 'test';
        insert poi;
        
        Property_Expense__c pe = new Property_Expense__c();
        pe.Name = 'test';
        insert pe;
        
        Meeting_Rent_Comparable__c mrc = new Meeting_Rent_Comparable__c();
        mrc.Name = 'test';
        insert mrc;
        
        Monday_Items_Id__c mii = new Monday_Items_Id__c();
        mii.name = 'test';
        mii.Meeting_Event__c = me.Id;
        mii.StageName__c = 'First Meeting';
        mii.Pipeline_Property__c = pp.Id;
        mii.Monday_Id__c = '';
        insert mii;
        
        mii.Monday_Id__c = mii.Id;
        update mii;
        
        
        
        Task t =  new Task();
        t.subject = 'Meaningful Discussion';
        insert t;
        
        String cdID = contentVersion_2.ContentDocumentId; 
        String a1 = String.valueOf(opp.Id);
        String aa = String.valueOf(Acc.Id);
        system.runAs(user){
            
            String userId = user.Id;
            PipelinePropertyController.rescheduleMeeting(userId,'10-30-2016T03:27:00','30',a1,'10-30-2016T03:27:00');
        	PipelinePropertyController.getUserID('Mike Kenworthy');
            PipelinePropertyController.GetUser('Mike Kenworthy');
            PipelinePropertyController.insertMeeting(
            						 '',
        							 'Proposal',
                                     '',
                                     'propertyId',
                                     aa,
                                     'oownerAddress',
                                     'oownerFirstName',
                                     'oownerLastName',
                                      userId,
                                     'meetingNotes',
                                     '2020-11-17T07:30',
        							 '30',
                                     '2020-11-17T07:30',
                                     'Web Conference',
                                     '10%',     
                                     'Tentative',
                                     '',
        							 'Google Meeting',
            						 'meetingAddress',
                                     'meetingStreet',
                                     'meetingCity',     
                                     'meetingCountry',
                                     'meetingProvince',
        							 'meetingZip',
            						 'phone',
                                     '[{"property":"","estimatedValue":"123","feeValue":"123","id":"a021k00000D8qHAAAZ","pid":"'+P.Id+'","uniqueId":"a021k00000D8qHAAAZ","unitList":[]}]',
                                     '[{"Id":"'+P.Id+'","Name":"13418 Osborne St - Arleta (2 Unit, 2864 SF, 1950)","Title_Number_of_Units__c":2,"unitList":[{"numberUnity":1,"type_U":"2BR / 2BA","othertype":"t","currentRent":"800","squareFootage":"123","status":"Occupied","condition":"Standard","moveInDate":"","marketRent":"789","isShowFields":false}],"rentList":[{"numberRent":1,"type":"2BR / 2BA","othertype":"","Rent":"23.00","source":"Other","othersource":"test","address":"7911 Warner Ave Huntington Beach United States CA 92647","street":"7911 Warner Ave","city":"Huntington Beach","state":"CA","country":"United States","zip":"92647","documentId":"'+cdID+'"}],"OtherIncome":[{"amount":"12","category":"Garage Income"}],"TimePeriodforAll":"Per Month","IncomeExpensesNotes":"<p>test</p>","Utilities":"tesr","Insurance":"test","Landscaping":"test","PestControl":"test","RM":"test","OnSiteMgmt":"test","OffSiteMgmt":"test","OtherExpense":[{"amount":"12","category":"General & Admin"}],"LoanBalance":"1","Yearlypayment":"1","CurrentTaxes":"1"}]',
        							 '[{"meetingEventId":"'+me.Id+'","coAgent":"'+ca.Id+'","cancel":false}]'
        							  );
            //PipelinePropertyController.getUserID('Steve Bogoyevac');
            //PipelinePropertyController.GetUser('Steve Bogoyevac');
            
        }
        String  json = '[{"Id":"'+P.Id+'","Name":"13418 Osborne St - Arleta (2 Unit, 2864 SF, 1950)","Title_Number_of_Units__c":2,"unitList":[{"numberUnity":1,"type_U":"2BR / 2BA","othertype":"t","currentRent":"800","squareFootage":"123","status":"Occupied","condition":"Standard","moveInDate":"","marketRent":"789","isShowFields":false}],"rentList":[{"numberRent":1,"type":"2BR / 2BA","othertype":"","Rent":"23.00","source":"Other","othersource":"test","address":"7911 Warner Ave Huntington Beach United States CA 92647","street":"7911 Warner Ave","city":"Huntington Beach","state":"CA","country":"United States","zip":"92647","documentId":"'+cdID+'"}],"OtherIncome":[{"amount":"12","category":"Garage Income"}],"TimePeriodforAll":"Per Month","IncomeExpensesNotes":"<p>test</p>","Utilities":"tesr","Insurance":"test","Landscaping":"test","PestControl":"test","RM":"test","OnSiteMgmt":"test","OffSiteMgmt":"test","OtherExpense":[{"amount":"12","category":"General & Admin"}],"LoanBalance":"1","Yearlypayment":"1","CurrentTaxes":"1"}]';
        propertyMeetingJson r = propertyMeetingJson.parse(json);
        date d;
          Set<String> ownersId = new Set<String>();
          ownersId.add(Acc.id);
        PipelinePropertyController cont = new PipelinePropertyController();
		
        Set<ID> pids = new Set<ID>();
        pids.add(P.ID);
        Date myDateTime = Date.newInstance(1960, 2, 17);
        String dat = String.valueOf(myDateTime);
        PipelinePropertyController.getTypeFromOpp(opp.Id);
        PipelinePropertyController.getPipelineProperties(opp.Id);
        PipelinePropertyController.getName(opp.Id);
        PipelinePropertyController.GetCurrentUser();
        PipelinePropertyController.GetPropertyName(P.ID);
        PipelinePropertyController.GetEmailTemplates();
        PipelinePropertyController.GetOwnerDetail(Acc.Id);
        PipelinePropertyController.getStage(opp.Id);
        PipelinePropertyController.getEvent(opp.Id);
        
        sObject a = new Opportunity();
        PipelinePropertyController.getPipleline_Prop_Owner(opp.Id);
        PipelinePropertyController.getRecords('West','Account');
        PipelinePropertyController.getPicklistValues(a,'StageName');
        PipelinePropertyController.idsWrapper iw = new PipelinePropertyController.idsWrapper();
        
        
        PipelinePropertyController.getID(opp.Id,'');
        String coAgentId = ca.Id; 
        String meetingEventId = me.Id;  
        String pipelinePropertyId = pp.Id;
        String RentId = mrc.Id;
        String UnitPropertyId = pu.Id;
        String OtherIncomeid = poi.Id;
        String OtherExpenseid = pie.Id;
        PipelinePropertyController.deleteCoAgent('[{"id":"'+coAgentId+'"}]');
        PipelinePropertyController.deleteproperties('[{"id":"'+pipelinePropertyId+'"}]');
        PipelinePropertyController.deleteRent('[{"id":"'+RentId+'"}]');
        PipelinePropertyController.deleteUnit('[{"id":"'+UnitPropertyId+'"}]');
        PipelinePropertyController.deleteOtherIncome('[{"id":"'+OtherIncomeid+'"}]');
        PipelinePropertyController.deleteOtherExpense('[{"id":"'+OtherExpenseid+'"}]');
        PipelinePropertyController.insertFile(aa,cdID);
        PipelinePropertyController.deleteDocument(cdID);
          Test.stopTest(); 
   }
    public static testMethod void testschedule1() {
        Meeting_Event__c me = new Meeting_Event__c();
        me = [Select Id from Meeting_Event__c Limit 1];
        Test.StartTest();
        	delete me;
        Test.stopTest(); 
   }
}