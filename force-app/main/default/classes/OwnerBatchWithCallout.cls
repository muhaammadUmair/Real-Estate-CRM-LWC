public with sharing class OwnerBatchWithCallout 
   implements Database.Batchable<SObject>, Database.AllowsCallouts 
{
    public Database.QueryLocator start(Database.BatchableContext BC) 
    {       
        // Query with date returned
        return Database.getQueryLocator(
              'select Id from Opportunity '); 
    }

    public void execute(Database.BatchableContext info, List<SObject> opportunities) {
        
        List<Property_Search__c> sProps = [Select id,Property_id__c from Property_Search__c];
        for(Property_Search__c P: sProps){
        
        }
        
    }
    
    @future(callout=true)
    public static void sendcallout(Id PropertyId){
        Http h = new Http();
        
        String Endpoint = 'https://api.reonomy.com/v2/property/'+ PropertyId + '/ownership';
         
         HttpRequest req = new HttpRequest();
         req.setEndpoint(Endpoint);
         req.setMethod('GET');
         
         // Specify the required user name and password to access the endpoint
         // As well as the header and header information
     
         String username = 'mkmarcusmillichap';
         String password = '707tloaysgmry8y4';
      
         Blob headerValue = Blob.valueOf( username + ':' + password);
         String authorizationHeader = 'Basic ' +
         EncodingUtil.base64Encode(headerValue);
         req.setHeader('Authorization', authorizationHeader);
       
         // Create a new http object to send the request object
         // A response object is generated as a result of the request  
      
         Http http = new Http();
         HTTPResponse res = http.send(req);
         System.debug(JSON2Owners.parse(res.getBody()));
    
        List<Property__c> Props = new List<Property__c>();
        List<OwnerJSON2Apex.Contacts> Pcontacts = new List<OwnerJSON2Apex.Contacts>();
            
        try {
            res = h.send(req);
            List<OwnerJSON2Apex> js = OwnerJSON2Apex.parse(res.getBody());
            System.debug('HTTP Response Code: ' + res.getStatusCode());
            String property_id;
            for(OwnerJSON2Apex j: js){
                System.debug('Response Body: ' +j.Contacts);
                Pcontacts = j.contacts;
                property_id = j.property_id;
            }                        
            for(OwnerJSON2Apex.Contacts itm: Pcontacts){
                
                    if(itm.contact_type == 'individual'){
                        AddOwners_Individual(Pcontacts, property_id);   
                    }else if(itm.contact_type == 'Company'){
                        AddOwners_Company(Pcontacts, property_id);   
                    }
            }
        } catch (Exception e) {
            System.debug('Callout Error:' + e.getMessage());            
        }
    
    }
    
    public static void AddOwners_Individual(List<OwnerJSON2Apex.Contacts> Pcontacts, String propertyid){
                // insert into owner object
            List<Account> Accounts = new List<Account>();
            Account Acc = new Account();
            List<Contact> Contacts = new List<Contact>();
            Contact c = new Contact();
            Boolean RunOnetime = false;
            
            system.debug(Pcontacts + 'Pcontacts??????');
            
            String individualRecordTypeId = '0121k000000VnjlAAC';
            String CompanyRecordTypeId = '0121k000000VnjqAAC';
            //String individualRecordTypeId = Schema.SObjectType.Account.getRecordTypeInfosByName().get('individual').getRecordTypeId();
            //String CompanyRecordTypeId = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Company').getRecordTypeId();
            system.debug('individualRecordTypeId???' + individualRecordTypeId);
            system.debug('CompanyRecordTypeId???' + CompanyRecordTypeId);
            
            for(OwnerJSON2Apex.Contacts itm: Pcontacts){
                 system.debug('Pcontacts: ' + Pcontacts);
                //populate from contacts
                    if(itm.contact_type == 'individual'){
                        Acc.RecordTypeId = individualRecordTypeId;
                    }else if(itm.contact_type == 'Company'){
                        Acc.RecordTypeId = CompanyRecordTypeId;
                    }
                    Acc.Is_Signatory__c = itm.is_signatory;
                    Acc.Match_Score__c = itm.match_score;
                    Acc.Property_Id__c = propertyid;
                    
                // Populate from Persons
                    for(OwnerJSON2Apex.Persons P: itm.Persons){
                        system.debug('persons: ' + itm.Persons);
                        
                        List<String> res = p.display.split(' ', 2);
                        if(res.size() > 1){
                            c.FirstName = res[0];
                            c.Lastname = res[1];
                        }else{
                            c.LastName = p.display;
                        }
                        if(RunOnetime == false){
                            Acc.Owner_Id__c = P.id;
                            c.Property_owner_Id__c = p.Id;
                            if(P.name !=null){
                                Acc.Name = P.name;    
                            }else{
                                Acc.Name = P.first_name + ' ' + P.last_name;    
                            }                             
                        }
                        
                        for(OwnerJSON2Apex.phones Phone: P.phones){
                            //system.debug('phones: ' + P.phones);
                            if(RunOnetime == false)
                            {
                                Acc.Phone = Phone.number_Z;
                            }else{
                                
                                c.phone = Phone.number_Z;
                            }
                            //Phone.country_code
                            //Phone.id                           
                            //Phone.type
                        }
                        
                        for(OwnerJSON2Apex.addresses Add: P.addresses){
                            //system.debug('addresses: ' + P.addresses);
                            if(RunOnetime == false)
                            {
                                Acc.BillingCity = Add.city;
                                Acc.BillingStreet = Add.line1;
                                Acc.BillingPostalCode = Add.postal_code;
                                Acc.BillingState = Add.state_code;
                                Acc.BillingCountry = Add.country_code;
                            }else{
                                
                                c.MailingCity = Add.city;
                                c.MailingStreet = Add.line1;
                                c.MailingPostalCode = Add.postal_code;
                                c.MailingState = Add.state_code;
                                c.MailingCountry = Add.country_code;
                            }
                            //Add.display
                            //Add.id
                            //Add.line2 
                            //Add.po_box    
                            //Add.type  
                            //Add.unit
                        }
                        for(OwnerJSON2Apex.emails Email: P.emails){
                            system.debug('emails: ' + P.emails);
                            
                            if(RunOnetime == false && Email.address!=null)
                            {
                                Acc.Email__c = Email.address;
                            }else if(RunOnetime == true && Email.address!=null){
                                c.Email  = Email.address;
                                
                            }
                            //Email.id
                        }
                        for(OwnerJSON2Apex.Jobs Job: P.Jobs){
                            //Job.id
                            //Job.organization
                            //Job.title
                            //Job.type
                        }
                        for(OwnerJSON2Apex.Jobs URL: P.urls){
                            //URL.id
                            //URL.Type
                            //URL.URL
                        }
                        Contacts.add(c);
                        c = new Contact();
                        RunOnetime = true;                   
                    }                                   
                Accounts.add(Acc);
                Acc = new Account();
                //BREAK;
            }
        //try
        //{
            upsert Accounts Owner_Id__c;
        
        upsert Contacts Property_owner_Id__c;
        //}catch(Exception e ){
          //  system.debug('Upsert List exception' + e.getmessage());
        //}    
    }
    
    public static void AddOwners_Company(List<OwnerJSON2Apex.Contacts> Pcontacts, String propertyid){
    
    }
    public void finish(Database.BatchableContext info) { }
}