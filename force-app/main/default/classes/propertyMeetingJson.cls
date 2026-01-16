public class propertyMeetingJson{
	public String Id {get;set;} 
	public String Name {get;set;} 
	//public Integer Title_Number_of_Units__c {get;set;} 
	public List<UnitList> unitList {get;set;} 
	public List<RentList> rentList {get;set;} 
	public List<OtherIncome> OtherIncome {get;set;} 
    public List<OtherExpense> OtherExpense {get;set;} 
	public String TimePeriodforAll {get;set;} 
	public String IncomeExpensesNotes {get;set;} 
	public String Utilities {get;set;} 
	public String Insurance {get;set;} 
	public String Landscaping {get;set;} 
	public String PestControl {get;set;} 
	public String RM {get;set;} 
	public String OnSiteMgmt {get;set;} 
	public String OffSiteMgmt {get;set;} 
	public String LoanBalance {get;set;} 
	public String Yearlypayment {get;set;} 
	public String CurrentTaxes {get;set;}
	public String uniqueId {get;set;} 
	public String pid {get;set;} 
	public String incomeExpensesId {get;set;} 
	

	public propertyMeetingJson(JSONParser parser) {
		while (parser.nextToken() != System.JSONToken.END_OBJECT) {
			if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
				String text = parser.getText();
				if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
					if (text == 'Id') {Id = parser.getText();
					} else if (text == 'Name') {Name = parser.getText();
					} else if (text == 'Title_Number_of_Units__c') {
						//Title_Number_of_Units__c = parser.getIntegerValue();
					} else if (text == 'unitList') {unitList = arrayOfUnitList(parser);
					} else if (text == 'rentList') {rentList = arrayOfRentList(parser);
					} else if (text == 'OtherIncome') {OtherIncome = arrayOfOtherIncome(parser);
					} else if (text == 'OtherExpense') {OtherExpense = arrayOfOtherExpense(parser);
					} else if (text == 'TimePeriodforAll') {TimePeriodforAll = parser.getText();
					} else if (text == 'IncomeExpensesNotes') {IncomeExpensesNotes = parser.getText();
					} else if (text == 'Utilities') {Utilities = parser.getText();
					} else if (text == 'Insurance') {Insurance = parser.getText();
					} else if (text == 'Landscaping') {Landscaping = parser.getText();
					} else if (text == 'PestControl') {PestControl = parser.getText();
					} else if (text == 'RM') {RM = parser.getText();
					} else if (text == 'OnSiteMgmt') {OnSiteMgmt = parser.getText();
					} else if (text == 'OffSiteMgmt') {OffSiteMgmt = parser.getText();
					} else if (text == 'LoanBalance') {LoanBalance = parser.getText();
					} else if (text == 'Yearlypayment') {Yearlypayment = parser.getText();
					} else if (text == 'CurrentTaxes') {CurrentTaxes = parser.getText();
					} else if (text == 'uniqueId') {uniqueId = parser.getText();
					} else if (text == 'pid') {pid = parser.getText();
					} else if (text == 'incomeExpensesId') {incomeExpensesId = parser.getText();
					} else {
						System.debug(LoggingLevel.WARN, 'JSON2Apex consuming unrecognized property: '+text);
						consumeObject(parser);
					}
				}
			}
		}
	}
	
	public class RentList {
		public String rentId {get;set;} 
		public Integer numberRent {get;set;} 
		public String type_Z {get;set;} // in json: type
		public String othertype {get;set;} 
		public String Rent {get;set;} 
		public String source {get;set;} 
		public String othersource {get;set;} 
		public String address {get;set;} 
		public String street {get;set;} 
		public String city {get;set;} 
		public String state {get;set;} 
		public String country {get;set;} 
		public String zip {get;set;}
        public String documentId {get;set;}
		public String uniqueId {get;set;}
        

		public RentList(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'numberRent') {numberRent = parser.getIntegerValue();
						} else if (text == 'type_Z') {type_Z = parser.getText();
						} else if (text == 'othertype') {othertype = parser.getText();
						} else if (text == 'Rent') {Rent = parser.getText();
						} else if (text == 'source') {source = parser.getText();
						} else if (text == 'othersource') {othersource = parser.getText();
						} else if (text == 'address') {address = parser.getText();
						} else if (text == 'street') {street = parser.getText();
						} else if (text == 'city') {city = parser.getText();
						} else if (text == 'state') {state = parser.getText();
						} else if (text == 'country') {country = parser.getText();
						} else if (text == 'documentId') {documentId = parser.getText();
						}else if (text == 'zip') {zip = parser.getText();
						}else if (text == 'uniqueId') {uniqueId = parser.getText();
						}else if (text == 'rentId') {rentId = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'RentList consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class UnitList {
		public String unitId {get;set;} 
		public Integer numberUnity {get;set;} 
		public String type_U {get;set;} // in json: type
		public String othertype {get;set;} 
		public String currentRent {get;set;} 
		public String squareFootage {get;set;} 
		public String status {get;set;} 
		public String condition {get;set;} 
		public String moveInDate {get;set;} 
		public String marketRent {get;set;} 
		public Boolean isShowFields {get;set;} 

		public UnitList(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'numberUnity') {numberUnity = parser.getIntegerValue();} 
                        else if (text == 'type_U') {type_U = parser.getText();} 
                        else if (text == 'othertype') {othertype = parser.getText();} 
                        else if (text == 'currentRent') {currentRent = parser.getText();} 
                        else if (text == 'squareFootage') {squareFootage = parser.getText();} 
                        else if (text == 'status') {status = parser.getText();} 
                        else if (text == 'condition') {condition = parser.getText();} 
                        else if (text == 'moveInDate') {moveInDate = parser.getText();} 
                        else if (text == 'marketRent') {marketRent = parser.getText();} 
                        else if (text == 'isShowFields') {isShowFields = parser.getBooleanValue();
						}else if (text == 'unitId') {isShowFields = parser.getBooleanValue();
						} else {
							System.debug(LoggingLevel.WARN, 'UnitList consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class OtherIncome {
		public String amount {get;set;} 
		public String category {get;set;} 
		public String otherincomeId {get;set;} 
		
		public OtherIncome(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {if (text == 'amount') {amount = parser.getText();} else if (text == 'category') {category = parser.getText();} else if (text == 'otherincomeId') {otherincomeId = parser.getText();}else {
							System.debug(LoggingLevel.WARN, 'OtherIncome consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
     public class OtherExpense {
		public String amount {get;set;} 
		public String category {get;set;} 
		public String otherExpenseId {get;set;} 
		
		public OtherExpense(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {String text = parser.getText();if (parser.nextToken() != System.JSONToken.VALUE_NULL) {if (text == 'amount') {amount = parser.getText();} else if (text == 'category') {category = parser.getText();} else if (text == 'otherExpenseId') {otherExpenseId = parser.getText();} else {System.debug(LoggingLevel.WARN, 'OtherIncome consuming unrecognized property: '+text);consumeObject(parser);
						}
					}
				}
			}
		}
	}
	public static propertyMeetingJson parse(String json) {
		System.JSONParser parser = System.JSON.createParser(json);
		return new propertyMeetingJson(parser);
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
	




    private static List<UnitList> arrayOfUnitList(System.JSONParser p) {List<UnitList> res = new List<UnitList>();if (p.getCurrentToken() == null) p.nextToken();while (p.nextToken() != System.JSONToken.END_ARRAY) {res.add(new UnitList(p));}return res;
    }


    private static List<RentList> arrayOfRentList(System.JSONParser p) {List<RentList> res = new List<RentList>();if (p.getCurrentToken() == null) p.nextToken();while (p.nextToken() != System.JSONToken.END_ARRAY) {res.add(new RentList(p));}return res;
    }



    private static List<OtherIncome> arrayOfOtherIncome(System.JSONParser p) {List<OtherIncome> res = new List<OtherIncome>();if (p.getCurrentToken() == null) p.nextToken();while (p.nextToken() != System.JSONToken.END_ARRAY) {res.add(new OtherIncome(p));}return res;
    }
    private static List<OtherExpense> arrayOfOtherExpense(System.JSONParser p) {List<OtherExpense> res = new List<OtherExpense>();if (p.getCurrentToken() == null) p.nextToken();while (p.nextToken() != System.JSONToken.END_ARRAY) {res.add(new OtherExpense(p));}return res;
    }




}