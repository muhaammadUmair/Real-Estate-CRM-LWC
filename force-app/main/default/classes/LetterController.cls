public class LetterController{
     @AuraEnabled(cacheable=true)
    public static list<Letter_Email__c> Getletter(){
        /*list<Letter_Email__c> le = new list<Letter_Email__c>();
        le= [Select id, Name,Send_Date__c,ADD_ONS__c, Agent__c, Owner_Name__c, Property_Name__c, Senior_Director__c, Is_Sent__c 
             from Letter_Email__c where Is_Sent__c = false limit 5000]; 
        return le;*/
        return null;
    }
    
    @AuraEnabled(continuation=true)
    public static list<Letter_Email__c> GetFilteredLetter(Boolean isSent){
        list<Letter_Email__c> le = new list<Letter_Email__c>();
        le= [Select id, Name,Send_Date__c,ADD_ONS__c, Agent__c, Director_Name__c, Agent_Name__c, Owner_Name__c, Property_Name__c, Senior_Director__c, Is_Sent__c 
             from Letter_Email__c where Is_Sent__c = :isSent Order by Send_Date__c desc limit 5000]; 
        return le;
    } 
}