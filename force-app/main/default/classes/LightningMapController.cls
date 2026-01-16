public with sharing class LightningMapController {
     @AuraEnabled(cacheable=true)
       public static List<Property__c> getAddressByPropertyID(ID pid){
            Property__c rec = new Property__c();
            List<Property__c> rec1 = new List<Property__c>();
            {
                rec1 = [Select Id,Title_Address_Number__c,Title_Street_Prefix__c,
                        Title_Street__c,Title_State__c,
                        Title_City__c,Title_Use_Code_Description__c,
                        Title_Zip_Code__c
                        from Property__c where Id =: pid ];
            }	  
            
            return rec1;        
        } 
}