trigger MeetingEventTrigger on Meeting_Event__c (after insert, after update, before delete,before insert) {
    MeetingEventTriggerHandler handler = new MeetingEventTriggerHandler();
    if(trigger.isAfter && (Trigger.Isinsert)){
        Event e = new Event();
        List<Event> elist = new List<Event>();
        for(Meeting_Event__c me: Trigger.New){  
            e = new Event();
            System.debug('me.Start_Date__c'+me.Start_Date__c);
            String sdatetime           = String.valueOf(me.Start_Date__c);
            if(sdatetime != null && sdatetime != ''){
                List<String> splitdatetime = sdatetime.split(' ', 2);
                List<String> splitdate     = splitdatetime[0].split('-', 2);
                List<String> splitdate1    = splitdate[1].split('-', 2);
                Integer year               = Integer.valueof(splitdate[0]);
                Integer month              = Integer.valueof(splitdate1[0]);
                Integer day                = Integer.valueof(splitdate1[1]);
                List<String> splittime     = splitdatetime[1].split(':', 2);
            	Integer hour               = Integer.valueof(splittime[0]);
            	List<String> minsec        = splittime[1].split(':', 2);
            	Integer min                = Integer.valueof(minsec[0]);
            	Integer sec                = Integer.valueof(minsec[1]);
            	e.StartDateTime            = DateTime.valueOf( String.valueOf(year) + '-' + String.valueOf(month) + '-' + String.valueOf(day) + ' ' + String.valueOf(hour) + ':' + String.valueOf(min) +':00');//DateTime.newInstance(year, month, day, hour, min, sec);//me.Start_Date__c;
            }
            
            
            System.debug('e.StartDateTime '+e.StartDateTime);
            System.debug('me.End_Date__c'+me.End_Date__c);
            String edatetime           = String.valueOf(me.End_Date__c);
            if(edatetime != null && edatetime != ''){
                List<String> eplitdatetime = edatetime.split(' ', 2);
                List<String> eplitdate     = eplitdatetime[0].split('-', 2);
                List<String> eplitdate1    = eplitdate[1].split('-', 2);
                Integer eyear              = Integer.valueof(eplitdate[0]);
                Integer emonth             = Integer.valueof(eplitdate1[0]);
                Integer eday               = Integer.valueof(eplitdate1[1]);
                
                List<String> eplittime     = eplitdatetime[1].split(':', 2);
                Integer ehour              = Integer.valueof(eplittime[0]);
                List<String> eminsec       = eplittime[1].split(':', 2);
                Integer emin               = Integer.valueof(eminsec[0]);
                Integer esec               = Integer.valueof(eminsec[1]);
                e.EndDateTime              = DateTime.valueOf( String.valueOf(eyear) + '-' + String.valueOf(emonth) + '-' + String.valueOf(eday) + ' ' + String.valueOf(ehour) + ':' + String.valueOf(emin) +':00');//DateTime.newInstance(year, month, day, hour, min, sec);//me.End_Date__c;
                
            }
            
            System.debug('e.EndDateTime'+e.EndDateTime);
            //e.ActivityDateTime         = me.Start_Date__c;
            //e.ActivityDate             = Date.valueof(me.Start_Date__c);
            e.WhatId                   = me.Opportunity__c;
            e.Description              = me.Meeting_Note__c; 
            String MailingStreet   ='';
            String MailingCity   ='';
            String MailingState   ='';
            String Zip   ='';
            String MailingCountry   ='';
            if(me.Mailing_Street__c != null){
               MailingStreet  = me.Mailing_Street__c; 
            }
            else{
               MailingStreet = '';
            }
            if(me.Mailing_City__c != null){
               MailingCity = me.Mailing_City__c;  
            }
            else{
               MailingCity = '';
            }
            if(me.Mailing_State__c != null){
                MailingState = me.Mailing_State__c; 
            }
            else{
                MailingState = '';
            }
            if(me.Zip__c != null){
                Zip = me.Zip__c; 
            }
            else{
                Zip = '';
            }
            if(me.Mailing_Country__c != null){
                MailingCountry = me.Mailing_Country__c; 
            }
            else{
                MailingCountry = '';
            }
            e.Location                 = MailingStreet + ' ' + MailingCity + ' ' + MailingState + ' ' + Zip + ' ' + MailingCountry; 
            e.Director__c              = me.Director__c;
            e.First_Name__c            = me.First_Name__c;
            e.Last_Name__c             = me.Last_Name__c;
            e.Meeting_Probability__c   = me.Meeting_Probability__c;
            //e.Meeting_Status__c      = me.Meeting_Status__c;
            e.Meeting_Type__c          = me.Meeting_Type__c;
            e.Owner__c                 = me.Account__c;
            e.Phone__c                 = me.Phone__c;
            e.Total_fee__c             = me.Total_fee__c;
            e.Subject                  = 'Meeting';
            e.IsAllDayEvent            = true;  
            e.Type                     = 'Meeting';
            e.IsAllDayEvent			   = false;
            elist.add(e);
            
            
        }
        if(elist != null && elist.size()>0){
            System.debug('elist'+elist);
            insert elist;
        }
        handler.onAfterInsert(Trigger.oldMap, Trigger.newMap); 
    }
    if(trigger.isAfter && (Trigger.Isupdate )){
        Event e1 = new Event();
        List<Event> elist = new List<Event>();
        List<Event> eId = new List<Event>();
        List<Meeting_Event__c> meList = new List<Meeting_Event__c>();
        for(Meeting_Event__c me: Trigger.New){
            if(Trigger.oldMap.get(me.Id).Start_Date__c != me.Start_Date__c || Trigger.oldMap.get(me.Id).End_Time__c != me.End_Time__c ){ 
                e1 = new Event();
                eId = [Select id,StartDateTime,EndDateTime,WhatId from Event where WhatId =: me.Opportunity__c ];
                for(Event e : eId){                    
                    if(e.WhatId == me.Opportunity__c){
                        e1.Id = e.Id;
                        System.debug('me.Start_Date__c'+me.Start_Date__c);
                        String sdatetime           = String.valueOf(me.Start_Date__c);
                        List<String> splitdatetime = sdatetime.split(' ', 2);
                        List<String> splitdate     = splitdatetime[0].split('-', 2);
                        List<String> splitdate1    = splitdate[1].split('-', 2);
                        Integer year               = Integer.valueof(splitdate[0]);
                        Integer month              = Integer.valueof(splitdate1[0]);
                        Integer day                = Integer.valueof(splitdate1[1]);
                        
                        List<String> splittime     = splitdatetime[1].split(':', 2);
                        Integer hour               = Integer.valueof(splittime[0]);
                        List<String> minsec        = splittime[1].split(':', 2);
                        Integer min                = Integer.valueof(minsec[0]);
                        Integer sec                = Integer.valueof(minsec[1]);
                        e1.StartDateTime            = DateTime.valueOf( String.valueOf(year) + '-' + String.valueOf(month) + '-' + String.valueOf(day) + ' ' + String.valueOf(hour) + ':' + String.valueOf(min) +':00');//DateTime.newInstance(year, month, day, hour, min, sec);//me.Start_Date__c
                        String edatetime           = String.valueOf(me.End_Date__c);
                        List<String> eplitdatetime = edatetime.split(' ', 2);
                        List<String> eplitdate     = eplitdatetime[0].split('-', 2);
                        List<String> eplitdate1    = eplitdate[1].split('-', 2);
                        Integer eyear              = Integer.valueof(eplitdate[0]);
                        Integer emonth             = Integer.valueof(eplitdate1[0]);
                        Integer eday               = Integer.valueof(eplitdate1[1]);
                        
                        List<String> eplittime     = eplitdatetime[1].split(':', 2);
                        Integer ehour              = Integer.valueof(eplittime[0]);
                        List<String> eminsec       = eplittime[1].split(':', 2);
                        Integer emin               = Integer.valueof(eminsec[0]);
                        Integer esec               = Integer.valueof(eminsec[1]);
                        e1.EndDateTime              = DateTime.valueOf( String.valueOf(eyear) + '-' + String.valueOf(emonth) + '-' + String.valueOf(eday) + ' ' + String.valueOf(ehour) + ':' + String.valueOf(emin) +':00');//DateTime.newInstance(year, month, day, hour, min, sec);//me.End_Date__c; 
                        System.debug('e1'+e1);
                        elist.add(e1);
                    }
                }
            }
            if(Trigger.oldMap.get(me.Id).Meeting_Status__c == '5' && Trigger.newMap.get(me.Id).Meeting_Status__c == '5'){ 
                //me.Meeting_Status__c = 'New';
                //meList.add(me);
            }
        }
        if(elist != null && elist.size()>0){
            System.debug('elist'+elist);
            UPDATE elist;
        }
        if(meList != null && meList.size()>0){
            //UPDATE meList;
        }
        handler.onAfterUpdate(Trigger.oldMap, Trigger.newMap); 
    }
    if(trigger.isBefore && (Trigger.Isupdate )){
        for(Meeting_Event__c me: Trigger.New){
            
            if(Trigger.oldMap.get(me.Id).Meeting_Status__c == '5' && Trigger.newMap.get(me.Id).Meeting_Status__c == '5'){ 
                me.Meeting_Status__c = 'New';
            }
        }
        
    }
    if(trigger.isBefore && (Trigger.Isdelete )){
        handler.onBeforeDelete(Trigger.oldMap, Trigger.newMap); 
    }
}