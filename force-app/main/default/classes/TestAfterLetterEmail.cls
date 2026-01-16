@isTest(SeeAllData=true)
public class TestAfterLetterEmail {
    public static testMethod void testschedule() {
        Test.StartTest();
        Pipeline_Report__c pr= new Pipeline_Report__c();
        pr.Name = 'test';
        pr.Attempted_Calls__c = 1;
        pr.Logged_Calls__c = 1;
        pr.Letters_Sent__c = 1;
        pr.Expected_Income__c = 1;
        insert pr;
        
        Letter_Email__c le = new Letter_Email__c();
        le.Name = 'TEST';
        Test.stopTest();
    }
}