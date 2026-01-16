public class SalesJSON2Apex {
	public class Buyers_formatted {
		public String name {get;set;} 
		public String type_Z {get;set;} // in json: type

		public Buyers_formatted(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'name') {
							name = parser.getText();
						} else if (text == 'type') {
							type_Z = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'Buyers_formatted consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Sales {
		public String book_page {get;set;}
        public String  acris_id {get;set;}
        public List<String> buyers {get;set;} 
		public List<Buyers_formatted> buyers_formatted {get;set;} 
        public String document_number {get;set;}
		public String document_type {get;set;} 
        public String foreclosed {get;set;} 
		public String multi_properties_sale_flag {get;set;} 
        public String per_residential_unit {get;set;} 
        public String percent_transferred {get;set;} 
		public String recording_date {get;set;} 
		public String sale_amount {get;set;} 
		public String sale_date {get;set;} 
		public String sales_id {get;set;} 
		public List<String> sellers {get;set;} 
		public List<Buyers_formatted> sellers_formatted {get;set;} 
		public String sf_of_building_area {get;set;} 
		public String sf_of_lot_area {get;set;} 
		public String source_doc {get;set;} 
		public String transaction_type {get;set;} 
		public String cash_mortgage_purchase {get;set;} 

		public Sales(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'book_page') {
							book_page = parser.getText();
						} else if (text == 'acris_id') {
							acris_id = parser.getText();
						} else if (text == 'foreclosed') {
							foreclosed = parser.getText();
						}else if (text == 'per_residential_unit') {
							per_residential_unit = parser.getText();
						}else if (text == 'percent_transferred') {
							percent_transferred = parser.getText();
						}else if (text == 'buyers') {
							buyers = arrayOfString(parser);
						} else if (text == 'buyers_formatted') {
							buyers_formatted = arrayOfBuyers_formatted(parser);
						}else if (text == 'document_number') {
							document_number = parser.getText();
						}else if (text == 'document_type') {
							document_type = parser.getText();
						} else if (text == 'multi_properties_sale_flag') {
							multi_properties_sale_flag = parser.getText();
						} else if (text == 'recording_date') {
							recording_date = parser.getText();
						} else if (text == 'sale_amount') {
							sale_amount = parser.getText();
						} else if (text == 'sale_date') {
							sale_date = parser.getText();
						} else if (text == 'sales_id') {
							sales_id = parser.getText();
						} else if (text == 'sellers') {
							sellers = arrayOfString(parser);
						} else if (text == 'sellers_formatted') {
							sellers_formatted = arrayOfBuyers_formatted(parser);
						} else if (text == 'sf_of_building_area') {
							sf_of_building_area = parser.getText();
						} else if (text == 'sf_of_lot_area') {
							sf_of_lot_area = parser.getText();
						} else if (text == 'source_doc') {
							source_doc = parser.getText();
						} else if (text == 'transaction_type') {
							transaction_type = parser.getText();
						} else if (text == 'cash_mortgage_purchase') {
							cash_mortgage_purchase = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'Sales consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public String sale_update_time {get;set;} 
	public List<Sales> sales {get;set;} 

	public SalesJSON2Apex(JSONParser parser) {
		while (parser.nextToken() != System.JSONToken.END_OBJECT) {
			if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
				String text = parser.getText();
				if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
					if (text == 'sale_update_time') {
						sale_update_time = parser.getText();
					} else if (text == 'sales') {
						sales = arrayOfSales(parser);
					} else {
						System.debug(LoggingLevel.WARN, 'JSON2Apex consuming unrecognized property: '+text);
						consumeObject(parser);
					}
				}
			}
		}
	}
	
	public class Sellers {

		public Sellers(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						{
							System.debug(LoggingLevel.WARN, 'Sellers consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	
	public static SalesJSON2Apex parse(String json) {
		System.JSONParser parser = System.JSON.createParser(json);
		return new SalesJSON2Apex(parser);
	}
	
	public static void consumeObject(System.JSONParser parser) {
		Integer depth = 0;
		do {
			System.JSONToken curr = parser.getCurrentToken();
			if (curr == System.JSONToken.START_OBJECT || 
				curr == System.JSONToken.START_ARRAY) {
				depth++;
			} else if (curr == System.JSONToken.END_OBJECT ||
				curr == System.JSONToken.END_ARRAY) {
				depth--;
			}
		} while (depth > 0 && parser.nextToken() != null);
	}
	



    private static List<String> arrayOfString(System.JSONParser p) {
        List<String> res = new List<String>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(p.getText());
        }
        return res;
    }



    private static List<Sellers> arrayOfSellers(System.JSONParser p) {
        List<Sellers> res = new List<Sellers>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Sellers(p));
        }
        return res;
    }


    private static List<Sales> arrayOfSales(System.JSONParser p) {
        List<Sales> res = new List<Sales>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Sales(p));
        }
        return res;
    }
    private static List<Buyers_formatted> arrayOfBuyers_formatted(System.JSONParser p) {
        List<Buyers_formatted> res = new List<Buyers_formatted>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Buyers_formatted(p));
        }
        return res;
    }


}