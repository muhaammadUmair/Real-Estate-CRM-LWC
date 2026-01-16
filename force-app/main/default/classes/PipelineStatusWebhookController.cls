@RestResource(urlMapping='/PipelineStatusWebhookNew/*')
global with sharing class PipelineStatusWebhookController {
   global static mondayWebhookJSON2Apex mondayWebhookData;
   global static mondayWebhookJSONApexFiles mondayWebhookData2;

    @HttpPost
    global static ResponseWrap updatePipelineStatus() {
        RestRequest req = RestContext.request;
      
        ResponseWrap response = (ResponseWrap)JSON.deserialize(req.requestBody.toString(), ResponseWrap.class);
   
        String boardId;
        String mondayId;
        String columnId;
        String columnType;
 
        if(req.requestBody.toString().contains('"columnType":"file"'))
        {
            mondayWebhookData2 = mondayWebhookJSONApexFiles.parse(req.requestBody.toString());
            boardId = String.valueOf(mondayWebhookData2.Event.boardId);
            mondayId = String.valueOf(mondayWebhookData2.Event.pulseId);
            columnId = mondayWebhookData2.Event.columnId;
            columnType = mondayWebhookData2.Event.columnType;
        }
        else{
            mondayWebhookData = mondayWebhookJSON2Apex.parse(req.requestBody.toString());
            boardId = String.valueOf(mondayWebhookData.Event.boardId);
            mondayId = String.valueOf(mondayWebhookData.Event.pulseId);
            columnId = mondayWebhookData.Event.columnId;
            columnType = mondayWebhookData.Event.columnType;
        }
       
        String value = '';
        if(columnId == 'status_15' || columnId == 'status_16' ||columnId == 'status' ||columnId == 'status_12' ||columnId == 'testing' || columnId == 'status_1' || columnId == 'status70'){
            value = mondayWebhookData.Event.value.label.text;
        }
        else if(columnId == 'text' || columnId == 'text3' || columnId == 'text7' || columnId == 'agent'){
            System.debug('mondayWebhookData.Event.value.value>>>>>'+mondayWebhookData.Event.value);
            value = mondayWebhookData.Event.value.value;
            
        }
        else if(columnId == 'date'){
            value = mondayWebhookData.Event.value.value;
        }
        else if(columnId == 'numbers') {
            value = mondayWebhookData.Event.value.value + '%';
        }
        else if(columnType == 'file') {
            for (mondayWebhookJSONApexFiles.cls_files files : mondayWebhookData2.event.value.files) {
                value += files.assetId + ',';
            }
            value = value.removeEnd(',');
            System.debug('value>>>>>'+value);
        }
System.debug('mondayId'+mondayId);
        Monday_Webhook__c mw = new Monday_Webhook__c();
        mw.BoardId__c = boardId;
        mw.MondayId__c = mondayId;
        mw.ColumnId__c = columnId;
        mw.Value__c = value;

        insert mw;
    
        return response;//JSON.serialize(response); //response.challenge;
    }
    global Class ResponseWrap {
        public String challenge;
    }
}