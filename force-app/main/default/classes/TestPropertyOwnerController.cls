@isTest
public class TestPropertyOwnerController{
    public static testMethod void testschedule() {

        Test.StartTest();
        Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        insert Acc;
        
        Property__c P = new Property__c();
        //P.Current_Owner__c = Acc.Id;
        P.Name = 'Test Name';
        Insert P; 
        
        PropertyId_Schedular sh1 = new PropertyId_Schedular();
        String sch = '0 0 23 * * ?'; system.schedule('Test Territory Check', sch, sh1);
        
        sh1.start( (Database.BatchableContext) null );
        sh1.finish( (Database.BatchableContext) null );
         
        Test.stopTest(); 
        PropertyOwnerController.getAccountsByPropertyID(P.Id);
        PropertyOwnerController.getAccountsByID(Acc.Id);
    }
}