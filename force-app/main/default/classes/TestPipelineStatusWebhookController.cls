@isTest
public class TestPipelineStatusWebhookController {
    public static testMethod void testschedule() {
        Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        Acc.BillingCity = 'SALT LAKE CITY';
        Acc.BillingStreet = '1930 E LOGAN AVE';
        Acc.BillingState = 'UT';
        Acc.BillingPostalCode = '84108';
        acc.Phone = '123456789';
        acc.Title_of_Properties_Owned__c = 1;
        acc.Title_Unit_Number__c = '1';
        acc.Languages__c = 'Spanish';
        acc.Status__c = 'Unreachable w/ Provided Info';
        insert Acc;


        Opportunity opp = new Opportunity();
        opp.Name = 'test';
        opp.AccountId = Acc.Id;
        opp.CloseDate = System.today();
        opp.StageName = 'First Meeting';
        insert opp;
        
        Id meetingRecord = Schema.SObjectType.Meeting_Event__c.getRecordTypeInfosByName().get('First Meeting').getRecordTypeId();
        Meeting_Event__c me = new Meeting_Event__c();
        me.Name = 'test';
        me.Opportunity__c  = opp.ID;
        me.RecordTypeId = meetingRecord;//0124v000001Nft6AAC
        me.Start_Date__c = datetime.newInstance(2014, 9, 15, 12, 30, 0);
        me.End_Date__c =  datetime.newInstance(2014, 9, 15, 12, 30, 0);
        insert me;
        
        Pipeline_Property__c pp = new Pipeline_Property__c();
        pp.Name  = 'test';
        pp.Meeting_Event__c = me.Id;
        insert pp;
        
        Monday_Items_Id__c mii = new Monday_Items_Id__c();
        mii.name = 'test';
        mii.Meeting_Event__c = me.Id;
        mii.StageName__c = 'First Meeting';
        mii.Pipeline_Property__c = pp.Id;
        mii.Monday_Id__c = '1725371583';
        insert mii;
        
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
    
        req.requestURI = 'https://na11.salesforce.com';  // sample Endpoint
        req.httpMethod = 'POST';
        req.requestBody = Blob.valueOf('{\"event\":{\"userId\":17770101,\"originalTriggerUuid\":null,\"boardId\":963224402,\"groupId\":\"topics\",\"pulseId\":1725371583,\"pulseName\":\"'+mii.Id+'\",\"columnId\":\"status_15\",\"columnType\":\"color\",\"columnTitle\":\"Director\",\"value\":{\"label\":{\"index\":6,\"text\":\"Mike Kenworthy\",\"style\":{\"color\":\"#037f4c\",\"border\":\"#006B38\",\"var_name\":\"grass-green\"}},\"post_id\":null},\"previousValue\":{\"label\":{\"index\":2,\"text\":\"Izzy Sanchez\",\"style\":{\"color\":\"#e2445c\",\"border\":\"#CE3048\",\"var_name\":\"red-shadow\"}},\"post_id\":null},\"changedAt\":1633790563.3971827,\"isTopGroup\":true,\"app\":\"monday\",\"type\":\"update_column_value\",\"triggerTime\":\"2021-10-09T14:42:43.803Z\",\"subscriptionId\":73619436,\"triggerUuid\":\"8d2810b687ecaaae66500496c3e45869\"}}');

        RestContext.request = req;
        RestContext.response = res;
        PipelineStatusWebhookController.updatePipelineStatus(); 
        
        req.requestURI = 'https://na11.salesforce.com';  // sample Endpoint
        req.httpMethod = 'POST';
        req.requestBody = Blob.valueOf('{\"event\":{\"userId\":17770101,\"originalTriggerUuid\":null,\"boardId\":963224402,\"groupId\":\"topics\",\"pulseId\":1725371583,\"pulseName\":\"'+mii.Id+'\",\"columnId\":\"text\",\"columnType\":\"color\",\"columnTitle\":\"Director\",\"value\":{\"label\":{\"index\":6,\"text\":\"Mike Kenworthy\",\"style\":{\"color\":\"#037f4c\",\"border\":\"#006B38\",\"var_name\":\"grass-green\"}},\"post_id\":null,\"value\":\"Mike Kenworthy\"},\"previousValue\":{\"label\":{\"index\":2,\"text\":\"Izzy Sanchez\",\"style\":{\"color\":\"#e2445c\",\"border\":\"#CE3048\",\"var_name\":\"red-shadow\"}},\"post_id\":null},\"changedAt\":1633790563.3971827,\"isTopGroup\":true,\"app\":\"monday\",\"type\":\"update_column_value\",\"triggerTime\":\"2021-10-09T14:42:43.803Z\",\"subscriptionId\":73619436,\"triggerUuid\":\"8d2810b687ecaaae66500496c3e45869\"}}');

        RestContext.request = req;
        RestContext.response = res;
        PipelineStatusWebhookController.updatePipelineStatus(); 
        
        req.requestURI = 'https://na11.salesforce.com';  // sample Endpoint
        req.httpMethod = 'POST';
        req.requestBody = Blob.valueOf('{\"event\":{\"userId\":17770101,\"originalTriggerUuid\":null,\"boardId\":963224402,\"groupId\":\"topics\",\"pulseId\":1725371583,\"pulseName\":\"'+mii.Id+'\",\"columnId\":\"date\",\"columnType\":\"color\",\"columnTitle\":\"Director\",\"value\":{\"label\":{\"index\":6,\"text\":\"Mike Kenworthy\",\"style\":{\"color\":\"#037f4c\",\"border\":\"#006B38\",\"var_name\":\"grass-green\"}},\"post_id\":null,\"value\":\"Mike Kenworthy\"},\"previousValue\":{\"label\":{\"index\":2,\"text\":\"Izzy Sanchez\",\"style\":{\"color\":\"#e2445c\",\"border\":\"#CE3048\",\"var_name\":\"red-shadow\"}},\"post_id\":null},\"changedAt\":1633790563.3971827,\"isTopGroup\":true,\"app\":\"monday\",\"type\":\"update_column_value\",\"triggerTime\":\"2021-10-09T14:42:43.803Z\",\"subscriptionId\":73619436,\"triggerUuid\":\"8d2810b687ecaaae66500496c3e45869\"}}');

        RestContext.request = req;
        RestContext.response = res;
        PipelineStatusWebhookController.updatePipelineStatus(); 
        
        req.requestURI = 'https://na11.salesforce.com';  // sample Endpoint
        req.httpMethod = 'POST';
        req.requestBody = Blob.valueOf('{\"event\":{\"userId\":17770101,\"originalTriggerUuid\":null,\"boardId\":963224402,\"groupId\":\"topics\",\"pulseId\":1725371583,\"pulseName\":\"'+mii.Id+'\",\"columnId\":\"numbers\",\"columnType\":\"color\",\"columnTitle\":\"Director\",\"value\":{\"label\":{\"index\":6,\"text\":\"Mike Kenworthy\",\"style\":{\"color\":\"#037f4c\",\"border\":\"#006B38\",\"var_name\":\"grass-green\"}},\"post_id\":null,\"value\":\"10"},\"previousValue\":{\"label\":{\"index\":2,\"text\":\"Izzy Sanchez\",\"style\":{\"color\":\"#e2445c\",\"border\":\"#CE3048\",\"var_name\":\"red-shadow\"}},\"post_id\":null},\"changedAt\":1633790563.3971827,\"isTopGroup\":true,\"app\":\"monday\",\"type\":\"update_column_value\",\"triggerTime\":\"2021-10-09T14:42:43.803Z\",\"subscriptionId\":73619436,\"triggerUuid\":\"8d2810b687ecaaae66500496c3e45869\"}}');

        RestContext.request = req;
        RestContext.response = res;
        PipelineStatusWebhookController.updatePipelineStatus(); 
        
        
        req.requestURI = 'https://na11.salesforce.com';  // sample Endpoint
        req.httpMethod = 'POST';
        req.requestBody = Blob.valueOf('{\"event\":{\"userId\":17770101,\"originalTriggerUuid\":null,\"boardId\":963224402,\"groupId\":\"topics\",\"pulseId\":1725371583,\"pulseName\":\"'+mii.Id+'\",\"columnId\":\"numbers\",\"columnType\":\"file\",\"columnTitle\":\"Director\",\"value\":{\"label\":{\"index\":6,\"text\":\"Mike Kenworthy\",\"style\":{\"color\":\"#037f4c\",\"border\":\"#006B38\",\"var_name\":\"grass-green\"}},\"post_id\":null,\"value\":\"10\"},\"previousValue\":{\"label\":{\"index\":2,\"text\":\"Izzy Sanchez\",\"style\":{\"color\":\"#e2445c\",\"border\":\"#CE3048\",\"var_name\":\"red-shadow\"}},\"post_id\":null},\"changedAt\":1633790563.3971827,\"isTopGroup\":true,\"app\":\"monday\",\"type\":\"update_column_value\",\"triggerTime\":\"2021-10-09T14:42:43.803Z\",\"subscriptionId\":73619436,\"triggerUuid\":\"8d2810b687ecaaae66500496c3e45869\"}}');

        RestContext.request = req;
        RestContext.response = res;
        PipelineStatusWebhookController.updatePipelineStatus();
        
        
    }
}