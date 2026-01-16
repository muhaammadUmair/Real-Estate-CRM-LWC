public class PipelinePropertyTrgHandler {
    
    public void onAfterInsert(Map<Id,Pipeline_Property__c> meOldMap, Map<Id,Pipeline_Property__c> meNewMap){
        Id mePRecordTypeId = Schema.SObjectType.Meeting_Event__c.getRecordTypeInfosByName().get('Proposal').getRecordTypeId();

        List<Meeting_Event__c> meetingEvents = new List<Meeting_Event__c>();
        Set<Id> meIds = new Set<Id>();
        for(Id ppId : meNewMap.keySet())
        {
            meIds.add(meNewMap.get(ppId).Meeting_Event__c);
        }

        if(meIds.size()>0){
            meetingEvents = [Select Id,RecordTypeId from Meeting_Event__c where Id IN: meIds];     
        }
       
        for(Id ppId : meNewMap.keySet())
        {
            if(meetingEvents.size()>0){
                for(Meeting_Event__c me : meetingEvents){
                    if(me.Id == meNewMap.get(ppId).Meeting_Event__c){
                        if(mePRecordTypeId == me.RecordTypeId)
                        {
                            PipelinePropertyTrgOperation.createItemInMondayNew(meNewMap.get(ppId).Id,meNewMap.get(ppId).Name,'Market Analysis','emailed_pulses');
                        }
                    }
                }
            }
        }

    }
	public void onAfterUpdate(Map<Id,Pipeline_Property__c> meOldMap, Map<Id,Pipeline_Property__c> meNewMap){

        List<Monday_Items_Id__c> mi = new List<Monday_Items_Id__c>();
        Set<Id> pipelineProperty = new Set<Id>();
        for(Id ppId : meNewMap.keySet())
        {
            pipelineProperty.add(meNewMap.get(ppId).Id);
        }
        if(pipelineProperty.size()>0){
            mi = [Select Monday_Id__c,Pipeline_Property__c,StageName__c from Monday_Items_Id__c where Pipeline_Property__c IN: pipelineProperty];     
        }
       
        for(Id ppId : meNewMap.keySet())
        {
            if(mi.size()>0){
                for(Monday_Items_Id__c mid : mi){
                    if(mid.Pipeline_Property__c == meNewMap.get(ppId).Id){
                        // Update data in monday
                        System.enqueueJob(new MondayQueueable(null,mid.Pipeline_Property__c,mid.Monday_Id__c,mid.StageName__c));
                    }
                }
            }
        }
        
    }
}