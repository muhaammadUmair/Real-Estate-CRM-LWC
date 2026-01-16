public class StatusUpdate {
    @AuraEnabled
    public static String makeGetCallout() {
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://api.monday.com/v2/');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/json');
        request.setHeader('Authorization', 'eyJhbGciOiJIUzI1NiJ9.eyJ0aWQiOjk0MTYyNDIyLCJ1aWQiOjI1NzIyMTQsImlhZCI6IjIwMjAtMTItMjNUMDc6MDc6NTkuMDAwWiIsInBlciI6Im1lOndyaXRlIiwiYWN0aWQiOjExNTExMjMsInJnbiI6InVzZTEifQ.KVZ-o6-1o9ISgFp3othqeVES3EDsrwKFDDeH0DSUMPI');
        //request.setBody('{"query":"{board(ids: 931464301){name}}"');
        request.setBody('{"query":"mutation { change_column_value (board_id: 931464301, item_id: 933265949, column_id: \\"status\\", value: \\"{\\\\\\"index\\\\\\": 2}\\") { id }}"}');
        System.debug('request'+request);        
        HttpResponse response = http.send(request);
        System.debug('response'+response); 
        // If the request is successful, parse the JSON response.
        System.debug('response1'+response.getStatusCode() + ' ' + response.getStatus());
    	System.debug('response2'+response.getBody());
        if(response.getBody() != null && response.getBody() != ''){
         return String.valueof(response.getBody()+' '+response+' '+request.getBody());    
        }
        else{
            return String.valueof(response+' '+request.getBody());
        }
    }
}