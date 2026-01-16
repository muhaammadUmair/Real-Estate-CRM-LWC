public class SearchPropertiesIdsclass{
    public void getSearchProperties(Integer offset){
        
        sendcallout();
    }
    @future(callout=true)
    public static void sendcallout(){
         
        Property__c Property = [Select id,Executed__c,Renomy_Property_id__c,Title_City__c,Title_State__c,Title_Zip_Code__c,
        Title_Street__c,Title_Street_Prefix__c,Title_Address_Number__c from Property__c where Executed__c != 'Yes' limit 1]; 
        
        if(Property!=null){
            
            
            List<Property__c> ProptoUpdate = new List<Property__c>();
            
            String Address = '';
            String AddNo = '';
            String Prefix = '';
            String StreetNo = '';
            if(Property.Title_Address_Number__c!=null ){
                AddNo = Property.Title_Address_Number__c;
            }
            if(Property.Title_Street_Prefix__c!=null){
                Prefix = Property.Title_Street_Prefix__c;
            }
            if(Property.Title_Street__c!=null){
                StreetNo = Property.Title_Street__c;
            }
            Address = AddNo + ' ' + Prefix + ' '+ StreetNo;
    
            String Body = '';
            Body += '{"params": {"address": {"line1": "'  + Address +  '",';
            Body += '"city": "' + Property.Title_City__c + '",';
            Body += '"state": "' + Property.Title_State__c + '"';
            Body += '}}}';
            
            Http h = new Http();
            HttpRequest req = new HttpRequest();
            RestRequest restReq = RestContext.request;    
            req.setMethod('POST');
            req.setHeader('Content-Type', 'application/json');
            String username = 'mkmarcusmillichap';
             String password = '707tloaysgmry8y4';
          
             Blob headerValue = Blob.valueOf( username + ':' + password);
             String authorizationHeader = 'Basic ' +
             EncodingUtil.base64Encode(headerValue);
             req.setHeader('Authorization', authorizationHeader);
            req.setEndpoint('https://api.reonomy.com/v2/resolve/property');
            
            req.setBody(body);
            HttpResponse res;
            try {
                res = h.send(req);
                PropertyIDJSON2Apex js = PropertyIDJSON2Apex.parse(res.getBody());
                System.debug('HTTP Response Code: ' + res.getStatusCode());
                System.debug('Response Body: ' +js.property_id);
                if(js.property_id!=null){
                    Property.Renomy_Property_id__c = js.property_id; 
                    Property.Executed__c = 'Yes';
                    update Property;           
                }
              } catch (Exception e) {
                System.debug('Callout Error:' + e.getMessage());            
              }
        }      
    }
}