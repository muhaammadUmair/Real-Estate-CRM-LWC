@IsTest
public class TestTaxesJSON2Apex {
static testMethod void testParse() {
		String json = '{'+
		'  \"tax_update_time\": \"2019-11-08\",'+
		'  \"taxes\": ['+
		'    {'+
		'      \"amount\": 4863097.2,'+
		'      \"assessed_improvement_value\": 37688400,'+
		'      \"improvement_market_value\": 83752000,'+
		'      \"land_market_value\": 24000000,'+
		'      \"tax_change_percentage\": null,'+
		'      \"total_assessed_value\": 48488400,'+
		'      \"total_market_value\": 107752000,'+
		'      \"year\": 2019'+
		'    },'+
		'    {'+
		'      \"amount\": 4873754.16,'+
		'      \"assessed_improvement_value\": 37688400,'+
		'      \"improvement_market_value\": 83752000,'+
		'      \"land_market_value\": 24000000,'+
		'      \"tax_change_percentage\": null,'+
		'      \"total_assessed_value\": 48488400,'+
		'      \"total_market_value\": 107752000,'+
		'      \"year\": 2018'+
		'    },'+
		'    {'+
		'      \"amount\": 4923489.6,'+
		'      \"assessed_improvement_value\": 39005100,'+
		'      \"improvement_market_value\": 86678000,'+
		'      \"land_market_value\": 24000000,'+
		'      \"tax_change_percentage\": null,'+
		'      \"total_assessed_value\": 49805100,'+
		'      \"total_market_value\": 110678000,'+
		'      \"year\": 2017'+
		'    },'+
		'    {'+
		'      \"amount\": 4762596.22,'+
		'      \"assessed_improvement_value\": 38390850,'+
		'      \"improvement_market_value\": 85313000,'+
		'      \"land_market_value\": 24000000,'+
		'      \"tax_change_percentage\": null,'+
		'      \"total_assessed_value\": 49190850,'+
		'      \"total_market_value\": 109313000,'+
		'      \"year\": 2016'+
		'    }'+
		'  ]'+
		'}';
		TaxesJSON2Apex obj = TaxesJSON2Apex.parse(json);
		System.assert(obj != null);
	}
}