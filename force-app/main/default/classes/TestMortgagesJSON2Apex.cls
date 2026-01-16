@IsTest
public class TestMortgagesJSON2Apex {
 static testMethod void testParse(){
		String json = '{'+
		'  \"mortgages\": ['+
		'    {'+
		'      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
		'      \"cash_mortgage_purchase\": null,'+
		'      \"construction_loan\": \"0\",'+
		'      \"crfn_id\": null,'+
		'      \"document_number\": \"57381\",'+
		'      \"document_type\": \"Modification of Mortgage\",'+
		'      \"lender_entity_type\": \"business entity\",'+
		'      \"lender_name\": \"APPLE BK FOR SVGS\",'+
		'      \"mortgage_amount\": 66004000,'+
		'      \"mortgage_id\": \"mid-55d63c18-6ee6-574f-9baf-0edea61ab1c4\",'+
		'      \"mortgage_interest_rate_type\": \"FIXED\",'+
		'      \"mortgage_type\": \"CONVENTIONAL\",'+
		'      \"note_holder\": null,'+
		'      \"recording_date\": \"2016-02-22\",'+
		'      \"refi_flag\": null,'+
		'      \"seller_carry_back\": null,'+
		'      \"signatory1\": \"NAME REDACTED\",'+
		'      \"signatory1_title\": \"MEMBER\",'+
		'      \"signatory2\": \"NAME REDACTED\",'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": \"REFINANCE\"'+
		'    },'+
		'    {'+
		'      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
		'      \"cash_mortgage_purchase\": null,'+
		'      \"construction_loan\": \"0\",'+
		'      \"crfn_id\": null,'+
		'      \"document_number\": \"382494\",'+
		'      \"document_type\": \"Mortgage\",'+
		'      \"lender_entity_type\": \"business entity\",'+
		'      \"lender_name\": \"APPLE BK FOR SVGS\",'+
		'      \"mortgage_amount\": 4000000,'+
		'      \"mortgage_id\": \"mid-3aa88a71-89ac-54e1-ad07-20c64c4f62f9\",'+
		'      \"mortgage_interest_rate_type\": null,'+
		'      \"mortgage_type\": \"CONVENTIONAL\",'+
		'      \"note_holder\": null,'+
		'      \"recording_date\": \"2010-11-15\",'+
		'      \"refi_flag\": null,'+
		'      \"seller_carry_back\": null,'+
		'      \"signatory1\": \"NAME REDACTED\",'+
		'      \"signatory1_title\": \"MEMBER\",'+
		'      \"signatory2\": \"NAME REDACTED\",'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": \"REFINANCE\"'+
		'    },'+
		'    {'+
		'      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
		'      \"cash_mortgage_purchase\": null,'+
		'      \"construction_loan\": \"0\",'+
		'      \"crfn_id\": null,'+
		'      \"document_number\": \"430383\",'+
		'      \"document_type\": \"Deed of Trust\",'+
		'      \"lender_entity_type\": \"business entity\",'+
		'      \"lender_name\": \"BANK OF SCOTLAND\",'+
		'      \"mortgage_amount\": 24648023,'+
		'      \"mortgage_id\": \"mid-cb91388b-6f3d-5f59-a833-b48b32ee0fdf\",'+
		'      \"mortgage_interest_rate_type\": \"FIXED\",'+
		'      \"mortgage_type\": \"CONVENTIONAL\",'+
		'      \"note_holder\": null,'+
		'      \"recording_date\": \"2003-10-21\",'+
		'      \"refi_flag\": \"Yes\",'+
		'      \"seller_carry_back\": null,'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": \"REFINANCE\"'+
		'    },'+
		'    {'+
		'      \"cash_mortgage_purchase\": null,'+
		'      \"crfn_id\": null,'+
		'      \"document_type\": null,'+
		'      \"lender_entity_type\": \"business entity\",'+
		'      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
		'      \"mortgage_amount\": 3513469,'+
		'      \"mortgage_id\": \"mid-43403213-569e-5ae4-9441-b02e6a5d4c82\",'+
		'      \"mortgage_interest_rate_type\": null,'+
		'      \"mortgage_type\": null,'+
		'      \"note_holder\": null,'+
		'      \"recording_date\": \"1998-08-05\",'+
		'      \"refi_flag\": null,'+
		'      \"seller_carry_back\": null,'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": null'+
		'    },'+
		'    {'+
		'      \"book_page\": \"002653000207\",'+
		'      \"borrower_full_name\": \"767 3 AVENUE LLC\",'+
		'      \"cash_mortgage_purchase\": null,'+
		'      \"construction_loan\": \"0\",'+
		'      \"crfn_id\": null,'+
		'      \"document_type\": \"Deed\",'+
		'      \"lender_entity_type\": \"business entity\",'+
		'      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
		'      \"mortgage_amount\": 3513469,'+
		'      \"mortgage_id\": \"mid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
		'      \"mortgage_interest_rate_type\": null,'+
		'      \"mortgage_type\": \"CONVENTIONAL\",'+
		'      \"note_holder\": null,'+
		'      \"recording_date\": \"1998-08-05\",'+
		'      \"refi_flag\": null,'+
		'      \"seller_carry_back\": null,'+
		'      \"source_doc\": null,'+
		'      \"transaction_type\": \"Arms Length\"'+
		'    }'+
		'  ],'+
		'  \"mortgages_update_time\": \"2019-11-08\"'+
		'}';
		MortgagesJSON2Apex obj = MortgagesJSON2Apex.parse(json);
		System.assert(obj != null);
	}
}