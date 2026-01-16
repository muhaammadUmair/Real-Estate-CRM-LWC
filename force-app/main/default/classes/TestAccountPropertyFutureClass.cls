@isTest(SeeAllData=true)
public class TestAccountPropertyFutureClass {
	public static testMethod void testschedule() {
        Test.StartTest();
        Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        insert Acc;
        
        Property__c P = new Property__c();
        P.Title_Owner__c = Acc.Id;
        P.Name = 'Test Name';
        Insert P;
        list<Id> prolist = new list<Id>();
        prolist.add(P.id);
           
        list<Id> acclist = new list<Id>();
        acclist.add(Acc.id);
        Property_Owner__c PO = new Property_Owner__c();
        PO.Owners__c = Acc.id;
        PO.Property__c = p.Id;
        insert PO;
        
        List<Property_Owner__c> PropertyOwners = [Select Id, Owners__c, Property__c, Property__r.Is_All_Owner_Bad__c From Property_Owner__c 
                                                  Where Owners__c IN : acclist ];
        
        AccountPropertyFutureClass.UpdateOwners(prolist);
        Test.stopTest(); 
    }
    public static testMethod void testschedule1() {
        Test.StartTest();
        Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        Acc.Status__c = 'Open';
        insert Acc;
        
        Property__c P = new Property__c();
        P.Title_Owner__c = Acc.Id;
        P.Name = 'Test Name';
        P.Is_All_Owner_Bad__c = true;
        Insert P;
        list<Id> prolist = new list<Id>();
        prolist.add(P.id);
            
        Property_Owner__c PO = new Property_Owner__c();
        PO.Owners__c = Acc.id;
        PO.Property__c = p.Id;
        
        AccountPropertyFutureClass.UpdateOwners(prolist);
        Test.stopTest(); 
    }
    
    public static testMethod void testschedule2() {
        Test.StartTest();
        Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        Acc.Status__c = 'Unreachable w/ Provided Info';
        insert Acc;
        
        Property__c P = new Property__c();
        P.Title_Owner__c = Acc.Id;
        P.Name = 'Test Name';
        P.Is_All_Owner_Bad__c = false;
        Insert P;
        list<Id> prolist = new list<Id>();
        prolist.add(P.id);
            
        
        AccountPropertyFutureClass.UpdateOwners(prolist);
        Test.stopTest(); 
    }
}