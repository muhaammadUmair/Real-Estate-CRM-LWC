global class OppTriggerOperation {
    public static void  updateCoAgentInMonday(){
        integer a;
    }
   /*global static OppTriggerJson2Apex oppTriggerId; 
  @future (callout=true)  
  public static void createItemInMonday(String Name,Id oppId,String substage, String stageName) {
      String response = OpportunityService.createItemInMonday(Name, oppId,substage,stageName);
      System.debug('response??'+response);
      if(response != 'No found'){
          if(System.isFuture() || System.isBatch()){
              updateOpp(response,oppId,stageName);
          }
          
      }
    }
    @future (callout=true)  
  public static void updateItemInMonday(String Name,Id oppId, String mondayItem,String subStage) {
      String response = OpportunityService.updateItemInMonday(Name,oppId,mondayItem,subStage);
      if(response != 'No found'){
      }
    }
    
   @future (callout=true)  
  public static void updateListingProbabilityInMonday(Id oppId, String mondayItem,Decimal num, String stageName) {
      String response = OpportunityService.updateListingProbabilityInMonday(oppId,mondayItem,num,stageName);
      if(response != 'No found'){
          oppTriggerId = OppTriggerJson2Apex.parse(response);
          System.debug('oppTriggerId'+oppTriggerId);
          System.debug('oppTriggerId'+oppTriggerId.data);
          System.debug('oppTriggerId'+oppTriggerId.Data);
      }
    }
    
       @future (callout=true)  
  public static void updateAgentInMonday(Id oppId, String mondayItem,String text, String stageName) {
      String response = OpportunityService.updateAgentInMonday(oppId,mondayItem,text,stageName);
      if(response != 'No found'){
          oppTriggerId = OppTriggerJson2Apex.parse(response);
          System.debug('oppTriggerId'+oppTriggerId);
          System.debug('oppTriggerId'+oppTriggerId.data);
          System.debug('oppTriggerId'+oppTriggerId.Data);
      }
    }
          @future (callout=true)  
  public static void updateCoAgentInMonday(Id oppId, String mondayItem,String text, String stageName) {
      String response = OpportunityService.updateCoAgentInMonday(oppId,mondayItem,text,stageName);
      if(response != 'No found'){
          oppTriggerId = OppTriggerJson2Apex.parse(response);
          System.debug('oppTriggerId'+oppTriggerId);
          System.debug('oppTriggerId'+oppTriggerId.data);
          System.debug('oppTriggerId'+oppTriggerId.Data);
      }
    }
    public static void updateOpp(String response,Id oppId,String stageName){
        oppTriggerId = OppTriggerJson2Apex.parse(response);
        Opportunity opp = new Opportunity();
        opp.Id= oppId;
        opp.Monday_Id__c = oppTriggerId.data.create_item.id;
        opp.Sub_stage__c = 'topics';
        System.debug('opp??'+opp);
        update opp;
        System.debug('??opp??'+opp);
        Monday_Items_Id__c mi = new Monday_Items_Id__c();
        mi.StageName__c = stageName;
        mi.Monday_Id__c = oppTriggerId.data.create_item.id;
        mi.Opportunity__c = oppId;
        insert mi;
    }*/
}