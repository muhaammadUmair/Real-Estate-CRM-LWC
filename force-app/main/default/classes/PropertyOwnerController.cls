public with sharing class PropertyOwnerController {
    @AuraEnabled(cacheable=true)
        public static List<Account> getAccountsByPropertyID(ID pid){
        //List<String> ownername;
        //Property__c rec = [Select Id from Property__c where Id =: pid ];
        //Property_Owner__c proOwner = new Property_Owner__c();
        //Account acc = new Account();
        List<Property_Owner__c> rec1 = [Select Owners__c from Property_Owner__c where Property__c =: pid ];
        List<ID> oIDS = new List<ID>();
        for(Property_Owner__c oid: rec1){
            oIDS.add(oid.Owners__c);
        }
        List<Account> oAcc = [Select ID, Name from Account where Id IN : oIDS ];
            
        return oAcc;        
        } 
   @AuraEnabled(cacheable=true)
   public static Account getAccountsByID(ID aid){
       Account Acc = [Select id, phone,Title_Phone2__c,Title_Phone3__c,Title_Phone4__c,Phone5__c,Phone6__c
                      ,Phone7__c,Phone8__c,Phone9__c,Phone10__c,Primary_Phone__c,
                      Phone_1_Status__c,Phone_2_Status__c,Phone_3_Status__c,Phone_4_Status__c,
                      Phone_5_Status__c,Phone_6_Status__c,Phone_7_Status__c,Phone_8_Status__c,
                      Phone_9_Status__c,Phone_10_Status__c from Account where id=:aid];
       return Acc;
   }         
   @AuraEnabled(continuation=true)
   public static void getMarkStatusResearched(ID ownerID){
       Account acc = new Account();
       acc = [Select Id, Name, Status__c From Account Where Id =: ownerID limit 1];
       if(acc != null){
           
          acc.status__c = 'RESEARCHED'; 
          update acc;
          
       }
       
       List<Property__c> listProperties = new List<Property__c>();
       listProperties = [Select ID, Name, Status__c From Property__c Where Title_Owner__c =: ownerID];
       if(listProperties.size() > 0 ){
           for(Property__c pro: listProperties){
               pro.status__c = 'RESEARCHED';
           }
           update listProperties ;
       }
       
   }
}