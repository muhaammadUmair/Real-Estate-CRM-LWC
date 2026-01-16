public class MeetingEventTriggerHandler {
    
    public void onAfterInsert(Map<Id,Meeting_Event__c> meOldMap, Map<Id,Meeting_Event__c> meNewMap){
        Id meFRecordTypeId = Schema.SObjectType.Meeting_Event__c.getRecordTypeInfosByName().get('First Meeting').getRecordTypeId();
        for(Id meId : meNewMap.keySet())
        {
            if(meNewMap.get(meId).RecordTypeId == meFRecordTypeId){
                MeetingEventTriggerOperation.createItemInMondayNew(meNewMap.get(meId).Id,meNewMap.get(meId).Name,'First Meeting','topics');
            }
        }
    }

	public void onAfterUpdate(Map<Id,Meeting_Event__c> meOldMap, Map<Id,Meeting_Event__c> meNewMap){

	 	Id meFRecordTypeId = Schema.SObjectType.Meeting_Event__c.getRecordTypeInfosByName().get('First Meeting').getRecordTypeId();
        List<Monday_Items_Id__c> mi = new List<Monday_Items_Id__c>();
        Set<Id> meetingEventIds = new Set<Id>();
        for(Id meId : meNewMap.keySet())
        {
            meetingEventIds.add(meNewMap.get(meId).Id);
        }
        if(meetingEventIds.size()>0){
            mi = [Select Monday_Id__c,Meeting_Event__c,StageName__c from Monday_Items_Id__c where Meeting_Event__c IN: meetingEventIds];     
        }
       
        for(Id meId : meNewMap.keySet())
        {
            if(mi.size()>0){
                for(Monday_Items_Id__c mid : mi){
                    if(mid.Meeting_Event__c == meNewMap.get(meId).Id){
                        if(meFRecordTypeId == meNewMap.get(meId).RecordTypeId)
                        {
                            System.debug('First update');
                            System.enqueueJob(new MondayQueueable(mid.Meeting_Event__c,null,mid.Monday_Id__c,mid.StageName__c));
                        }
                    }
                }
            }
        }
        
    }
    
    public void onBeforeDelete(Map<Id,Meeting_Event__c> meOldMap, Map<Id,Meeting_Event__c> meNewMap){
	 	Id meFRecordTypeId = Schema.SObjectType.Meeting_Event__c.getRecordTypeInfosByName().get('First Meeting').getRecordTypeId();
        Id mePRecordTypeId = Schema.SObjectType.Meeting_Event__c.getRecordTypeInfosByName().get('Proposal').getRecordTypeId();
        List<Monday_Items_Id__c> mi = new List<Monday_Items_Id__c>();
        Set<Id> meetingEventIds = new Set<Id>();
        for(Id meId : meOldMap.keySet())
        {
            meetingEventIds.add(meOldMap.get(meId).Id);
        }
        if(meetingEventIds.size()>0){
            mi = [Select Monday_Id__c,Meeting_Event__c from Monday_Items_Id__c where Meeting_Event__c IN: meetingEventIds];     
        }
       
        for(Id meId : meOldMap.keySet())
        {
            if(mi.size()>0){
                for(Monday_Items_Id__c mid : mi){
                    if(mid.Meeting_Event__c == meOldMap.get(meId).Id){
                        
                        //MondayItemsIdOperation.deleteInMonday(meOldMap.get(meId).Id,mid.Monday_Id__c,'First Meeting',true);
                    }
                }
            }
            
        }
        
    }
}