@IsTest
public class TestSaleJSON2Apex {
   static testMethod void testParse() {
		String json = '{'+
		'  \"sale_update_time\": \"2019-12-15\",'+
		'  \"sales\": ['+
		'    {'+
		'      \"book_page\": \"26530212\",'+
		'      \"buyers\": ['+
		'        \"767 THIRD AVENUE LLC\"'+
		'      ],'+
		'      \"buyers_formatted\": ['+
		'        {'+
		'          \"name\": \"767 THIRD AVENUE LLC\",'+
		'          \"type\": \"business entity\"'+
		'        }'+
		'      ],'+
		'      \"document_type\": \"Deed\",'+
		'      \"multi_properties_sale_flag\": false,'+
		'      \"recording_date\": \"1998-08-05\",'+
		'      \"sale_amount\": 0,'+
		'      \"sale_date\": \"1998-05-06\",'+
		'      \"sales_id\": \"sid-8074b057-f2ab-5e88-9e85-ca269cde64f4\",'+
		'      \"sellers\": ['+
		'        \"JOHN STREET LEASEHOLD LLC\"'+
		'      ],'+
		'      \"sellers_formatted\": ['+
		'        {'+
		'          \"name\": \"JOHN STREET LEASEHOLD LLC\",'+
		'          \"type\": \"business entity\"'+
		'        }'+
		'      ],'+
		'      \"sf_of_building_area\": 0,'+
		'      \"sf_of_lot_area\": 0,'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": null'+
		'    },'+
		'    {'+
		'      \"book_page\": \"002653000197\",'+
		'      \"buyers\": ['+
		'        \"K-767 CO\"'+
		'      ],'+
		'      \"buyers_formatted\": ['+
		'        {'+
		'          \"name\": \"K-767 CO\",'+
		'          \"type\": \"business entity\"'+
		'        }'+
		'      ],'+
		'      \"document_type\": \"Deed\",'+
		'      \"multi_properties_sale_flag\": false,'+
		'      \"recording_date\": \"1998-08-05\",'+
		'      \"sale_date\": \"1998-05-06\",'+
		'      \"sales_id\": \"sid-e32257b8-7fb6-56d4-95d1-40c3887304f8\",'+
		'      \"sellers\": ['+
		'        \"KAUFMAN MELVYN\"'+
		'      ],'+
		'      \"sellers_formatted\": ['+
		'        {'+
		'          \"name\": \"KAUFMAN MELVYN\",'+
		'          \"type\": \"person\"'+
		'        }'+
		'      ],'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": \"Arms Length\"'+
		'    },'+
		'    {'+
		'      \"book_page\": \"26530207\",'+
		'      \"buyers\": ['+
		'        \"767 THIRD AVENUE LLC\"'+
		'      ],'+
		'      \"buyers_formatted\": ['+
		'        {'+
		'          \"name\": \"767 THIRD AVENUE LLC\",'+
		'          \"type\": \"business entity\"'+
		'        }'+
		'      ],'+
		'      \"document_type\": \"Deed\",'+
		'      \"multi_properties_sale_flag\": false,'+
		'      \"recording_date\": \"1998-08-05\",'+
		'      \"sale_amount\": 0,'+
		'      \"sale_date\": \"1998-05-06\",'+
		'      \"sales_id\": \"sid-8aa95716-020b-54c0-8a06-a94058879df9\",'+
		'      \"sellers\": ['+
		'        \"JOHN STREET FEE LLC\"'+
		'      ],'+
		'      \"sellers_formatted\": ['+
		'        {'+
		'          \"name\": \"JOHN STREET FEE LLC\",'+
		'          \"type\": \"business entity\"'+
		'        }'+
		'      ],'+
		'      \"sf_of_building_area\": 0,'+
		'      \"sf_of_lot_area\": 0,'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": null'+
		'    },'+
		'    {'+
		'      \"book_page\": \"002653000207\",'+
		'      \"buyers\": ['+
		'        \"767 3 AVENUE LLC\"'+
		'      ],'+
		'      \"buyers_formatted\": ['+
		'        {'+
		'          \"name\": \"767 3 AVENUE LLC\",'+
		'          \"type\": \"business entity\"'+
		'        }'+
		'      ],'+
		'      \"cash_mortgage_purchase\": true,'+
		'      \"document_type\": \"Deed\",'+
		'      \"multi_properties_sale_flag\": false,'+
		'      \"recording_date\": \"1998-08-05\",'+
		'      \"sale_date\": \"1998-05-06\",'+
		'      \"sales_id\": \"sid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
		'      \"sellers\": ['+
		'        \"KAUFMAN JOHN ST FEE L L C ROBE\"'+
		'      ],'+
		'      \"sellers_formatted\": ['+
		'        {'+
		'          \"name\": \"KAUFMAN JOHN ST FEE L L C ROBE\",'+
		'          \"type\": \"person\"'+
		'        }'+
		'      ],'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": \"Arms Length\"'+
		'    },'+
		'    {'+
		'      \"buyers\": ['+
		'        \"JOHN ST FEES INC && /EA\"'+
		'      ],'+
		'      \"buyers_formatted\": ['+
		'        {'+
		'          \"name\": \"JOHN ST FEES INC && /EA\",'+
		'          \"type\": \"business entity\"'+
		'        }'+
		'      ],'+
		'      \"document_type\": \"Deed\",'+
		'      \"multi_properties_sale_flag\": false,'+
		'      \"recording_date\": \"1997-11-14\",'+
		'      \"sale_amount\": 30901000,'+
		'      \"sale_date\": \"1997-11-14\",'+
		'      \"sales_id\": \"sid-b11b7f31-fc79-58c6-a022-9043a8945c1d\",'+
		'      \"sellers\": [],'+
		'      \"sf_of_building_area\": 122.46556015281939,'+
		'      \"sf_of_lot_area\": 2269.295733274583,'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": \"Arms Length\"'+
		'    },'+
		'    {'+
		'      \"book_page\": \"002514000789\",'+
		'      \"buyers\": ['+
		'        \"JOHN ST LEASEHOLD LLC\"'+
		'      ],'+
		'      \"buyers_formatted\": ['+
		'        {'+
		'          \"name\": \"JOHN ST LEASEHOLD LLC\",'+
		'          \"type\": \"business entity\"'+
		'        }'+
		'      ],'+
		'      \"document_type\": \"Deed\",'+
		'      \"multi_properties_sale_flag\": false,'+
		'      \"recording_date\": \"1997-11-14\",'+
		'      \"sale_amount\": 13287500,'+
		'      \"sale_date\": \"1997-10-31\",'+
		'      \"sales_id\": \"sid-25e7fd98-04f4-5616-bdd7-8c747cf9da68\",'+
		'      \"sellers\": ['+
		'        \"WALNER CARLYLE R E L P XI JULI\"'+
		'      ],'+
		'      \"sellers_formatted\": ['+
		'        {'+
		'          \"name\": \"WALNER CARLYLE R E L P XI JULI\",'+
		'          \"type\": \"person\"'+
		'        }'+
		'      ],'+
		'      \"sf_of_building_area\": 52.66046828680585,'+
		'      \"sf_of_lot_area\": 975.802305941103,'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": \"Arms Length\"'+
		'    },'+
		'    {'+
		'      \"book_page\": \"002514000785\",'+
		'      \"buyers\": ['+
		'        \"JOHN ST FEES INC\"'+
		'      ],'+
		'      \"buyers_formatted\": ['+
		'        {'+
		'          \"name\": \"JOHN ST FEES INC\",'+
		'          \"type\": \"business entity\"'+
		'        }'+
		'      ],'+
		'      \"document_type\": \"Deed\",'+
		'      \"multi_properties_sale_flag\": false,'+
		'      \"recording_date\": \"1997-11-14\",'+
		'      \"sale_amount\": 17613500,'+
		'      \"sale_date\": \"1997-10-31\",'+
		'      \"sales_id\": \"sid-acbb64b9-bc67-5318-929f-e329c0b30dce\",'+
		'      \"sellers\": ['+
		'        \"WALNER CARLYLE R E LP XI JULIE\"'+
		'      ],'+
		'      \"sellers_formatted\": ['+
		'        {'+
		'          \"name\": \"WALNER CARLYLE R E LP XI JULIE\",'+
		'          \"type\": \"person\"'+
		'        }'+
		'      ],'+
		'      \"sf_of_building_area\": 69.80509186601354,'+
		'      \"sf_of_lot_area\": 1293.4934273334802,'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": \"Arms Length\"'+
		'    },'+
		'    {'+
		'      \"book_page\": \"002506001821\",'+
		'      \"buyers\": ['+
		'        \"CARLYL R E LTD PARTNERSHIP\"'+
		'      ],'+
		'      \"buyers_formatted\": ['+
		'        {'+
		'          \"name\": \"CARLYL R E LTD PARTNERSHIP\",'+
		'          \"type\": \"business entity\"'+
		'        }'+
		'      ],'+
		'      \"document_type\": \"Deed\",'+
		'      \"multi_properties_sale_flag\": false,'+
		'      \"recording_date\": \"1997-10-16\",'+
		'      \"sale_date\": \"1997-07-31\",'+
		'      \"sales_id\": \"sid-ac838f69-f4cc-53fc-856f-6647723968d4\",'+
		'      \"sellers\": ['+
		'        \"767 THIRD AVE ASSOCS ROBERT KA\"'+
		'      ],'+
		'      \"sellers_formatted\": ['+
		'        {'+
		'          \"name\": \"767 THIRD AVE ASSOCS ROBERT KA\",'+
		'          \"type\": \"business entity\"'+
		'        }'+
		'      ],'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": \"Arms Length\"'+
		'    }'+
		'  ]'+
		'}';
		SalesJSON2Apex r = SalesJSON2Apex.parse(json);
		System.assert(r != null);
}
}