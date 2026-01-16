public class OpportunityService {

    public static String createItemInMondayNew(String Name,String stageName,String groupName) 
    {
        String body = '';
        if(groupName != null && groupName != ''){
            String a = groupName;
            if(a.contains('1')){
                a= a.removeEnd('1');
            }
            if(stageName == 'First Meeting'){
                body = '{"query": "mutation {create_item (board_id: 963224402, group_id: \\"'+a+'\\", item_name: \\"'+Name+'\\") { id board{id} }}"}';
            }
            else if(stageName == 'Market Analysis'){
                body = '{"query": "mutation {create_item (board_id: 1947956543, group_id: \\"'+a+'\\", item_name: \\"'+Name+'\\") { id board{id} }}"}';
            }    
        }
        
        String response = callApi(body);
        return response;
    }

    public static String updateItemInMondayNew(String mondayParam)  {

        WrapMondayParam wrapMondayParam = (WrapMondayParam) JSON.deserialize(mondayParam, WrapMondayParam.class);
        System.debug('wrapMondayParam>>>>>' + wrapMondayParam);
        String body = '';
        List<String> splitdatetime = wrapMondayParam.meetingDate.split(' ',2);
    
        if(wrapMondayParam.stageName == 'First Meeting'){
    
            wrapMondayParam.director = wrapMondayParam.director == null ? '' : wrapMondayParam.director;
            wrapMondayParam.agent = wrapMondayParam.agent == null ? '' : wrapMondayParam.agent;
            wrapMondayParam.coAgent = wrapMondayParam.coAgent == null ? '' : wrapMondayParam.coAgent;
            wrapMondayParam.Status = wrapMondayParam.Status == null ? '' : wrapMondayParam.Status;
            wrapMondayParam.meetingAttendance = wrapMondayParam.meetingAttendance == null ? '' : wrapMondayParam.meetingAttendance;
            body = '{ "query": "mutation { change_multiple_column_values( board_id:963224402, item_id:'+ wrapMondayParam.mondayId +', column_values: \\\"{\\\\\\"status_15\\\\\\" : {\\\\\\"label\\\\\\" : \\\\\\"'+ wrapMondayParam.director +'\\\\\\"},\\\\\\"text\\\\\\" : \\\\\\"'+ wrapMondayParam.agent +'\\\\\\",\\\\\\"text3\\\\\\" : \\\\\\"'+ wrapMondayParam.coAgent +'\\\\\\",\\\\\\"numbers\\\\\\" : \\\\\\"'+ wrapMondayParam.probability +'\\\\\\",\\\\\\"status_1\\\\\\" : {\\\\\\"label\\\\\\" : \\\\\\"'+ wrapMondayParam.meetingType +'\\\\\\"},\\\\\\"testing\\\\\\" : {\\\\\\"label\\\\\\" : \\\\\\"'+ wrapMondayParam.meetingStatus +'\\\\\\"},\\\\\\"status\\\\\\" : {\\\\\\"label\\\\\\" : \\\\\\"'+ wrapMondayParam.Status +'\\\\\\"},\\\\\\"date\\\\\\" : {\\\\\\"date\\\\\\":\\\\\\"'+splitdatetime[0]+'\\\\\\",\\\\\\"time\\\\\\":\\\\\\"'+splitdatetime[1]+'\\\\\\" },\\\\\\"status_16\\\\\\" : {\\\\\\"label\\\\\\" : \\\\\\"'+ wrapMondayParam.meetingAttendance +'\\\\\\"}}\\\") { id } }" }';   
        }
        else if(wrapMondayParam.stageName == 'Market Analysis'){
    
            wrapMondayParam.director = wrapMondayParam.director == null ? '' : wrapMondayParam.director;
            wrapMondayParam.agent = wrapMondayParam.agent == null ? '' : wrapMondayParam.agent;
            wrapMondayParam.coAgent = wrapMondayParam.coAgent == null ? '' : wrapMondayParam.coAgent;
            wrapMondayParam.priorityStatus = wrapMondayParam.priorityStatus == null ? '' : wrapMondayParam.priorityStatus;
            
            body = '{ "query": "mutation { change_multiple_column_values( board_id:1947956543, item_id:'+ wrapMondayParam.mondayId +', column_values: \\\"{\\\\\\"status92\\\\\\" : {\\\\\\"label\\\\\\" : \\\\\\"'+ wrapMondayParam.director +'\\\\\\"},\\\\\\"agent42\\\\\\" : \\\\\\"'+ wrapMondayParam.agent +'\\\\\\",\\\\\\"text9\\\\\\" : \\\\\\"'+ wrapMondayParam.coAgent +'\\\\\\",\\\\\\"text51\\\\\\" : \\\\\\"'+ splitdatetime[1] +'\\\\\\",\\\\\\"status56\\\\\\" : {\\\\\\"label\\\\\\" : \\\\\\"'+ wrapMondayParam.meetingType +'\\\\\\"},\\\\\\"status14\\\\\\" : {\\\\\\"label\\\\\\" : \\\\\\"'+ wrapMondayParam.meetingStatus +'\\\\\\"},\\\\\\"date_presented\\\\\\" : {\\\\\\"date\\\\\\":\\\\\\"'+splitdatetime[0]+'\\\\\\",\\\\\\"time\\\\\\":\\\\\\"'+splitdatetime[1]+'\\\\\\" },\\\\\\"status54\\\\\\" : {\\\\\\"label\\\\\\" : \\\\\\"'+ wrapMondayParam.priorityStatus +'\\\\\\"},\\\\\\"numbers7\\\\\\" : \\\\\\"'+ wrapMondayParam.estimatedValue +'\\\\\\",\\\\\\"text00\\\\\\" : \\\\\\"'+ wrapMondayParam.firstName + ' ' + wrapMondayParam.lastName +'\\\\\\",\\\\\\"text2\\\\\\" : \\\\\\"'+ wrapMondayParam.mailingAddress +'\\\\\\",\\\\\\"text7\\\\\\" : \\\\\\"'+ wrapMondayParam.mailingCity +'\\\\\\",\\\\\\"text125\\\\\\" : \\\\\\"'+ wrapMondayParam.mailingState +'\\\\\\",\\\\\\"text56\\\\\\" : \\\\\\"'+ wrapMondayParam.zip +'\\\\\\",\\\\\\"text97\\\\\\" : \\\\\\"'+ wrapMondayParam.meetingNote +'\\\\\\"}\\\") { id } }" }';  
        }    
        
        String response = callApi(body);
        return response;
    }

    public static String queryAssetPublicUrlMondayNew(String assetIds) 
    {
        String body = '';
        body = '{"query": "query { assets(ids: ['+ assetIds +']) { public_url name } }"}';
        System.debug('query>>>>>' + body);
        String response = callApi(body);
        return response;
    }


    public static String callApi(String body){
        try{
            HttpRequest request = new HttpRequest();
            HttpResponse response = new HttpResponse();
            Http http = new Http();
            
            request.setEndpoint('https://api.monday.com/v2/'); 
            request.setHeader ('Authorization', 'eyJhbGciOiJIUzI1NiJ9.eyJ0aWQiOjk0MTYyNDIyLCJ1aWQiOjI1NzIyMTQsImlhZCI6IjIwMjAtMTItMjNUMDc6MDc6NTkuMDAwWiIsInBlciI6Im1lOndyaXRlIiwiYWN0aWQiOjExNTExMjMsInJnbiI6InVzZTEifQ.KVZ-o6-1o9ISgFp3othqeVES3EDsrwKFDDeH0DSUMPI');
            request.setHeader ('Content-Type', 'application/json');     
            String requestbody = body;
            request.setBody(requestbody);
            request.setMethod('POST');
            System.debug('request- >>>>>' + request);
            if(!Test.isRunningTest ()){response = http.send(request);if(response.getStatusCode() == 200) {System.debug('response- >>>>>' + response); if(response.getBody() != null && response.getBody() != ''){return response.getBody();}else{return 'No found';}}else{return 'No found';}
            }
            else{
                System.debug('Test.isRunningTest' + Test.isRunningTest());
                String json;
                if(body.contains('{"query": "query { assets(ids: [')){
                    json = '{\"data\": {\"assets\": [{\"name\": \"processed.jpeg\",\"public_url\":\"https://files-monday-com.s3.amazonaws.com/1151123/resources/328247166/processed.jpeg?response-content-disposition=attachment&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA4MPVJMFXPCFHVJDO%2F20211111%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20211111T090142Z&X-Amz-Expires=3600&X-Amz-SignedHeaders=host&X-Amz-Signature=0035bb4f16157a113e1879ac925353b4e341673bd79f2b4485e9b99a9f42214b\"}]}}';
                }else{
                     json = '{'+
                        '    \"data\": {'+
                        '        \"create_item\": {'+
                        '            \"id\": \"1310046238\",'+
                        '            \"board\": {'+
                        '                \"id\": \"963224402\"'+
                        '            }'+
                        '        }'+
                        '    },'+
                        '    \"account_id\": 1151123'+
                        '}';  
                }

                
                return json;
            }
        }
        catch(System.CalloutException e){System.debug('Error-' + e.getMessage());   return 'No found';
                                        }
    }

    /*public static String callFileApi(String body){
        try{
            HttpRequest request = new HttpRequest();
            HttpResponse response = new HttpResponse();
            Http http = new Http();
             
            request.setEndpoint('https://api.monday.com/v2/file'); 
            request.setHeader ('Authorization', 'eyJhbGciOiJIUzI1NiJ9.eyJ0aWQiOjk0MTYyNDIyLCJ1aWQiOjI1NzIyMTQsImlhZCI6IjIwMjAtMTItMjNUMDc6MDc6NTkuMDAwWiIsInBlciI6Im1lOndyaXRlIiwiYWN0aWQiOjExNTExMjMsInJnbiI6InVzZTEifQ.KVZ-o6-1o9ISgFp3othqeVES3EDsrwKFDDeH0DSUMPI');
            request.setHeader ('Content-Type', 'application/json');     
            String requestbody = body;
            System.debug('request-body >>>>>' + body);
			request.setBody(requestbody);
            request.setMethod('GET');
            System.debug('request- >>>>>' + request);
              if(!Test.isRunningTest ()){
            	response = http.send(request);     
            	if (response.getStatusCode() == 200) {if(response.getBody() != null && response.getBody() != ''){return response.getBody();}else{return 'No found';}}else{return 'No found';}}
              else{
                String json = '{\"assets\":{\"name\":\"processed.jpeg\",\"public_url\":\"https://files-monday-com.s3.amazonaws.com/1151123/resources/328247166/processed.jpeg?response-content-disposition=attachment&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA4MPVJMFXPCFHVJDO%2F20211111%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20211111T090142Z&X-Amz-Expires=3600&X-Amz-SignedHeaders=host&X-Amz-Signature=0035bb4f16157a113e1879ac925353b4e341673bd79f2b4485e9b99a9f42214b\",}}';
                 return json;
            }
            
        }
        
        catch(System.CalloutException e){System.debug('Error-' + e.getMessage());   return 'No found';
        }
    }*/

    public class WrapMondayParam {
        
        public Id meetingEventId { get; set; }
        public String mondayId { get; set; }
        public String stageName { get; set; }
        public String director { get; set; }
        public String agent { get; set; }
        public String coAgent { get; set; }
        public Decimal probability { get; set; }
        public String meetingType { get; set; }
        public String meetingStatus { get; set; }
        public String Status { get; set; }
        public String meetingDate { get; set; }
        public String meetingAttendance { get; set; }
        public String priorityStatus { get; set; }
        public String firstName { get; set; }
        public String lastName { get; set; }
        public String mailingAddress { get; set; }
        public String mailingCity { get; set; }
        public String mailingState { get; set; }
        public String zip { get; set; }
        public String phone { get; set; }
        public String meetingNote { get; set; }
        public Decimal estimatedValue { get; set; }
    }
}