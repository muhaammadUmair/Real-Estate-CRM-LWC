@isTest(SeeAllData=true)
public class TestResearchPage {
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
            
            ResearchPage.getResearchedAcc();
            ResearchPage.changeOwnerStatus(Acc.id);
            ResearchPage.getPhone(Acc.id);
            ResearchPage.GetFilteredPhones(TRUE,'0');
        	ResearchPage.GetFilteredPhones(FALSE,'1');
        	ResearchPage.ChangeSent(Acc.id);
            ResearchPage.getEmails(Acc.id);
            ResearchPage.getNotes(Acc.id,Acc.id);
              Test.stopTest(); 
       }
}