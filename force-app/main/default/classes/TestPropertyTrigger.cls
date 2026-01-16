@isTest(SeeAllData=true)
public class TestPropertyTrigger{
     public static testMethod void testschedule() {
         Test.StartTest();
         Property__c P = new Property__c();
         P.Name = 'Test  Name';
         p.new_property__c='yes';
         p.Reonomy_GeoLocation__Longitude__s=-118.307964862551;
         p.Reonomy_GeoLocation__Latitude__s=33.434;
         P.Is_All_Owner_Bad__c= True;
         p.Title_Address_Number__c='21';
         p.Title_Street_Prefix__c='N';
         p.Title_Street__c='street 36';
         p.Title_City__c='Lahore';
         p.Title_Building_Area__c=27.564;
         p.Title_Number_of_Units__c=4;
         p.Title_Year_built__c='1947';
         
         Insert P;
         p.Name = 'test update';
         p.Title_Address_Number__c='20';
         update p;
         Test.stopTest();  
     }
}