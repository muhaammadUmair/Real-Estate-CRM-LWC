public without sharing class PropertyController {
    @AuraEnabled
    public static Property__c getPropertyDetails(String ProId){
        return [Select Id, Name, Title_Number_of_Units__c from Property__c where id =:ProId limit 1];
    }
    @AuraEnabled
    public static List<Property__c> getPropertiesDetails(List<String> ProIds){
        return [Select Id, Name, Title_Number_of_Units__c from Property__c where id In:ProIds ];
    }
    public PropertyController() {

    }
}