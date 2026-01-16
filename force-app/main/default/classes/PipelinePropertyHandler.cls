public class PipelinePropertyHandler {
    
    public void onAfterInsert(Map<Id,Pipeline_Property__c> meOldMap, Map<Id,Pipeline_Property__c> meNewMap){

        for(Id meId : meNewMap.keySet())
        {
            System.debug('HandlerInsert>>>>>');
            MeetingEventTriggerOperation.createItemInMondayNew(meNewMap.get(meId).Id,meNewMap.get(meId).Name,'Market Analysis','emailed_pulses');
        }
    }
	public void onAfterUpdate(Map<Id,Pipeline_Property__c> meOldMap, Map<Id,Pipeline_Property__c> meNewMap){

        List<Monday_Items_Id__c> mi = new List<Monday_Items_Id__c>();
        Set<Id> pipelineProperty = new Set<Id>();
        for(Id meId : meNewMap.keySet())
        {
            pipelineProperty.add(meNewMap.get(meId).Id);
        }
        if(pipelineProperty.size()>0){
            mi = [Select Monday_Id__c,Pipeline_Property__c,StageName__c from Monday_Items_Id__c where Pipeline_Property__c IN: pipelineProperty];     
        }
       
        for(Id meId : meNewMap.keySet())
        {
            if(mi.size()>0){
                for(Monday_Items_Id__c mid : mi){
                    if(mid.Pipeline_Property__c == meNewMap.get(meId).Id){
                        // Update data in monday

                        System.debug('HandlerUpdate>>>>>');
                        System.enqueueJob(new MondayQueueable(null,mid.Pipeline_Property__c,mid.Monday_Id__c,mid.StageName__c));
                    }
                }
            }
        }
        
    }
}