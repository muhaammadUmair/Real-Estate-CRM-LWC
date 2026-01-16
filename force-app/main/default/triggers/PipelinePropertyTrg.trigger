trigger PipelinePropertyTrg on Pipeline_Property__c (after insert, after update) {
    PipelinePropertyTrgHandler handler = new PipelinePropertyTrgHandler();
    if(trigger.isAfter && (trigger.isInsert)){
        
        handler.onAfterInsert(trigger.oldMap, trigger.newMap); 
    }
    if(trigger.isAfter && (trigger.isUpdate)){
        
        handler.onAfterUpdate(trigger.oldMap, trigger.newMap); 
    }
}