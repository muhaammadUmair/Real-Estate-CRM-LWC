public with sharing class NotifyController {
    
    
    @AuraEnabled
    public static List<User> getContactOwners(String recId){
        
        Contact con = [Select Id, Name, Email, OwnerId, CreatedById, LastModifiedById from Contact where Id =:recId];
        system.debug('con:::'+con);
        String OwnerId = con.OwnerId;

        User owner = [Select Id, Name from User where Id =: OwnerId];
        List<User> userList = new List<User>();
        userList.add(owner);
        system.debug('owner:::'+owner);
        system.debug('userList:::'+userList);
        return userList;
    }
    
    @AuraEnabled
    public static String sendEmailApex(List<String> toAddress, List<String> ccAddress, String subject, String body, List<String> files, String recordId) {
        string result;
        List<String> toAdd = new List<String>();
        List<Account> accList = [Select Id,Email__c from Account where Id IN: toAddress];
        if(accList.size() > 0){
            for(Account acc: accList){
                toAdd.add(acc.Email__c);
            }
        }
        
        List<String> ccAdd = new List<String>();
        List<Contact> conList = [Select Id,Email from Contact where Id IN: ccAddress];
        if(conList.size() > 0){
            for(Contact con: conList){
                ccAdd.add(con.Email);
            }
        }
        
        List<User> usList = [Select Id,Email from User where Id IN: ccAddress];
        if(usList.size() > 0){
            for(User us: usList){
                ccAdd.add(us.Email);
            }
        }
         Account Acc = [ Select id, Name,Email__c  from Account where id = :recordId limit 1];
          String vendorEmail = Acc.Email__c;    
        
        try{
            //PageReference defaultPage = new PageReference('/apex/Contracts'); 
            //defaultPage.getParameters().put('id',recordId);
            
            //Blob pageData; //variable to hold binary PDF data.
            /*if(!Test.isRunningTest()){ // for code coverage 
                pageData = defaultPage.getContentAsPDF();
            } else {
                pageData = Blob.valueOf('This is a test.');
            }
            //create attachment
            
            String filename ='Contract ' + DateTime.now().formatLong() + '.pdf';
            
            Attachment att = new Attachment(
                                    ParentId=recordId,
                                    Body=pageData,
                                    Name= filename
                                );
            insert att;
             
            //create and send email 
            Messaging.EmailFileAttachment mailAtt = new Messaging.EmailFileAttachment();
            mailAtt.setBody(pageData);
            mailAtt.setContentType('application/pdf');
            mailAtt.setFileName(filename);
                */
            Messaging.SingleEmailMessage mess = new Messaging.SingleEmailMessage();
            mess.setSubject(subject);
            mess.setToAddresses(toAdd);
            mess.setCcAddresses(ccAdd);
            mess.setHtmlBody(body);
            mess.setEntityAttachments(files);
            //mess.setFileAttachments(new Messaging.EmailFileAttachment[]{mailAtt});
            Messaging.sendEmail(new List<messaging.SingleEmailMessage> {mess});     
            result = 'Email has been sent successfully!!';
               
            }catch(exception e){
                return e.getMessage();
            }    
     
        return  result;
       
    }
    
    @AuraEnabled
    public static string getfirstName{
      get {
                return UserInfo.getFirstname() ;
          }         
       }
    @AuraEnabled
    public static string getLastName{
      get {
                return UserInfo.getLastname() ;
          }         
       }
     @AuraEnabled  
     public static string getEmail{
      get {
                return UserInfo.getUserEmail() ;
          }         
       }
     @AuraEnabled
    public static String getUserInfo(){
        String userInfo='';
        String FirstName = getfirstName;
        String LastName  = getLastName;
        String userEmail = getEmail;
        userInfo = FirstName + ' ' + LastName + ' ' + userEmail;
        return userInfo;
    }
}