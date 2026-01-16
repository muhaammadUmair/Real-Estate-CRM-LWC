trigger CustsomNotifications on Account (before update) {
    
    set<id> accountId                   = new set<id>();
    set<String> receipients             = new set<String>();
    List<id> modifiedUserId             = new List<id>();
    List<owner_Phone__c> ownerPh        = new List<Owner_Phone__c>();
    Messaging.CustomNotification cn     = new Messaging.CustomNotification();

    
        for(Account acc: Trigger.new){
            Account oldAcc = Trigger.oldMap.get(acc.Id);
            system.debug('oldacc??? : '+ oldAcc);
            if(acc.Status__c != oldAcc.Status__c && acc.Status__c == 'Open' && Oldacc.Status__c == 'Unreachable w/ Provided Info'){
                accountId.add(acc.Id);
                modifiedUserId.add(acc.LastModifiedById);
                system.debug('lastmod??? : '+ modifiedUserId);
            }
        }
    system.debug('accoID??? : '+ accountId);
                
    if(accountId.size() > 0){
        CustomNotificationType notificationType = 
            [SELECT Id, DeveloperName 
             FROM CustomNotificationType 
             WHERE DeveloperName='Status_Change'];
    
    system.debug('custom notification??? : '+ notificationType.id);
    String OwnerName = '';
    for(Owner_Phone__c op: [select id,
                                   name, 
                                   owner__r.id,owner__r.Name,
                                   LastModifiedById 
                            from Owner_phone__c
                           where Owner__r.id in: accountId]) 
    {
        if(op.LastModifiedById != Null) {
            receipients.add(op.LastModifiedById);
            system.debug('receipt notification??? : '+ receipients);
            system.debug('receipt notification??? : '+ receipients.size());
            
            //Create a Custom Notification
            OwnerName = op.owner__r.Name;
            cn.setTitle('NEW PHONE NUMBERS AVAILABLE - ' + OwnerName );
            cn.setBody('OwnerName has been manually researched and new phone numbers are available.');
            cn.setNotificationTypeId(notificationType.Id);
            cn.setTargetId(op.owner__r.id);
            
            try{
                cn.send(receipients);
            }catch(Exception e) {
                    System.debug('Problem sending notification: ' + e.getMessage());
            }
            
        }        
    }    
    
}
        
}