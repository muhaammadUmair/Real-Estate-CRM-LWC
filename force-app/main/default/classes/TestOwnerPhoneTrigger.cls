@isTest
public class TestOwnerPhoneTrigger {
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
        
        Property_Owner__c PO = new Property_Owner__c();
        PO.Owners__c = Acc.id;        
        PO.Property__c = P.Id;
        insert PO;
        
        Owner_Phone__c op = new Owner_Phone__c();
        op.Owner__c = Acc.id;
        op.Phone__c = '456896023';
        op.Phone_Status__c = 'New';
        op.External_ID__c = '7ight452y';
        op.IsPrimary__c = true;
        insert op;
        
         Owner_Phone__c op1 = new Owner_Phone__c();
        op1.Owner__c = Acc.id;
        op1.Phone__c = '456896023';
        op1.Phone_Status__c = 'New';
        op1.External_ID__c = '7ighty';
        op1.currentUpdatedProperty__c = P.id;
        
        op.IsPrimary__c = true;
        insert op1;
        
        op1.Phone_Status__c = 'Good';
        op1.Notes__c = 'test';
        op1.currentUpdatedProperty__c = P.id;
        update op1;
        op.Phone_Status__c = 'Bad';
        update op;
        op.Phone_Status__c = 'New';
        update op;
    	Test.stopTest();
    }  
    public static testMethod void testschedule1() {
     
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
        
        Property_Owner__c PO = new Property_Owner__c();
        PO.Owners__c = Acc.id;        
        PO.Property__c = P.Id;
        insert PO;
        
        Owner_Phone__c op = new Owner_Phone__c();
        op.Owner__c = Acc.id;
        op.Phone__c = '456896023';
        op.Phone_Status__c = 'Good';
        op.currentUpdatedProperty__c = p.id;
        op.External_ID__c = '7ight452y';
        op.IsPrimary__c = true;
        insert op;
        
         Owner_Phone__c op1 = new Owner_Phone__c();
        op1.Owner__c = Acc.id;
        op1.Phone__c = '456896023';
        op1.Phone_Status__c = 'New';
        op1.currentUpdatedProperty__c = P.id;
        op1.External_ID__c = '7ighty';
        
        op.IsPrimary__c = true;
        insert op1;
        
        op1.Phone_Status__c = 'Good';
        update op1;
        op.Phone_Status__c = 'Bad';
        update op;
        op.Phone_Status__c = 'New';
        update op;
    	Test.stopTest();
    }  
    public static testMethod void testschedule2() {
     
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
        
        Property_Owner__c PO = new Property_Owner__c();
        PO.Owners__c = Acc.id;        
        PO.Property__c = P.Id;
        insert PO;
        
        Owner_Phone__c op = new Owner_Phone__c();
        op.Owner__c = Acc.id;
        op.Phone__c = '456896023';
        op.Phone_Status__c = null;
        op.External_ID__c = '7ight452y';
        op.IsPrimary__c = true;
        op.currentUpdatedProperty__c = p.id;
        insert op;
        
         Owner_Phone__c op1 = new Owner_Phone__c();
        op1.Owner__c = Acc.id;
        op1.Phone__c = '456896023';
        op1.Phone_Status__c = null;
        op.currentUpdatedProperty__c = p.id;
        op1.External_ID__c = '7ighty';
        
        op.IsPrimary__c = true;
        insert op1;
        
        op1.Phone_Status__c = 'Good';
        update op1;
        op.Phone_Status__c = 'Bad';
        update op;
        op.Phone_Status__c = 'New';
        update op;
    	Test.stopTest();
    }  
}