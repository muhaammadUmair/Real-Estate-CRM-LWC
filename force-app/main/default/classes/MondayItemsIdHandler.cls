public class MondayItemsIdHandler {
public void onAfterInsert(Map<Id,Monday_Items_Id__c> meOldMap, Map<Id,Monday_Items_Id__c> meNewMap){
        for(Id meId : meNewMap.keySet())
        {
            System.enqueueJob(new MondayQueueable(meNewMap.get(meId).Meeting_Event__c,meNewMap.get(meId).Pipeline_Property__c,meNewMap.get(meId).Monday_Id__c,	meNewMap.get(meId).StageName__c));
            //MondayItemsIdOperation.updateInMonday();
        }
         
    }
}