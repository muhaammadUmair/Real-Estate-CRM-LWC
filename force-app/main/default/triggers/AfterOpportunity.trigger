trigger AfterOpportunity on Opportunity (After insert,before update,after update) {
    integer totalFirstMeetingCompleted = 0;
    integer totalFirstMeetingScheduled = 0;
    integer totalProposalCompleted = 0;
    integer totalProposalScheduled = 0;
    integer totalListed = 0;
    integer totalIn_Escrow = 0;
    integer totalNon_Contingent = 0;
    OppTriggerHandler handler = new OppTriggerHandler();
    if(trigger.isAfter){
        if(Trigger.Isinsert){
            for(Opportunity l : Trigger.New){
                if(l.StageName == 'First Meeting'){
                    if(l.Sub_Status__c == 'Completed'){
                        totalFirstMeetingCompleted += 1; 
                    }
                    else if(l.Sub_Status__c == 'Scheduled'){
                        totalFirstMeetingScheduled += 1; 
                    }
                }
                else if(l.StageName == 'Market Analysis'){
                    if(l.Sub_Status__c == 'Completed'){
                        totalProposalCompleted += 1; 
                    }
                    else if(l.Sub_Status__c == 'Scheduled'){
                        totalProposalScheduled += 1; 
                    }
                }
                else if(l.StageName == 'Listed'){
                    totalListed += 1; 
                }
                else if(l.StageName == 'IN ESCROW'){
                    totalIn_Escrow += 1;
                    if(l.Sub_Status__c == 'Non Contingent'){
                        totalNon_Contingent += 1; 
                    }
                }	
            }
        }
        if(Trigger.Isupdate){
            handler.onAfterUpdate(Trigger.oldMap, Trigger.newMap);   
        }
    }
    if(trigger.isBefore){
        if(Trigger.Isinsert){
 
        }
    }
    
    
    
	User us = new User();
    List<Pipeline_Report__c> pr = new List<Pipeline_Report__c>(); 
    List<Pipeline_Report__c> prlist = new List<Pipeline_Report__c>();
    integer totalRows = Trigger.New.Size();
    System.debug('totalRows'+totalRows);
    pr = [Select id,First_Meetings_Complete__c,First_Meetings_Scheduled__c,Proposals_Presented__c,Proposals_Scheduled__c,
          Active_Listings__c,In_Escrow__c,Non_Contingent__c from Pipeline_Report__c where OwnerId =: UserInfo.getUserId()]; 
    System.debug('totalppprrrr'+pr);
    for(Pipeline_Report__c p: pr){
        if(p.First_Meetings_Complete__c != null){
            p.First_Meetings_Complete__c += totalFirstMeetingCompleted;
        }
        else{
            p.First_Meetings_Complete__c = 1;
        }
        if(p.First_Meetings_Scheduled__c != null){
            p.First_Meetings_Scheduled__c += totalFirstMeetingScheduled;
        }
        else{
            p.First_Meetings_Scheduled__c = 1;
        }
        if(p.Proposals_Presented__c != null){
            p.Proposals_Presented__c += totalProposalCompleted;
        }
        else{
            p.Proposals_Presented__c = 1;
        }
        if(p.Proposals_Scheduled__c != null){
            p.Proposals_Scheduled__c += totalProposalScheduled;
        }
        else{
            p.Proposals_Scheduled__c = 1;
        }
        if(p.Active_Listings__c != null){
            p.Active_Listings__c += totalListed;
        }
        else{
            p.Active_Listings__c = 1;
        }
        if(p.In_Escrow__c != null){
            p.In_Escrow__c += totalIn_Escrow;
        }
        else{
            p.In_Escrow__c = 1;
        }
        if(p.Non_Contingent__c != null){
            p.Non_Contingent__c += totalNon_Contingent;
        }
        else{
            p.Non_Contingent__c = 1;
        }
        System.debug('totalppp'+p);
    }        
    
    Pipeline_Report__c tempP;
    for(Pipeline_Report__c p: pr){
        tempP = new Pipeline_Report__c();
        tempP.First_Meetings_Complete__c = p.First_Meetings_Complete__c;
        tempP.First_Meetings_Scheduled__c = p.First_Meetings_Scheduled__c;
        tempP.Proposals_Presented__c = p.Proposals_Presented__c;
        tempP.Proposals_Scheduled__c = p.Proposals_Scheduled__c;
        tempP.Active_Listings__c = p.Active_Listings__c;
        tempP.In_Escrow__c = p.In_Escrow__c;
        tempP.Non_Contingent__c = p.Non_Contingent__c;
        tempP.id = p.id;
        System.debug('temppr'+tempP);
        prlist.add(tempP);
        
    }
    
    if(prlist != null){
        update prlist;
    }

    
}