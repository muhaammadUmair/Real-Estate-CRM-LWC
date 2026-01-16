public class GetDeletedRecords {
    @AuraEnabled(cacheable=true)
    public static list<Log_A_Call__c> getDeletedRecords() {
        list <Log_A_Call__c> deletedRecords = [Select Owner_Name__c, Name, Comments__c, Outcome__c, LastModifiedDate from Log_A_Call__c where IsDeleted = true];
		return deletedRecords;
    }
    
    @AuraEnabled(cacheable=true)
    public static list<Log_A_Call__c> getDeletedRecordsByOwnerID(string ownerID) {
        list <Log_A_Call__c> deletedRecords = [Select Owner_Name__c, Name, Comments__c, Outcome__c, LastModifiedDate from Log_A_Call__c where IsDeleted = true  and owner__c=:ownerID];
		return deletedRecords;
    }

}