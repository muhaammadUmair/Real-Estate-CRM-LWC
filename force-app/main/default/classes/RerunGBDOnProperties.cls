global class RerunGBDOnProperties implements Schedulable {
    global  void execute(SchedulableContext ctx) {
        Date ThreeWeeksBack = System.Today()-21;
        Id RecordTypeId = Schema.SObjectType.Property__c.getRecordTypeInfosByName().get('Reonomy').getRecordTypeId();
        System.debug('ThreeWeeksack'+ThreeWeeksBack);
        try
        {
            Property__c pro = [SELECT Id
                FROM Property__c
                WHERE LastModifiedDate < :ThreeWeeksBack AND 
                RecordTypeId = :RecordTypeId AND 
                Renomy_Property_id__c <> null AND 
                Renomy_Property_id__c <> '' 
                limit 1];
            // Create a task for each opportunity in the list
            ReonomyPropertyDetialsController.getPropertyID (pro.id);
        }catch(Exception e){}    
    }
    
}