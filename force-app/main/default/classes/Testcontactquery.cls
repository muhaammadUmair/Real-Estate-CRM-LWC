@isTest
public class Testcontactquery {
	/*public static testMethod void testschedule() {
     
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
         
        PageReference pageRef = Page.GBD_Export;
        test.setCurrentPageReference(pageRef);
        pageRef.getParameters().put('Keyword',le.id);
        pageRef.getParameters().put('City',le.id);
        pageRef.getParameters().put('Lookingfor',le.id);
        pageRef.getParameters().put('PotentialMotivation',le.id);
        pageRef.getParameters().put('BuyerLocation',le.id);
        pageRef.getParameters().put('sortType',le.id);
        pageRef.getParameters().put('sorfFieldName',le.id);
        pageRef.getParameters().put('pageNo',le.id);
        pageRef.getParameters().put('Neighborhood',le.id);
        pageRef.getParameters().put('Market',le.id);
        pageRef.getParameters().put('NoOfMonthsOwned',le.id);
        pageRef.getParameters().put('DateAcquiredTo',le.id);
        pageRef.getParameters().put('DateAcquired',le.id);
        pageRef.getParameters().put('NoOfPropertyOwnedTo',le.id);
        pageRef.getParameters().put('NoOfPropertyOwned',le.id);
        pageRef.getParameters().put('LastContactDateTo',le.id);
        pageRef.getParameters().put('LastContactDate',le.id);
        pageRef.getParameters().put('AttemptedDateTo',le.id);
        pageRef.getParameters().put('AttemptedDate',le.id);
        pageRef.getParameters().put('Status',le.id);
        pageRef.getParameters().put('BuildingRSFTo',le.id);
        pageRef.getParameters().put('BuildingRSF',le.id);
        pageRef.getParameters().put('Zoning',le.id);
        pageRef.getParameters().put('YearBuiltTo',le.id);
        pageRef.getParameters().put('YearBuilt',le.id);
        pageRef.getParameters().put('NoOfUnitsTo',le.id);
        pageRef.getParameters().put('NoOfUnits',le.id);
        pageRef.getParameters().put('ZipCode',le.id);
         contactquery cont = new contactquery();
        
          Test.stopTest(); 
   }*/
    public static testMethod void testschedule1() {
     
        Test.StartTest();
         contactquery cont = new contactquery();
        Test.stopTest(); 
   }
}