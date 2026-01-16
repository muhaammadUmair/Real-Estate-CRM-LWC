global class MeetingEventTriggerOperation {
    
   global static OppTriggerJson2Apex oppTriggerId; 
   global static String response;

  @future (callout=true)
  public static void createItemInMondayNew(Id meId,String Name, String stageName, String groupName) {
      response = OpportunityService.createItemInMondayNew(Name,stageName,groupName);
      if(response != 'No found'){
          if(System.isFuture() || System.isBatch()){
            createMondayItemIds(response,meId,stageName);
          }
          
      }
    }
    
  public static void createMondayItemIds(String response,Id meId,String stageName){
      oppTriggerId = OppTriggerJson2Apex.parse(response);
      Monday_Items_Id__c mi = new Monday_Items_Id__c();
      mi.StageName__c = stageName;
      mi.Monday_Id__c = oppTriggerId.data.create_item.id;
      mi.Meeting_Event__c = meId;
      System.debug(mi);
      insert mi;
    }
 }