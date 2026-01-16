global class PropertySearch_Schedular implements Schedulable {
    
    global Database.QueryLocator start(Database.BatchableContext bc){
        String query = 'SELECT id from Account limit 1';
        return Database.getQueryLocator(query);
    }
    
    global void execute(SchedulableContext ctx) {
        //RecurringScheduleJob.startJob();   
        
        Cls_APISearchProperties Objectcls = new Cls_APISearchProperties();
        Objectcls.getSearchProperties(0);
        
        String day = string.valueOf(system.now().day());
        String month = string.valueOf(system.now().month());
        String hour = string.valueOf(system.now().hour());
        String minute = string.valueOf(system.now().minute() + 1);
        String second = string.valueOf(system.now().second());
        
        String strJobName = 'Job-' + second + '_' + minute + '_' + hour + '_' + day + '_' + month;
        String strSchedule = '0 ' + minute + ' ' + hour + ' ' + day + ' ' + month + ' ?';
        System.schedule(strJobName, strSchedule, new PropertySearch_Schedular());   
        
         CronTrigger ct = [SELECT TimesTriggered, NextFireTime FROM CronTrigger WHERE Id = :ctx.getTriggerId()];
    
         //then use the active job id and abort it
         system.abortJob(ct.id); 
    }
    
    global void finish(Database.BatchableContext BC)
    {
    // Get the ID of the AsyncApexJob representing this batch job from Database.BatchableContext.
    // Query the AsyncApexJob object to retrieve the current job's information.
         AsyncApexJob a = [SELECT Id, Status, NumberOfErrors, JobItemsProcessed, TotalJobItems, CreatedBy.Email FROM AsyncApexJob 
         WHERE Id = :BC.getJobId()];
    
       //then use the active job id and abort it
       system.abortJob(a.id);
    }
    
}