trigger MondayItemsId on Monday_Items_Id__c (after insert) {
    MondayItemsIdHandler handler = new MondayItemsIdHandler();
    if(trigger.isAfter && (Trigger.Isinsert)){
        
        handler.onAfterInsert(Trigger.oldMap, Trigger.newMap); 
    }
}