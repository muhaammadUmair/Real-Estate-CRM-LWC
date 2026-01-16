global With sharing class LogACallRemoteController {
global static String isCompleted {get;set;} 
global static list<Log_A_Call__c> getLogACallList {get;set;}
global static list<Event> getEventList {get;set;}
global static list<calendarWrapper> calWrapperList {get;set;}
global static calendarWrapper calWrapper {get;set;}
public String LogACallList {get;set;}
   public LogACallRemoteController(){
      LogACallList = LogACallList(); 
   } 
   public class calendarWrapper{
      public Date start_date {get;set;}
      public Date end_date {get;set;}
      public String text {get;set;}
      public String comment {get;set;}
      public String primary_phone {get;set;}
      public boolean spanish_speaker {get;set;}
      public boolean Completed {get;set;}
      public ID logid {get;set;}
      public ID Owner {get;set;}
      public ID Property {get;set;}
      public String outcome {get;set;}
      public String type {get;set;}
      public String event_Type {get;set;}
      public String event_Start_date{get;set;}
      public String event_End_date {get;set;}
      public String event_Text {get;set;}
      
      public calendarWrapper(){}
   }  
    @RemoteAction
    global static Boolean updateLogACall(ID lid,String isComplete) {
        Log_A_Call__c logacall = new Log_A_Call__c();
        if(isComplete == 'true'){
            logacall.Completed__c = false;
        }
        else if(isComplete == 'false'){
            logacall.Completed__c = true;
        }
        logacall.Id = lid;
        update logacall;
        return true;
    }
    @RemoteAction
    global static String LogACallList(){
      Boolean isFollowupDate = false;
      calWrapperList = new list<calendarWrapper>();
      getLogACallList = [Select Id,Outcome__c,Follow_Up_Date__c,CreatedDate,created_date__c,created_date_1__c,Owner__r.Name, Name, Comments__c,Owner__r.Primary_Phone__c, Spanish_Speaker__c,Completed__c,Owner__c,Property__c from Log_A_Call__c where /*Outcome__c = 'Follow up' OR (Outcome__c = 'Meaningful Discussion'*/ Follow_Up_Date__c != null  ];
      getEventList = [Select id,StartDateTime,EndDateTime,Description,First_Name__c,Last_Name__c,CreatedById,OwnerId  from event where Subject = 'Meeting'];
      for(Event e : getEventList){
            User us = new User();
            us = [Select id,name from user where id =: e.OwnerId ];
            calWrapper = new calendarWrapper();
            //calWrapper.event_Type = 'event';
            //calWrapper.Completed = false;
              calWrapper.logid = e.id;
              calWrapper.type = 'event';
             if(e.StartDateTime != null ){
                calWrapper.start_date = Date.valueof(e.StartDateTime);
                calWrapper.end_date = Date.valueof(e.StartDateTime.addDays(1));
             
             }
             if(e.Description  != null){
                String a = e.Description ;
                a = a.replace('\'','');
                a = a.replace('\n','\\n');
                a = a.replace('\r','\\r');
                a = a.replace('\t','\\t');
                a = a.replace('\\','\\\\'); 
                if(a.contains('\"') ){
                    a = a.replace('\"','\\\"'); 
                }
                else{
                     a = a.replace('"','\"'); 
                }
                
                calWrapper.event_Text  = a;
             }
             calWrapper.text = us.Name +' '+e.First_Name__c +' '+e.Last_Name__c ;
             calWrapperList.add(calWrapper);
        }
      for(Log_A_Call__c l : getLogACallList){
         calWrapper = new calendarWrapper();
         calWrapper.type = 'logacall'; 
         isFollowupDate = false;
          calWrapper.logid = l.Id;
         if(l.Follow_Up_Date__c != null ){
            calWrapper.start_date = l.Follow_Up_Date__c;
            calWrapper.end_date = l.Follow_Up_Date__c.addDays(1);
         
         }else {
            calWrapper.start_date = system.Today();
            calWrapper.end_date = system.Today().addDays(1);
            isFollowupDate = true;
         }
         if(l.Owner__r != null){
            String a = l.Owner__r.Name;
                a = a.replace('\'','');
                a = a.replace('\n','\\n');
                a = a.replace('\r','\\r');
                a = a.replace('\t','\\t');
                a = a.replace('\\','\\\\'); 
                if(a.contains('\"') ){
                    a = a.replace('\"','\\\"'); 
                }
                else{
                     a = a.replace('"','\"'); 
                }
                
                calWrapper.text  = a;
         }else{
            calWrapper.text = 'Owner Not Available';
         }
         if(l.Comments__c != null){
            String a = l.Comments__c;
            a = a.replace('\'','');
            a = a.replace('\n','\\n');
            a = a.replace('\r','\\r');
            a = a.replace('\t','\\t');
            a = a.replace('\\','\\\\'); 
            if(a.contains('\"') ){
                a = a.replace('\"','\\\"'); 
            }
            else{
                 a = a.replace('"','\"'); 
            }
            
            calWrapper.comment = a;
         }
         
         if(l.Outcome__c != null){
            calWrapper.outcome = l.Outcome__c;
         }    
         if(l.Owner__r.Primary_Phone__c != null){
            calWrapper.primary_phone = l.Owner__r.Primary_Phone__c;
         }
         if(l.Spanish_Speaker__c != null){
            calWrapper.spanish_speaker = l.Spanish_Speaker__c;
         }
         if(l.Completed__c != null){
            calWrapper.Completed = l.Completed__c;
             if(l.Completed__c == true){
                  //isCompleted = 'true';
             }
             else if(l.Completed__c == false){
                  //isCompleted = 'false';
             }
            
         }
         else{
                  isCompleted = 'false';
             } 
         if(isFollowupDate){
            calWrapper.text += ' Follow up date not specified';
         }
          
          if(l.Owner__c != null){
              calWrapper.Owner = l.Owner__c;
          } 
          else{
              calWrapper.Owner = null;
          }
          
          if(l.Property__c != null){
              calWrapper.Property = l.Property__c;
          } 
          else{
              calWrapper.Property = null;
          }
         
         calWrapperList.add(calWrapper);
      }
      
       String LogACallList = JSON.serialize(calWrapperList);
        return LogACallList;      
    }
}