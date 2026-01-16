@isTest(SeeAllData=true)
public class ProposalClassTest {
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
        
        Opportunity opp1 = new Opportunity();
        opp1.Name = 'test';
        opp1.AccountId = Acc.Id;
        opp1.CloseDate = System.today();
        opp1.StageName = 'First Meeting';
        insert opp1;
        
        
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
        
        List<Property__c> proList = new List<Property__c>();
        proList.add(P);
        Id meetingRecord = Schema.SObjectType.Meeting_Event__c.getRecordTypeInfosByName().get('Proposal').getRecordTypeId();
        Meeting_Event__c me = new Meeting_Event__c();
        me.Name = 'test';
        me.Opportunity__c  = opp.ID;
        me.RecordTypeId = meetingRecord;
        me.Start_Date__c = datetime.newInstance(2014, 9, 15, 12, 30, 0);
        me.End_Date__c =  datetime.newInstance(2014, 9, 15, 12, 30, 0);
        insert me;
        
        me.Start_Date__c = Date.newInstance(1960, 2, 17); 
        me.End_Date__c = Date.newInstance(1960, 2, 17); 
        me.Name = 'testing';
        update me;
        
        Meeting_Event__c me1 = new Meeting_Event__c();
        me1.Name = 'test';
        me1.Opportunity__c  = opp1.ID;
        me1.RecordTypeId = meetingRecord;
        me1.Start_Date__c = datetime.newInstance(2014, 9, 15, 12, 00, 0);
        me1.End_Date__c =  datetime.newInstance(2014, 9, 15, 12, 00, 0);
        insert me1;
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
        
        ContentDocument documents = [SELECT Id, Title, LatestPublishedVersionId FROM ContentDocument Limit 1];
        
        
        Co_Agent__c ca = new Co_Agent__c();
        ca.Name = 'test';
        ca.Pipeline__c = opp.Id;
        insert ca;
        
        Pipeline_Property__c pp = new Pipeline_Property__c();
        pp.Name  = 'test';
        pp.Pipeline__c = opp.Id;
        insert pp;
        
        Property_Income_Expenses__c pie = new Property_Income_Expenses__c();
        pie.Name = 'test';
        pie.Opportunity__c = opp.Id;
        insert pie;
        
        Propety_Units__c pu = new Propety_Units__c();
        pu.Name = 'test';
        pu.Opportunity__c = opp.Id;
        insert pu;
        
        Property_Other_Income__c poi = new Property_Other_Income__c();
        poi.Name = 'test';
        poi.Opportunity__c = opp.Id;
        insert poi;
        
        Property_Expense__c pe = new Property_Expense__c();
        pe.Name = 'test';
        pe.Opportunity__c = opp.Id;
        insert pe;
        
        Meeting_Rent_Comparable__c mrc = new Meeting_Rent_Comparable__c();
        mrc.Name = 'test';
        mrc.Opportunity__c = opp.Id;
        insert mrc;
        
        Monday_Items_Id__c mii = new Monday_Items_Id__c();
        mii.name = 'test';
        mii.Meeting_Event__c = me.Id;
        mii.StageName__c = 'First Meeting';
        insert mii;
        
            
        ContentDocumentLink cdl = new ContentDocumentLink();
        cdl.LinkedEntityId = opp.Id;
        cdl.ContentDocumentId =  documents.Id;
        cdl.ShareType = 'V';
		insert cdl;
        
        
        String cdID = documents.Id; 
        String a1 = String.valueOf(opp.Id);
        String a11 = String.valueOf(opp1.Id);
        
        String aa = String.valueOf(Acc.Id);
        system.runAs(user){
        }
        date d;
        Set<String> ownersId = new Set<String>();
        ownersId.add(Acc.id);
        ProposalClass pc = new ProposalClass();
        Date myDateTime = Date.newInstance(1960, 2, 17);
        ProposalClass.getProposalStatus(a1);
        ProposalClass.getMeetingEventId(a1);
        ProposalClass.getPriceAndFee(pp.Id);
        ProposalClass.getMeetingTypeAndProbability(a1);
        ProposalClass.getMeetingTypeAndProbability(a11);
        ProposalClass.getCoAgenets(a1);
        ProposalClass.insertFile(cdID,a1);
        ProposalClass.fileUploadWrapper fuw = new ProposalClass.fileUploadWrapper();
        List<ProposalClass.fileUploadWrapper> fuwList = new List<ProposalClass.fileUploadWrapper>();
        fuw.documentId = cdID;
        fuw.category = 'Leases';
        fuwList.add(fuw);
        ProposalClass.updateFile(fuwList);
        ProposalClass.getDueDiligenceFiles(a1);
        ProposalClass.getDueDiligenceFiles(aa);
        Test.stopTest(); 	
        
    }
}