@isTest(SeeAllData=true)
public class TestKanbanController {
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

		Opportunity opp = new Opportunity();
    	opp.Name = 'test';
    	opp.AccountId = Acc.Id;
        opp.StageName = 'Meaningful Discussion';
    	opp.CloseDate = System.today();
    	insert opp;
    	
        Meeting_Event__c me =  new Meeting_Event__c();
        me.Name = 'test';
        me.Opportunity__c = opp.Id;
        me.Start_Date__c = datetime.newInstance(2014, 9, 15, 12, 30, 0);
        me.End_Date__c =  datetime.newInstance(2014, 9, 15, 12, 30, 0);
        insert me;
        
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
        
        List<String> a = new List<String>();
        a.add('Name');
        a.add('AccountId');
        a.add('Account.Name');
        a.add('CloseDate');
        a.add('StageName');
        a.add('Amount');

        String coAgent = '[{"meetingEventId":"'+me.Id+'","coAgent":"'+user.Id+'","cancel":false}]';
 		kanbanController.getKanbanWrap('Opportunity', a,'StageName');
    	kanbanController.getUpdateStage(opp.Id,'StageName','StageName');
    	kanbanController.getDataforCalendar(opp.Id);
    	kanbanController.firstMeetingCreated(opp.Id);
		kanbanController.checkDatePassed(opp.Id);   
    	kanbanController.cancelMeeting(opp.Id); 
    	kanbanController.revertMeeting(opp.Id);
    	kanbanController.getOppPipelineProperty(opp.Id);
    	kanbanController.saveCoAgent(coAgent,me.Id);
        Owner ow = new Owner();
        List<Owner> ownerList= new List<Owner>();
        
        ow.status = 'Follow up';
        ownerList.add(ow);
        RecentContactsMapAuraService.getPropertiesLocation(ownerList);
        
        ow.status = 'Meaningful Discussion';
        ownerList.add(ow);
        RecentContactsMapAuraService.getPropertiesLocation(ownerList);
        
        ow.status = 'Left Message';
        ownerList.add(ow);
        RecentContactsMapAuraService.getPropertiesLocation(ownerList);
        
        ow.status = 'Unreachable w/ Provided Info';
        ownerList.add(ow);
        RecentContactsMapAuraService.getPropertiesLocation(ownerList);

        GetDeletedRecords.getDeletedRecords();
        GetDeletedRecords.getDeletedRecordsByOwnerID(acc.Id);
          Test.stopTest(); 
   }
}