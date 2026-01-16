public class JSON2Apex {

	public class Addresses {
		public String city {get;set;} 
		public String line1 {get;set;} 
		public String postal_code {get;set;} 
		public String state_code {get;set;} 

		public Addresses(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'city') {
							city = parser.getText();
						} else if (text == 'line1') {
							line1 = parser.getText();
						} else if (text == 'postal_code') {
							postal_code = parser.getText();
						} else if (text == 'state_code') {
							state_code = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'Addresses consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Jobs_Z {
		public String organization {get;set;} 
		public String title {get;set;} 

		public Jobs_Z(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'organization') {
							organization = parser.getText();
						} else if (text == 'title') {
							title = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'Jobs_Z consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Company {
		public List<Addresses> addresses {get;set;} 
		public List<Emails> emails {get;set;} 
		public Integer employees_total {get;set;} 
		public String id {get;set;} 
		public String location_type {get;set;} 
		public Integer match_score {get;set;} 
		public String name {get;set;} 
		public List<Phones> phones {get;set;} 
		public Integer sales_volume {get;set;} 
		public List<Emails> urls {get;set;} 
		public Integer year_founded {get;set;} 

		public Company(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'addresses') {
							addresses = arrayOfAddresses(parser);
						} else if (text == 'emails') {
							emails = arrayOfEmails(parser);
						} else if (text == 'employees_total') {
							employees_total = parser.getIntegerValue();
						} else if (text == 'id') {
							id = parser.getText();
						} else if (text == 'location_type') {
							location_type = parser.getText();
						} else if (text == 'match_score') {
							match_score = parser.getIntegerValue();
						} else if (text == 'name') {
							name = parser.getText();
						} else if (text == 'phones') {
							phones = arrayOfPhones(parser);
						} else if (text == 'sales_volume') {
							sales_volume = parser.getIntegerValue();
						} else if (text == 'urls') {
							urls = arrayOfEmails(parser);
						} else if (text == 'year_founded') {
							year_founded = parser.getIntegerValue();
						} else {
							System.debug(LoggingLevel.WARN, 'Company consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public List<Contacts> contacts {get;set;} 
	public String property_id {get;set;} 

	public JSON2Apex(JSONParser parser) {
		while (parser.nextToken() != System.JSONToken.END_OBJECT) {
			if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
				String text = parser.getText();
				if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
					if (text == 'contacts') {
						contacts = arrayOfContacts(parser);
					} else if (text == 'property_id') {
						property_id = parser.getText();
					} else {
						System.debug(LoggingLevel.WARN, 'JSON2Apex consuming unrecognized property: '+text);
						consumeObject(parser);
					}
				}
			}
		}
	}
	
	public class Contacts {
		public String contact_type {get;set;} 
		public Boolean is_green_match {get;set;} 
		public Boolean is_signatory {get;set;} 
		public Integer match_score {get;set;} 
		public List<Persons> persons {get;set;} 
		public Company company {get;set;} 

		public Contacts(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'contact_type') {
							contact_type = parser.getText();
						} else if (text == 'is_green_match') {
							is_green_match = parser.getBooleanValue();
						} else if (text == 'is_signatory') {
							is_signatory = parser.getBooleanValue();
						} else if (text == 'match_score') {
							match_score = parser.getIntegerValue();
						} else if (text == 'persons') {
							persons = arrayOfPersons(parser);
						} else if (text == 'company') {
							company = new Company(parser);
						} else {
							System.debug(LoggingLevel.WARN, 'Contacts consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Phones {
		public String number_Z {get;set;} // in json: number

		public Phones(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'number') {
							number_Z = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'Phones consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Persons_Z {
		public List<Emails> addresses {get;set;} 
		public String display {get;set;} 
		public List<Emails> emails {get;set;} 
		public List<Jobs_Z> jobs {get;set;} 
		public List<Phones> phones {get;set;} 
		public List<Emails> urls {get;set;} 

		public Persons_Z(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'addresses') {
							addresses = arrayOfEmails(parser);
						} else if (text == 'display') {
							display = parser.getText();
						} else if (text == 'emails') {
							emails = arrayOfEmails(parser);
						} else if (text == 'jobs') {
							jobs = arrayOfJobs_Z(parser);
						} else if (text == 'phones') {
							phones = arrayOfPhones(parser);
						} else if (text == 'urls') {
							urls = arrayOfEmails(parser);
						} else {
							System.debug(LoggingLevel.WARN, 'Persons_Z consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Company_Z {
		public List<Addresses> addresses {get;set;} 
		public List<Emails> emails {get;set;} 
		public Integer employees_total {get;set;} 
		public String id {get;set;} 
		public String location_type {get;set;} 
		public Integer match_score {get;set;} 
		public String name {get;set;} 
		public List<Emails> phones {get;set;} 
		public Integer sales_volume {get;set;} 
		public List<Emails> urls {get;set;} 
		public Integer year_founded {get;set;} 

		public Company_Z(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'addresses') {
							addresses = arrayOfAddresses(parser);
						} else if (text == 'emails') {
							emails = arrayOfEmails(parser);
						} else if (text == 'employees_total') {
							employees_total = parser.getIntegerValue();
						} else if (text == 'id') {
							id = parser.getText();
						} else if (text == 'location_type') {
							location_type = parser.getText();
						} else if (text == 'match_score') {
							match_score = parser.getIntegerValue();
						} else if (text == 'name') {
							name = parser.getText();
						} else if (text == 'phones') {
							phones = arrayOfEmails(parser);
						} else if (text == 'sales_volume') {
							sales_volume = parser.getIntegerValue();
						} else if (text == 'urls') {
							urls = arrayOfEmails(parser);
						} else if (text == 'year_founded') {
							year_founded = parser.getIntegerValue();
						} else {
							System.debug(LoggingLevel.WARN, 'Company_Z consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Jobs {
		public String title {get;set;} 

		public Jobs(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'title') {
							title = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'Jobs consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Persons_Y {
		public List<Emails> addresses {get;set;} 
		public String display {get;set;} 
		public List<Emails> emails {get;set;} 
		public List<Jobs_Z> jobs {get;set;} 
		public List<Emails> phones {get;set;} 
		public List<Emails> urls {get;set;} 

		public Persons_Y(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'addresses') {
							addresses = arrayOfEmails(parser);
						} else if (text == 'display') {
							display = parser.getText();
						} else if (text == 'emails') {
							emails = arrayOfEmails(parser);
						} else if (text == 'jobs') {
							jobs = arrayOfJobs_Z(parser);
						} else if (text == 'phones') {
							phones = arrayOfEmails(parser);
						} else if (text == 'urls') {
							urls = arrayOfEmails(parser);
						} else {
							System.debug(LoggingLevel.WARN, 'Persons_Y consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Persons {
		public List<Addresses> addresses {get;set;} 
		public String display {get;set;} 
		public List<Emails> emails {get;set;} 
		public List<Jobs> jobs {get;set;} 
		public List<Emails> phones {get;set;} 
		public List<Emails> urls {get;set;} 

		public Persons(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'addresses') {
							addresses = arrayOfAddresses(parser);
						} else if (text == 'display') {
							display = parser.getText();
						} else if (text == 'emails') {
							emails = arrayOfEmails(parser);
						} else if (text == 'jobs') {
							jobs = arrayOfJobs(parser);
						} else if (text == 'phones') {
							phones = arrayOfEmails(parser);
						} else if (text == 'urls') {
							urls = arrayOfEmails(parser);
						} else {
							System.debug(LoggingLevel.WARN, 'Persons consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Emails {

		public Emails(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						{
							System.debug(LoggingLevel.WARN, 'Emails consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	
	public static List<JSON2Apex> parse(String json) {
		System.JSONParser parser = System.JSON.createParser(json);
		return arrayOfJSON2Apex(parser);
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
	









    private static List<Jobs_Z> arrayOfJobs_Z(System.JSONParser p) {
        List<Jobs_Z> res = new List<Jobs_Z>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Jobs_Z(p));
        }
        return res;
    }


    private static List<Phones> arrayOfPhones(System.JSONParser p) {
        List<Phones> res = new List<Phones>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Phones(p));
        }
        return res;
    }



    private static List<Emails> arrayOfEmails(System.JSONParser p) {
        List<Emails> res = new List<Emails>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Emails(p));
        }
        return res;
    }


    private static List<Persons_Z> arrayOfPersons_Z(System.JSONParser p) {
        List<Persons_Z> res = new List<Persons_Z>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Persons_Z(p));
        }
        return res;
    }



    private static List<Persons> arrayOfPersons(System.JSONParser p) {
        List<Persons> res = new List<Persons>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Persons(p));
        }
        return res;
    }


    private static List<Contacts> arrayOfContacts(System.JSONParser p) {
        List<Contacts> res = new List<Contacts>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Contacts(p));
        }
        return res;
    }



    private static List<Jobs> arrayOfJobs(System.JSONParser p) {
        List<Jobs> res = new List<Jobs>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Jobs(p));
        }
        return res;
    }




    private static List<Addresses> arrayOfAddresses(System.JSONParser p) {
        List<Addresses> res = new List<Addresses>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Addresses(p));
        }
        return res;
    }


    private static List<JSON2Apex> arrayOfJSON2Apex(System.JSONParser p) {
        List<JSON2Apex> res = new List<JSON2Apex>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new JSON2Apex(p));
        }
        return res;
    }




    private static List<Persons_Y> arrayOfPersons_Y(System.JSONParser p) {
        List<Persons_Y> res = new List<Persons_Y>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Persons_Y(p));
        }
        return res;
    }




}