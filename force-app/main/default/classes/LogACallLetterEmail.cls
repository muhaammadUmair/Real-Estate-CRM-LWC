public class LogACallLetterEmail {
	 @AuraEnabled
    public static Account sendEmail(Id recordId){
        string result = 'ok';
        Account Acc = [Select Id, Name, Email__c from Account where id = :recordId];
        return Acc;
    }
}