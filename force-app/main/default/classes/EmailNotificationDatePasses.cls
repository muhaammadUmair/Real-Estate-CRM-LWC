global class EmailNotificationDatePasses implements Schedulable{
   
    global void execute(SchedulableContext sc) {
        //try{
            List<Meeting_Event__c> MeetingEventsList = [SELECT Id, Agent__c,
                                    Co_Agent__c,Director__c, End_Date__c,End_Time__c,
                                    First_Name__c,Last_Name__c,Meeting_Status__c,Meeting_Type__c,Opportunity__c, Account__c,Start_Date__c
                                    FROM Meeting_Event__c WHERE End_Date__c < = Today AND (Meeting_Status__c <> '1' AND Meeting_Status__c <> '4' AND Meeting_Status__c <> '5')];
            List<Meeting_Event__c> UpdateMEList = new List<Meeting_Event__c>();
            for(Meeting_Event__c ME: MeetingEventsList){
                ME.Meeting_Status__c = '1';
                UpdateMEList.add(ME);
            }
            if(UpdateMEList.size() > 0){
                update UpdateMEList;	
            }
        //}catch(Exception e){
            
        //}
	}
}