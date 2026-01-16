global class NumberofProperties implements Schedulable {
    global void execute(SchedulableContext ctx) {
     
        List<Property__c> po = new List<Property__c>();
        Set<ID> accid = new Set<ID>();
        po = [Select id, Title_Owner__c from Property__c where (Title_Owner__r.Title_of_Properties_Owned__c = null OR Title_Owner__r.Title_of_Properties_Owned__c = 0.0) Limit 10];
        for(Property__c po1 : po){
            if(po1.Title_Owner__c != null){
                accid.add(po1.Title_Owner__c);
            }
        }
        NumberofProperties.processRecords(accid);
    }

    @future
    public static void processRecords(Set<ID> recordIds){   
        List<Account> acc = new List<Account>();
        acc = [Select id from Account where id IN: recordIds]; 
        update acc;
    }
}