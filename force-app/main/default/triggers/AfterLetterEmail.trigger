trigger AfterLetterEmail on Letter_Email__c (After insert) {
        
    User us = new User();
    List<Pipeline_Report__c> pr = new List<Pipeline_Report__c>(); 
    List<Pipeline_Report__c> prlist = new List<Pipeline_Report__c>();
    integer totalRows = Trigger.New.Size();
    System.debug('totalRows'+totalRows);
    pr = [Select id,Letters_Sent__c from Pipeline_Report__c where OwnerId =: UserInfo.getUserId()]; 
    System.debug('totalppprrrr'+pr);
    for(Pipeline_Report__c p: pr){
        if(p.Letters_Sent__c != null){
            p.Letters_Sent__c += totalRows;
        }
        else{
            p.Letters_Sent__c = 1;
        }
        System.debug('totalppp'+p);
    }        
    
    Pipeline_Report__c tempP;
    for(Pipeline_Report__c p: pr){
        tempP = new Pipeline_Report__c();
        tempP.Letters_Sent__c = p.Letters_Sent__c;
        tempP.id = p.id;
        System.debug('temppr'+tempP);
        prlist.add(tempP);
        
    }
    
    if(prlist != null){
        update prlist;
    }
}