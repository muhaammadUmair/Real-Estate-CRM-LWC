public without sharing class C_SearchPropertyController {
    
    
    @AuraEnabled(continuation = true)public static List<Property__c> getSearchProperties(String streetAddress, String cityAddress, String stateAddress, String zipAddress){
        List<Property__c> propertiesList = new List<Property__c>();
        String SOQLString = 'Select Id, Name, Title_Street__c, Title_City__c, Title_State__c, Title_Zip_Code__c from Property__c where ';
        Boolean isFilter = false;
        if(streetAddress != ''){
            SOQLString += ' Title_Street__c LIKE \'%' + streetAddress + '%\'';
            isFilter = true;
        }
        if(cityAddress != ''){
            if(isFilter){
                SOQLString += ' And ';    
            }
            SOQLString += ' Title_City__c LIKE \'%' + cityAddress + '%\'';
            isFilter = true;
        }
        if(stateAddress != ''){
            if(isFilter){
                SOQLString += ' And ';    
            }
            
            SOQLString += ' Title_State__c LIKE \'%' + stateAddress + '%\'';
            isFilter = true;
        }
        if(zipAddress != ''){
            if(isFilter){
                SOQLString += ' And ';    
            }
            
            SOQLString += ' Title_Zip_Code__c LIKE \'%' + zipAddress + '%\'';
            isFilter = true;
        }
        SOQLString += ' Limit 100';

        if(isFilter){
            List <sObject> qList = Database.query(SOQLString);

            for(SObject record : qList) {
                propertiesList.add((Property__c) record);
            }
        }
        
        return propertiesList;
    }
}