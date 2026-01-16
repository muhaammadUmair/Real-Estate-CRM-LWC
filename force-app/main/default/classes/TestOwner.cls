@isTest
public class TestOwner {
	
     public static testMethod void testschedule() {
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
        Owner o = new Owner();
        o.ID = acc.id;
        o.index = 1;
        o.PrimaryOwnerURL = 'test';  
        o.PrimaryOwnerNameCommunity = 'test';
        o.PrimaryOwnerURLCommunity = 'test';
        o.OwnerId = acc.id; 
        o.PropertyId = acc.id; 
        o.PropertyName = 'test';
        o.PropertyNameURL = 'test';
        o.PropertyNameURLCommunity = 'test';    
        string id;
        string oname = Acc.Name; 
        Id oid  =Acc.Id;
        string pid = P.id;
        string pname = Acc.Name;
            string sts = '';
            string gbdsts = '';
            string isPr = '';
            string Cdate = ''; 
            String nts = ''; 
            string units = '10'; 
            string Nprop = '50';
            string phone = '';
            string nopropinowned = '';
            string addressno  = '';
            string streetpre = '';
            string street = '';
            string city = '';
            string state = '';
            string zip  = '';
           Test.StartTest();
           Owner Ocontroller = new Owner();
           Owner ocw = new  Owner( 1,id, oname,  oid,  pid, pname,  sts, gbdsts, isPr,  Cdate,  nts,  units,  Nprop,  phone,  nopropinowned, addressno ,  streetpre, street, city, state, zip);
         
         ocw.sortFieldNumer = 'LastContacted';
         ocw.sortType = 'desc';
         ocw.compareTo(ocw);
         
         Test.StopTest();
     }
      
    public static testMethod void testschedule1() {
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
         
        string id;
        string oname = Acc.Name; 
        Id oid  =Acc.Id;
        string pid = P.id;
        string pname = Acc.Name;
            string sts = '';
            string gbdsts = '';
            string isPr = '';
            string Cdate = ''; 
            String nts = ''; 
            string units = '10'; 
            string Nprop = '15';
            string phone = '';
            string nopropinowned = '';
            string addressno  = '';
            string streetpre = '';
            string street = '';
            string city = '';
            string state = '';
            string zip  = '';
           Test.StartTest();
           Owner Ocontroller = new Owner();
           Owner ocw = new  Owner( 1,id,  oname,  oid,  pid, pname,  sts, gbdsts, isPr,  Cdate,  nts,  units,  Nprop,  phone,  nopropinowned, addressno ,  streetpre, street, city, state, zip);
         ocw.NoOfUnits = '5';
        ocw.NoPropinOwned = '15';
          ocw.sortType = 'desc';
         ocw.sortFieldNumer = 'NoOfUnits';
         ocw.compareTo(ocw);
        
         Test.StopTest();
     }
    
    public static testMethod void testschedule2() {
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
         
        string id;
        string oname = Acc.Name; 
        Id oid  =Acc.Id;
        string pid = P.id;
        string pname = Acc.Name;
            string sts = '';
            string gbdsts = '';
            string isPr = '';
            string Cdate = ''; 
            String nts = ''; 
            string units = '90'; 
            string Nprop = '10';
            string phone = '';
            string nopropinowned = '10';
            string addressno  = '';
            string streetpre = '';
            string street = '';
            string city = '';
            string state = '';
            string zip  = '';
           Test.StartTest();
           Owner Ocontroller = new Owner();
           Owner ocw = new  Owner( 1,id,  oname,  oid,  pid, pname,  sts, gbdsts, isPr,  Cdate,  nts,  units,  Nprop,  phone,  nopropinowned, addressno ,  streetpre, street, city, state, zip);
         ocw.NoOfUnits = '5';
        ocw.NoPropinOwned = '15';
        ocw.RLongitude = '1520.00';
        ocw.street = '';
            ocw.city = '';
            ocw.state = '';
            ocw.zip  = '';
        ocw.RLatitude     = '';
    	 ocw.TLongitude   = '';	
    	ocw.TLatitude     = '';
    	ocw.LikelyToSell  = '';
    	ocw.AttemptDate = System.today();
          ocw.sortType = 'desc';
         ocw.sortFieldNumer = 'NoPropinOwned';
         ocw.compareTo(ocw);
         Test.StopTest();
     }
}