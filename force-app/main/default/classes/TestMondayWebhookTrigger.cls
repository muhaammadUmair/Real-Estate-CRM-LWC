@isTest
public class TestMondayWebhookTrigger {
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


        Opportunity opp = new Opportunity();
        opp.Name = 'test';
        opp.AccountId = Acc.Id;
        opp.CloseDate = System.today();
        opp.StageName = 'First Meeting';
        insert opp;
       
        Id meetingRecord = Schema.SObjectType.Meeting_Event__c.getRecordTypeInfosByName().get('First Meeting').getRecordTypeId();
        Meeting_Event__c me = new Meeting_Event__c();
        me.Name = 'test';
        me.Opportunity__c  = opp.ID;
        me.RecordTypeId = meetingRecord;//0124v000001Nft6AAC
        me.Start_Date__c = datetime.newInstance(2014, 9, 15, 12, 30, 0);
        me.End_Date__c =  datetime.newInstance(2014, 9, 15, 12, 30, 0);
        insert me;
        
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
        
        Pipeline_Property__c pp = new Pipeline_Property__c();
        pp.Name  = 'test';
        pp.Meeting_Event__c = me.Id;
        insert pp;
        pp.Name  = 'test1';
        update pp;
        
        Monday_Items_Id__c mii = new Monday_Items_Id__c();
        mii.name = 'test';
        mii.Meeting_Event__c = me.Id;
        mii.StageName__c = 'First Meeting';
        mii.Pipeline_Property__c = pp.Id;
        mii.Monday_Id__c = '';
        insert mii;
        
        mii.Monday_Id__c = mii.Id;
        update mii;
        
        Monday_Webhook__c mw = new Monday_Webhook__c();
        mw.Name = 'test';
        mw.ColumnId__c = 'status_15';
        mw.BoardId__c ='963224402';
        mw.Value__c = 'test1 test1';
        mw.MondayId__c = String.valueOf(mii.Id);
        insert mw;
        
        Monday_Webhook__c mw1 = new Monday_Webhook__c();
        mw1.Name = 'test';
        mw1.ColumnId__c = 'status_1';
        mw1.Value__c = 'Phone';
        mw1.BoardId__c ='963224402';
        mw1.MondayId__c = String.valueOf(mii.Id);
        insert mw1;
        
        Monday_Webhook__c mw2 = new Monday_Webhook__c();
        mw2.Name = 'test';
        mw2.ColumnId__c = 'testing';
        mw2.Value__c = '2';
        mw2.BoardId__c ='963224402';
        mw2.MondayId__c = String.valueOf(mii.Id);
        insert mw2;
        
        Monday_Webhook__c mw3 = new Monday_Webhook__c();
        mw3.Name = 'test';
        mw3.ColumnId__c = 'text';
        mw3.Value__c = 'test1 test1';
        mw3.BoardId__c ='963224402';
        mw3.MondayId__c = String.valueOf(mii.Id);
        insert mw3;
        
        Monday_Webhook__c mw4 = new Monday_Webhook__c();
        mw4.Name = 'test';
        mw4.ColumnId__c = 'numbers';
        mw4.Value__c = '10%';
        mw4.BoardId__c ='963224402';
        mw4.MondayId__c = String.valueOf(mii.Id);
        insert mw4;
        
        Monday_Webhook__c mw5 = new Monday_Webhook__c();
        mw5.Name = 'test';
        mw5.ColumnId__c = 'status70';
        mw5.Value__c = 'test1 test1';
        mw5.BoardId__c ='1947956543';
        mw5.MondayId__c = String.valueOf(mii.Id);
        insert mw5;
        
        Monday_Webhook__c mw6 = new Monday_Webhook__c();
        mw6.Name = 'test';
        mw6.ColumnId__c = 'text7';
        mw6.Value__c = 'test1 test1';
        mw6.BoardId__c ='1947956543';
        mw6.MondayId__c = String.valueOf(mii.Id);
        insert mw6;
        
        Monday_Webhook__c mw7 = new Monday_Webhook__c();
        mw7.Name = 'test';
        mw7.ColumnId__c = 'file9';
        mw7.Value__c = 'test1,test1';
        mw7.BoardId__c ='1947956543';
        mw7.MondayId__c = String.valueOf(mii.Id);
        insert mw7;
        
          Test.stopTest(); 
   }
     
}