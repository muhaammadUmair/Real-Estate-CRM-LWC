@isTest
private class TestAccountTrigger {
    
 public static testMethod void TestAcc() {
        
		 Boolean IsUnreachable = true;
    	
        
        Test.startTest();
    	
    	
    	
    	Property__c prop = new Property__c();
    	prop.Name = 'test property';
    	prop.Title_Number_of_Units__c = 35;
    	//prop.Title_Owner__c = acc.Id;
    	prop.Is_All_Owner_Bad__c = true;
    	
    	insert prop;
        
		Account acc = new Account();
        acc.Name = 'test';
        acc.Phone = '1234567891';
    	acc.Status__c = 'Unreachable w/ Provided Info';
    	acc.Current_Updating_Property__c = prop.Id;
                
        insert acc;
    
    	if(!isUnreachAble && acc.Status__c == 'Unreachable w/ Provided Info'){
                    acc.Status__c = 'Open';
                }
        
    	update acc;
    
    	Property__c pro = new Property__c();
    	pro.Name = 'test property';
    	pro.Title_Number_of_Units__c = 35;
    	pro.Title_Owner__c = acc.Id;
    	pro.Is_All_Owner_Bad__c = true;
    	
    	insert pro;
    	
        acc.Status__c = 'Open';
        update acc;
        Test.stopTest();
    }
 
 public static testMethod void TestAcc1() {
    	
        
        Test.startTest();
        
		Account acc = new Account();
        acc.Name = 'test';
        acc.Phone = '1234567891';
    	acc.Status__c = 'Unreachable w/ Provided Info';
                
        insert acc;
        Owner_Phone__c op = new Owner_Phone__c();
        op.Owner__c = Acc.id;
        op.Phone__c = '456896023';
        op.Phone_Status__c = 'New';
        op.External_ID__c = '7ight452y';
        op.IsPrimary__c = true;
        insert op;
        Owner_Phone__c opp = new Owner_Phone__c();
        opp.Owner__c = Acc.id;
        opp.Phone__c = '456896023';
        opp.Phone_Status__c = 'Bad';
        opp.External_ID__c = '7ight452';
        opp.IsPrimary__c = true;
        insert opp;
        System.debug('acc'+acc.Status__c);
        acc.Status__c = 'Open';
        acc.Researched__c = True;
        System.debug('acc'+acc.Status__c);
    	update acc;
        System.debug('acc'+acc.Status__c);
    
        Test.stopTest();
    }   
}