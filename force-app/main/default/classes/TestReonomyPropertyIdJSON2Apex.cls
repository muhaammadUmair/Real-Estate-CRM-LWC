@IsTest
public class TestReonomyPropertyIdJSON2Apex {
		static testMethod void testParse() {
		String json = '{'+
		'    \"params\": {'+
		'        \"address\": {'+
		'            \"city\": \"Whittier\",'+
		'            \"line1\": \"11006 Inez St\",'+
		'            \"postal_code\": \"90605\",'+
		'            \"state\": \"CA\"'+
		'        }'+
		'    },'+
		'    \"property_id\": \"b6669910-75ed-504d-8e94-86035d097d46\",'+
		'    \"shape_id\": null,'+
		'    \"status\": \"OK\",'+
		'    \"status_code\": null'+
		'}';
		ReonomyPropertyIdJSON2Apex obj = ReonomyPropertyIdJSON2Apex.parse(json);
		System.assert(obj != null);
	}
}