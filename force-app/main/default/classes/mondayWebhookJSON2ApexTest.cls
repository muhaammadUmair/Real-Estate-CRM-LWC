@IsTest
public class mondayWebhookJSON2ApexTest {
	static testMethod void testParse() {
		String json = '{\"event\":{\"userId\":17770101,\"originalTriggerUuid\":null,\"boardId\":963224402,\"groupId\":\"topics\",\"pulseId\":1725371583,\"pulseName\":\"a0s1k000003iDUd\",\"columnId\":\"status_15\",\"columnType\":\"color\",\"columnTitle\":\"Director\",\"value\":{\"label\":{\"index\":6,\"text\":\"Mike Kenworthy\",\"style\":{\"color\":\"#037f4c\",\"border\":\"#006B38\",\"var_name\":\"grass-green\"}},\"post_id\":null},\"previousValue\":{\"label\":{\"index\":2,\"text\":\"Izzy Sanchez\",\"style\":{\"color\":\"#e2445c\",\"border\":\"#CE3048\",\"var_name\":\"red-shadow\"}},\"post_id\":null},\"changedAt\":1633790563.3971827,\"isTopGroup\":true,\"app\":\"monday\",\"type\":\"update_column_value\",\"triggerTime\":\"2021-10-09T14:42:43.803Z\",\"subscriptionId\":73619436,\"triggerUuid\":\"8d2810b687ecaaae66500496c3e45869\"}}';
		mondayWebhookJSON2Apex obj = mondayWebhookJSON2Apex.parse(json);
        //mondayWebhookJSON2ApexDate obj1 = mondayWebhookJSON2ApexDate.parse(json);
        mondayWebhookJSONApexFiles obj2 = mondayWebhookJSONApexFiles.parse(json);
		System.assert(obj != null);
	}

}