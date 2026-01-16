public with sharing class MortgagesJSON2Apex {

    public List<Mortgages> mortgages;
	public String mortgages_update_time;

	public class Mortgages {
		public String borrower_full_name;
		public String cash_mortgage_purchase;
		public String construction_loan;
		public String crfn_id;
		public String document_number;
		public String document_type;
        public String due_date;
        public String foreclosure;
		public String lender_entity_type;
		public String lender_name;
		public String mortgage_amount;
		public String mortgage_id;
		public String mortgage_interest_rate_type;
		public String mortgage_type;
		public String note_holder;
        public String rate;
		public String recording_date;
		public String refi_flag;
		public String seller_carry_back;
		public String signatory1;
		public String signatory1_title;
		public String signatory2;
        public String signatory2_title ;
		public String source_doc;
		public String transaction_type;
		public String book_page;
        public String term_months;
	}

	
	public static MortgagesJSON2Apex parse(String json) {
		return (MortgagesJSON2Apex) System.JSON.deserialize(json, MortgagesJSON2Apex.class);
	}
    }