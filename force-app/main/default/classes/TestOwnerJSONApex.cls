@IsTest
public class TestOwnerJSONApex {
     // This test method should give 100% coverage
	static testMethod void testParse() {
		String json = '['+
		'  {'+
		'    \"contacts\": ['+
		'      {'+
		'        \"contact_type\": \"individual\",'+
		'        \"is_green_match\": true,'+
		'        \"is_signatory\": true,'+
		'        \"match_score\": 101,'+
		'        \"persons\": ['+
		'          {'+
		'            \"addresses\": ['+
		'              {'+
		'                \"city\": \"LONG BEACH\",'+
		'                \"line1\": \"147 POMONA AVE\",'+
		'                \"postal_code\": \"90803\",'+
		'                \"state_code\": \"CA\"'+
		'              },'+
		'              {'+
		'                \"city\": \"LONG BEACH\",'+
		'                \"line1\": \"245 TERMINO AVE\",'+
		'                \"postal_code\": \"90803\",'+
		'                \"state_code\": \"CA\"'+
		'              }'+
		'            ],'+
		'            \"display\": \"BRYSON RICHARD W\",'+
		'            \"emails\": [],'+
		'            \"jobs\": ['+
		'              {'+
		'                \"title\": \"TRUSTEE\"'+
		'              }'+
		'            ],'+
		'            \"phones\": [],'+
		'            \"urls\": []'+
		'          }'+
		'        ]'+
		'      },'+
		'      {'+
		'        \"company\": {'+
		'          \"addresses\": ['+
		'            {'+
		'              \"city\": \"Long Beach\",'+
		'              \"line1\": \"147 1/2 Pomona Ave\",'+
		'              \"postal_code\": \"90803\",'+
		'              \"state_code\": \"CA\"'+
		'            }'+
		'          ],'+
		'          \"emails\": [],'+
		'          \"employees_total\": 1,'+
		'          \"id\": \"715250e0-a235-5678-a34b-75931dc7c4ca\",'+
		'          \"location_type\": \"singleLocation\",'+
		'          \"match_score\": 49,'+
		'          \"name\": \"Johnson, Glenn & Assoc\",'+
		'          \"phones\": ['+
		'            {'+
		'              \"number\": \"5624394906\"'+
		'            }'+
		'          ],'+
		'          \"sales_volume\": 190000,'+
		'          \"urls\": [],'+
		'          \"year_founded\": 1990'+
		'        },'+
		'        \"contact_type\": \"company\",'+
		'        \"is_green_match\": false,'+
		'        \"is_signatory\": false,'+
		'        \"match_score\": 49,'+
		'        \"persons\": ['+
		'          {'+
		'            \"addresses\": [],'+
		'            \"display\": \"Glenn Johnson\",'+
		'            \"emails\": [],'+
		'            \"jobs\": ['+
		'              {'+
		'                \"organization\": \"Johnson, Glenn & Assoc\",'+
		'                \"title\": \"OWNER\"'+
		'              }'+
		'            ],'+
		'            \"phones\": ['+
		'              {'+
		'                \"number\": \"5624394906\"'+
		'              }'+
		'            ],'+
		'            \"urls\": []'+
		'          }'+
		'        ]'+
		'      },'+
		'      {'+
		'        \"company\": {'+
		'          \"addresses\": ['+
		'            {'+
		'              \"city\": \"Long Beach\",'+
		'              \"line1\": \"147 Park Ave\",'+
		'              \"postal_code\": \"90803\",'+
		'              \"state_code\": \"CA\"'+
		'            }'+
		'          ],'+
		'          \"emails\": [],'+
		'          \"employees_total\": 2,'+
		'          \"id\": \"4c6131f4-8d44-577b-a240-2c3ba5f13537\",'+
		'          \"location_type\": \"singleLocation\",'+
		'          \"match_score\": 47,'+
		'          \"name\": \"Ocean Maid Seafoods, Inc\",'+
		'          \"phones\": ['+
		'            {'+
		'              \"number\": \"5624381718\"'+
		'            }'+
		'          ],'+
		'          \"sales_volume\": 570000,'+
		'          \"urls\": [],'+
		'          \"year_founded\": 1991'+
		'        },'+
		'        \"contact_type\": \"company\",'+
		'        \"is_green_match\": false,'+
		'        \"is_signatory\": false,'+
		'        \"match_score\": 47,'+
		'        \"persons\": ['+
		'          {'+
		'            \"addresses\": [],'+
		'            \"display\": \"J D Aguilar\",'+
		'            \"emails\": [],'+
		'            \"jobs\": ['+
		'              {'+
		'                \"organization\": \"Ocean Maid Seafoods, Inc\",'+
		'                \"title\": \"PRESIDENT\"'+
		'              }'+
		'            ],'+
		'            \"phones\": ['+
		'              {'+
		'                \"number\": \"5624381718\"'+
		'              }'+
		'            ],'+
		'            \"urls\": []'+
		'          }'+
		'        ]'+
		'      },'+
		'      {'+
		'        \"company\": {'+
		'          \"addresses\": ['+
		'            {'+
		'              \"city\": \"Long Beach\",'+
		'              \"line1\": \"147 Granada Ave\",'+
		'              \"postal_code\": \"90803\",'+
		'              \"state_code\": \"CA\"'+
		'            }'+
		'          ],'+
		'          \"emails\": [],'+
		'          \"employees_total\": 1,'+
		'          \"id\": \"efe35b44-dbfb-53ee-912c-0419ce92ed37\",'+
		'          \"location_type\": \"singleLocation\",'+
		'          \"match_score\": 45,'+
		'          \"name\": \"Tempting Films US LLC\",'+
		'          \"phones\": ['+
		'            {'+
		'              \"number\": \"5624778920\"'+
		'            }'+
		'          ],'+
		'          \"sales_volume\": 38339,'+
		'          \"urls\": [],'+
		'          \"year_founded\": 2014'+
		'        },'+
		'        \"contact_type\": \"company\",'+
		'        \"is_green_match\": false,'+
		'        \"is_signatory\": false,'+
		'        \"match_score\": 45,'+
		'        \"persons\": ['+
		'          {'+
		'            \"addresses\": [],'+
		'            \"display\": \"Timothy Stickler\",'+
		'            \"emails\": [],'+
		'            \"jobs\": ['+
		'              {'+
		'                \"organization\": \"Tempting Films US LLC\",'+
		'                \"title\": \"PRINCIPAL\"'+
		'              }'+
		'            ],'+
		'            \"phones\": ['+
		'              {'+
		'                \"number\": \"5624778920\"'+
		'              }'+
		'            ],'+
		'            \"urls\": []'+
		'          }'+
		'        ]'+
		'      },'+
		'      {'+
		'        \"company\": {'+
		'          \"addresses\": ['+
		'            {'+
		'              \"city\": \"Long Beach\",'+
		'              \"line1\": \"147 Granada Ave APT 6\",'+
		'              \"postal_code\": \"90803\",'+
		'              \"state_code\": \"CA\"'+
		'            }'+
		'          ],'+
		'          \"emails\": [],'+
		'          \"employees_total\": 1,'+
		'          \"id\": \"3f3bf6f2-3ffc-5855-a6a6-93645a9d7dbb\",'+
		'          \"location_type\": \"singleLocation\",'+
		'          \"match_score\": 43,'+
		'          \"name\": \"Jon Nickson Photography\",'+
		'          \"phones\": ['+
		'            {'+
		'              \"number\": \"5624368885\"'+
		'            }'+
		'          ],'+
		'          \"sales_volume\": 104025,'+
		'          \"urls\": [],'+
		'          \"year_founded\": 2007'+
		'        },'+
		'        \"contact_type\": \"company\",'+
		'        \"is_green_match\": false,'+
		'        \"is_signatory\": false,'+
		'        \"match_score\": 43,'+
		'        \"persons\": ['+
		'          {'+
		'            \"addresses\": [],'+
		'            \"display\": \"Traci Nicksory\",'+
		'            \"emails\": [],'+
		'            \"jobs\": ['+
		'              {'+
		'                \"organization\": \"Jon Nickson Photography\",'+
		'                \"title\": \"PRINCIPAL\"'+
		'              }'+
		'            ],'+
		'            \"phones\": ['+
		'              {'+
		'                \"number\": \"5624368885\"'+
		'              }'+
		'            ],'+
		'            \"urls\": []'+
		'          }'+
		'        ]'+
		'      },'+
		'      {'+
		'        \"company\": {'+
		'          \"addresses\": ['+
		'            {'+
		'              \"city\": \"Long Beach\",'+
		'              \"line1\": \"147 Bay Shore Ave\",'+
		'              \"postal_code\": \"90803\",'+
		'              \"state_code\": \"CA\"'+
		'            }'+
		'          ],'+
		'          \"emails\": [],'+
		'          \"employees_total\": 0,'+
		'          \"id\": \"33e5d2dd-c81f-523d-8519-1709b4d04a1c\",'+
		'          \"location_type\": \"singleLocation\",'+
		'          \"match_score\": 42,'+
		'          \"name\": \"Dorcas Baldwin\",'+
		'          \"phones\": ['+
		'            {'+
		'              \"number\": \"5624342306\"'+
		'            }'+
		'          ],'+
		'          \"sales_volume\": 0,'+
		'          \"urls\": [],'+
		'          \"year_founded\": 2010'+
		'        },'+
		'        \"contact_type\": \"company\",'+
		'        \"is_green_match\": false,'+
		'        \"is_signatory\": false,'+
		'        \"match_score\": 42,'+
		'        \"persons\": ['+
		'          {'+
		'            \"addresses\": [],'+
		'            \"display\": \"Dorcas Baldwin\",'+
		'            \"emails\": [],'+
		'            \"jobs\": ['+
		'              {'+
		'                \"organization\": \"Dorcas Baldwin\",'+
		'                \"title\": \"PRINCIPAL\"'+
		'              }'+
		'            ],'+
		'            \"phones\": ['+
		'              {'+
		'                \"number\": \"5624342306\"'+
		'              }'+
		'            ],'+
		'            \"urls\": []'+
		'          }'+
		'        ]'+
		'      },'+
		'      {'+
		'        \"company\": {'+
		'          \"addresses\": ['+
		'            {'+
		'              \"city\": \"Long Beach\",'+
		'              \"line1\": \"147 Bennett Ave\",'+
		'              \"postal_code\": \"90803\",'+
		'              \"state_code\": \"CA\"'+
		'            }'+
		'          ],'+
		'          \"emails\": [],'+
		'          \"employees_total\": 1,'+
		'          \"id\": \"7823434d-941e-5309-94aa-b5d336c2731d\",'+
		'          \"location_type\": \"singleLocation\",'+
		'          \"match_score\": 40,'+
		'          \"name\": \"Pismo Consulting LLC\",'+
		'          \"phones\": [],'+
		'          \"sales_volume\": 34328,'+
		'          \"urls\": [],'+
		'          \"year_founded\": 2017'+
		'        },'+
		'        \"contact_type\": \"company\",'+
		'        \"is_green_match\": false,'+
		'        \"is_signatory\": false,'+
		'        \"match_score\": 40,'+
		'        \"persons\": ['+
		'          {'+
		'            \"addresses\": [],'+
		'            \"display\": \"Roger Blakely\",'+
		'            \"emails\": [],'+
		'            \"jobs\": ['+
		'              {'+
		'                \"organization\": \"Pismo Consulting LLC\",'+
		'                \"title\": \"PRESIDENT\"'+
		'              }'+
		'            ],'+
		'            \"phones\": [],'+
		'            \"urls\": []'+
		'          }'+
		'        ]'+
		'      },'+
		'      {'+
		'        \"company\": {'+
		'          \"addresses\": ['+
		'            {'+
		'              \"city\": \"Long Beach\",'+
		'              \"line1\": \"147 Roycroft Ave\",'+
		'              \"postal_code\": \"90803\",'+
		'              \"state_code\": \"CA\"'+
		'            }'+
		'          ],'+
		'          \"emails\": [],'+
		'          \"employees_total\": 2,'+
		'          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
		'          \"location_type\": \"singleLocation\",'+
		'          \"match_score\": 38,'+
		'          \"name\": \"Elite Coffee Service\",'+
		'          \"phones\": [],'+
		'          \"sales_volume\": 120000,'+
		'          \"urls\": [],'+
		'          \"year_founded\": 2008'+
		'        },'+
		'        \"contact_type\": \"company\",'+
		'        \"is_green_match\": false,'+
		'        \"is_signatory\": false,'+
		'        \"match_score\": 38,'+
		'        \"persons\": []'+
		'      },'+
		'      {'+
		'        \"company\": {'+
		'          \"addresses\": ['+
		'            {'+
		'              \"city\": \"Long Beach\",'+
		'              \"line1\": \"147 Granada Ave APT 5\",'+
		'              \"postal_code\": \"90803\",'+
		'              \"state_code\": \"CA\"'+
		'            }'+
		'          ],'+
		'          \"emails\": [],'+
		'          \"employees_total\": 7,'+
		'          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
		'          \"location_type\": \"singleLocation\",'+
		'          \"match_score\": 37,'+
		'          \"name\": \"United Seniors of America (usa)\",'+
		'          \"phones\": [],'+
		'          \"sales_volume\": 94459,'+
		'          \"urls\": [],'+
		'          \"year_founded\": 2019'+
		'        },'+
		'        \"contact_type\": \"company\",'+
		'        \"is_green_match\": false,'+
		'        \"is_signatory\": false,'+
		'        \"match_score\": 37,'+
		'        \"persons\": []'+
		'      }'+
		'    ],'+
		'    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
		'  }'+
		']';
		List<OwnerJSON2Apex> r = OwnerJSON2Apex.parse(json);
		System.assert(r != null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		OwnerJSON2Apex.Addresses objAddresses = new OwnerJSON2Apex.Addresses(System.JSON.createParser(json));
		System.assert(objAddresses != null);
		System.assert(objAddresses.city == null);
		System.assert(objAddresses.line1 == null);
		System.assert(objAddresses.postal_code == null);
		System.assert(objAddresses.state_code == null);

	}
}