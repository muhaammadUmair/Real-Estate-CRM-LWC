global class PipelinePropertyTrgOperation {
    
    global static OppTriggerJson2Apex oppTriggerId; 
    global static String response;
 
   @future (callout=true)
   public static void createItemInMondayNew(Id ppId,String Name, String stageName, String groupName) {
       response = OpportunityService.createItemInMondayNew(Name,stageName,groupName);
       if(response != 'No found'){
           if(System.isFuture() || System.isBatch()){
             createMondayItemIds(response,ppId,stageName);
           }
           
       }
     }
     
   public static void createMondayItemIds(String response,Id ppId,String stageName){
       oppTriggerId = OppTriggerJson2Apex.parse(response);
       Monday_Items_Id__c mi = new Monday_Items_Id__c();
       mi.StageName__c = stageName;
       mi.Monday_Id__c = oppTriggerId.data.create_item.id;
       mi.Pipeline_Property__c = ppId;
       insert mi;
     }
}