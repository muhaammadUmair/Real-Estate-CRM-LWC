global class ProjectedIncomeSchedule implements Schedulable{
   
    global void execute(SchedulableContext sc) {
        try{
            List<Pipeline_Report__c> prUpdateList = new List<Pipeline_Report__c>();
            List<Pipeline_Report__c> prList =[Select Id,Projected_Income__c from Pipeline_Report__c Where frequency__c = 'Daily'];
            if(prList.size() > 0){
                for(Pipeline_Report__c pr : prList){
                    pr.Projected_Income__c = 0;
                    prUpdateList.add(pr);
                }
            }
            if(prUpdateList.size() > 0){
            	update prUpdateList;    
            }
        }catch(Exception e){
            
        }
	}
}