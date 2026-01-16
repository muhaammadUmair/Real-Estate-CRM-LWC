({
    init: function(component, event, helper) {
        console.log('I am in pm');
        helper.getID(component);
        helper.fetchOwnerName(component);
        //helper.getAllEvents(component);
        helper.getStage(component);
        //if (component.get('v.pipelineStage') == 'First Meeting') {
        helper.fetchProperties_Owner(component);
        //}
        helper.getDirectorID(component);

        /* helper.loadTemplates(component);
         helper.getOwner(component);
         helper.getCurrentUser(component);
         helper.getPropertyName(component);*/
    },
    doInit: function(component, event, helper) {
        helper.getStage(component);
    },
    handleimageonClick: function(component, event, helper) {
        var selectedCalendlyName = event.target.dataset.calendly;
        component.set('v.calendlyName', selectedCalendlyName);
        //component.find('calendalyComponent').updateChildCalendaly();
        var index = event.target.dataset.ind;
        var findAll = component.find('Director1');
        component.set('v.directorid', index);

        helper.getUser(component);

    },
    backtoMain: function(component, event, helper) {
        component.set('v.step', "MeetingDetails")
    },
    /*backtoLetter: function(component, event, helper) {
        component.set('v.step', "Letter")
    },*/
    continueToLettersClick: function(component, event, helper) {
        helper.fetchProperties(component);
        var isEmptyError = false;
        if (component.get('v.directorid') == '') {
            isEmptyError = true;
            helper.showToast("Error!", "Director is missing", "error");
            return true;
            
        }
        if (component.get('v.oownerAddress') == '') {
            helper.showToast("Error!", "Owner Address is missing", "error");
            isEmptyError = true;
            return true;
        }
        if (component.get('v.oownerFirstName') == '') {
            helper.showToast("Error!", "Owner First Name is missing", "error");
            isEmptyError = true;
            return true;
        }
        if (component.get('v.oownerLastName') == '') {
            helper.showToast("Error!", "Owner Last Name is missing", "error");
            isEmptyError = true;
            return true;
        }
        if (component.get('v.meetingNotes') == '') {
            helper.showToast("Error!", "Meeting Note is missing", "error");
            isEmptyError = true;
            return true;
        }
        if (component.get('v.startDates') == null || component.get('v.startDates') == '') {
            helper.showToast("Error!", "Start Date is missing", "error");
            isEmptyError = true;
            return true;
        }
        if (component.get('v.endDates') == null || component.get('v.endDates') == '') {
            helper.showToast("Error!", "End Date is missing", "error");
            isEmptyError = true;
            return true;
        }
        if (component.get('v.meetingType') == '') {
            helper.showToast("Error!", "Meeting Type is missing", "error");
            isEmptyError = true;
            return true;
        }
        if (component.get('v.meetingProbability') == '') {
            helper.showToast("Error!", "Meeting Probability is missing", "error");
            isEmptyError = true;
            return true;
        }
        if (component.get('v.meetingStatus') == '') {
            helper.showToast("Error!", "Meeting Status is missing", "error");
            isEmptyError = true;
            return true;
        }
        if (component.get('v.showPhone') == true) {
            if (component.get('v.phone') == '' || component.get('v.phone') == undefined) {
                helper.showToast("Error!", "Phone is missing", "error");
                isEmptyError = true;
                return true;
            }
        }
        if (component.get('v.showAddress') == true) {
            if (component.get('v.meetingAddress') == '') {
                helper.showToast("Error!", "Meeting Address is missing", "error");
                isEmptyError = true;
                return true;
            }
        }
        var propertiesDetail = component.get("v.properties");
        propertiesDetail.forEach(function(ele) {
            if (ele.pid == '') {
                helper.showToast("Error!", "Property is missing", "error");
                isEmptyError = true;
                return true;
            }
            if (ele.estimatedValue == '') {
                helper.showToast("Error!", "Estimated Value is missing", "error");
                isEmptyError = true;
                return true;
            }
            if (ele.feeValue == '') {
                helper.showToast("Error!", "Fee Value is missing", "error");
                isEmptyError = true;
                return true;
            }
        });
        if (component.get("v.recordIds") != null && component.get("v.recordIds") != '') {
            if (component.get('v.check') == true) {
                helper.loadTemplates(component);
                helper.getOwner(component);
                helper.getCurrentUser(component);
                helper.getPropertyName(component);
                helper.getUser(component);
                component.set('v.check', false)
            }
            if (component.get('v.pipelineStage') == 'First Meeting') {
                component.set('v.step', "Summary")
            } else {
                component.set('v.step', "MeetingPropertiesDetails")
            }
        }
        if (!isEmptyError) {
            if (component.get('v.check') == true) {
                helper.loadTemplates(component);
                helper.getOwner(component);
                helper.getCurrentUser(component);
                helper.getPropertyName(component);
                helper.getUser(component);
                component.set('v.check', false)
            }
            if (component.get('v.pipelineStage') == 'First Meeting') {
                component.set('v.step', "Summary")
            } else {
                component.set('v.step', "MeetingPropertiesDetails")
            }

            //component.set('v.step', "Summary")
        } else {
           //helper.showToast("Error!", "Required fields are missing", "error");
        }
        //component.set('v.step', "MeetingPropertiesDetails")
        
        helper.loadTemplates(component);
        helper.getOwner(component);
        helper.getCurrentUser(component);
        helper.getPropertyName(component);
        helper.getUser(component);
        component.set('v.check', false)
        //component.set('v.step', "Summary")
    },
    showHideUnitClick: function(component, event, helper) {
        var ind = event.target.dataset.ind;
        component.set('v.childStep', "Units " + ind);
    },
    showHideRentClick: function(component, event, helper) {
        var ind = event.target.dataset.ind;
        component.set('v.childStep', "Rent " + ind);
    },
    /*showHideRentClick1: function(component, event, helper) {
        var ind = event.target.dataset.ind;
        component.set('v.rentStep', "Rent" + ind);
    },*/
    showHideFinancialClick: function(component, event, helper) {
        var ind = event.target.dataset.ind;
        component.set('v.childStep', "Finacail " + ind);
    },
    continueToFinancialClick: function(component, event, helper) {
        var isEmptyError = false;
        var isRentEmpty = false;

        var propertiesDetail = component.get("v.propertiesDetail");
        propertiesDetail.forEach(function(ele) {
            // Units Check
            var i = 0;
            var checkRent = true;
            ele.rentList.forEach(function(e) {
                //if (i < 3) {
                    i++;
                    if(checkRent){
                        if (e.type_Z == '') {
                            isEmptyError = true;
                            isRentEmpty = true;
                            helper.showToast("Error!", "No."+i+" "+"Unit Type is missing", "error");
                            checkRent = false;
                            return true;
    
                        }
                        if (e.type_Z == 'Other') {
                            if (e.othertype == '') {
                                isEmptyError = true;
                                isRentEmpty = true;
                                checkRent = false;
                                helper.showToast("Error!", "No."+i+" "+"Other Type is missing", "error");
                                return true;
                            }
                        }
                        if (e.Rent == '') {
                            isEmptyError = true;
                            isRentEmpty = true;
                            checkRent = false;
                            helper.showToast("Error!", "No."+i+" "+"Rent is missing", "error");
                                return true;
                        }
                        if (e.source == '') {
                            isEmptyError = true;
                            isRentEmpty = true;
                            checkRent = false;
                            helper.showToast("Error!", "No."+i+" "+"Source is missing", "error");
                                return true;
                        }
                        if (e.source == 'Other') {
                            if (e.othersource == '') {
                                isEmptyError = true;
                                isRentEmpty = true;
                                checkRent = false;
                                helper.showToast("Error!", "No."+i+" "+"Other Source is missing", "error");
                                return true;
                            }
                        }
                        if (e.street == '') {
                            isEmptyError = true;
                            isRentEmpty = true;
                            checkRent = false;
                            helper.showToast("Error!", "No."+i+" "+"Street is missing", "error");
                                return true;
                        }
                        if (e.city == '') {
                            isEmptyError = true;
                            isRentEmpty = true;
                            checkRent = false;
                            helper.showToast("Error!", "No."+i+" "+"City is missing", "error");
                            return true;
                        }
                        if (e.state == '') {
                            isEmptyError = true;
                            isRentEmpty = true;
                            checkRent = false;
                            helper.showToast("Error!", "No."+i+" "+"State is missing", "error");
                            return true;
                        }
                        if (e.country == '') {
                            isEmptyError = true;
                            isRentEmpty = true;
                            checkRent = false;
                            helper.showToast("Error!", "No."+i+" "+"Country is missing", "error");
                            return true;
                        }
                        if (e.zip == '') {
                            isEmptyError = true;
                            isRentEmpty = true;
                            checkRent = false;
                            helper.showToast("Error!", "No."+i+" "+"Zip is missing", "error");
                            return true;
                        }
                        if (e.documentId == '') {
                            isEmptyError = true;
                            isRentEmpty = true;
                            checkRent = false;
                            helper.showToast("Error!", "No."+i+" "+"Attachment is missing", "error");
                            return true;
                        }
                    }

            });
            var i = 0;
            var checkUnit = true;
            ele.unitList.forEach(function(e) {
                i++;
                if(checkUnit && checkRent){
                    if (e.numberUnity == '') {
                        isEmptyError = true;
                    }
                    if (e.type_U == '') {
                        isEmptyError = true;
                        checkUnit = false;
                        helper.showToast("Error!", "No."+i+" "+"Rent Roll Unit Type is missing", "error");
                            return true;
                    }
                    if (e.type_U == 'Other') {
                        if (e.othertype == '') {
                            isEmptyError = true;
                            checkUnit = false;
                            helper.showToast("Error!", "No."+i+" "+"Rent Roll Other Unit Type is missing", "error");
                            return true;
                        }
                    }
                    if (e.currentRent == '') {
                        isEmptyError = true;
                        checkUnit = false;
                        helper.showToast("Error!", "No."+i+" "+"Current Rent is missing", "error");
                            return true;
                    }
                    if (e.marketRent == '') {
                        isEmptyError = true;
                        checkUnit = false;
                        helper.showToast("Error!", "No."+i+" "+"Market Rent is missing", "error");
                            return true;
                    }
                }
                

            });
            
            
            // Financial Check
            /*ele.OtherIncome.forEach(function(e) {
                if (e.amount == '') {
                    isEmptyError = true;
                }
                if (e.category == '') {
                    isEmptyError = true;
                }

            });
            if (ele.TimePeriodforAll == '') {
                isEmptyError = true;
            }
            if (ele.IncomeExpensesNotes == '') {
                isEmptyError = true;
            }
            if (ele.Utilities == '') {
                isEmptyError = true;
            }
            if (ele.Insurance == '') {
                isEmptyError = true;
            }
            if (ele.Landscaping == '') {
                isEmptyError = true;
            }
            if (ele.PestControl == '') {
                isEmptyError = true;
            }
            if (ele.RM == '') {
                isEmptyError = true;
            }
            if (ele.OnSiteMgmt == '') {
                isEmptyError = true;
            }
            if (ele.OffSiteMgmt == '') {
                isEmptyError = true;
            }
            ele.OtherExpense.forEach(function(e) {
                if (e.amount == '') {
                    isEmptyError = true;
                }
                if (e.category == '') {
                    isEmptyError = true;
                }

            });
            if (ele.LoanBalance == '') {
                isEmptyError = true;
            }
            if (ele.Yearlypayment == '') {
                isEmptyError = true;
            }
            if (ele.CurrentTaxes == '') {
                isEmptyError = true;
            }*/

        });
        if (!isEmptyError) {
            component.set('v.step', "Summary");
        } else {
            if (isRentEmpty) {
                //helper.showToast("Error!", "3 Rent Comparables Required", "error");
            } else {
                //helper.showToast("Error!", "Required fields are missing", "error");
            }

        }
        //component.set('v.step', "Summary");
    },
    meetingNoteChange: function(component, event, helper) {
        component.set('v.meetingNotes', component.find('meetingNote').get('v.value'));
    },
    coAgentChange: function(component, event, helper) {
        component.set('v.coAgent', component.find('coAgent').get('v.value'));
    },
    startDateChange: function(component, event, helper) {
        //component.set('v.startDates', component.find('startdate').get('v.value'));
    },
    endDateChange: function(component, event, helper) {
        //component.set('v.endDates', component.find('enddate').get('v.value'));
    },
    phoneChange: function(component, event, helper) {
        component.set('v.phone', component.find('phoneid').get('v.value'));
    },
    meetingTypeChange: function(component, event, helper) {
        component.set('v.meetingType', component.find('meetingtype').get('v.value'));
        if (component.get('v.meetingType') == 'Phone') {
            component.set('v.showPhone', true);
            component.set('v.showAddress', false);
            component.set('v.showWeb', false);
            var action = component.get("c.getPrimaryPhone");
            action.setParams({ ownerId: component.get("v.ownerId") });
            action.setCallback(this, function(response) {
                var state = response.getState();
                if (state === "SUCCESS") {
                    var result = response.getReturnValue();
                    if (result != null && result != '') {
                        component.set('v.phone', result.Phone);
                    }
                } else if (state === "INCOMPLETE") {
                    // do something
                } else if (state === "ERROR") {
                    var errors = response.getError();
                    if (errors) {
                        if (errors[0] && errors[0].message) {
                            console.log("Error message in gs: " +
                                errors[0].message);
                        }
                    } else {
                        console.log("Unknown error");
                    }
                }
            });
            $A.enqueueAction(action);
        } else if (component.get('v.meetingType') == 'In Person') {
            component.set('v.showAddress', true);
            component.set('v.showPhone', false);
            component.set('v.showWeb', false);
        } else {
            component.set('v.showAddress', false);
            component.set('v.showPhone', false);
            component.set('v.showWeb', true);
        }
    },
    meetingProbabilityChange: function(component, event, helper) {
        component.set('v.meetingProbability', component.find('meetingprobability').get('v.value'));
    },
    meetingStatusChange: function(component, event, helper) {
        component.set('v.meetingStatus', component.find('meetingstatus').get('v.value'));
    },
    /*meetingLocationChange: function(component, event, helper) {
        component.set('v.meetingLocation', component.find('meetinglocation').get('v.value'));

        if (component.get('v.meetingType') == 'Phone') {
            component.set('v.showPhone', true);
        } else {
            if (component.get('v.meetingLocation') == 'Phone') {
                component.set('v.showPhone', true);
            } else {
                component.set('v.showPhone', false);
            }
        }
        if (component.get('v.meetingLocation') == 'Google Address') {
            component.set('v.showAddress', true);
        } else {
            component.set('v.showAddress', false);
        }
    },*/
    meetingAddressChange: function(component, event, helper) {
        var inputAddress = component.find("address");
        var fullAddress = inputAddress.get("v.street") + ' ' + inputAddress.get("v.city") + ' ' + inputAddress.get("v.country") + ' ' + inputAddress.get("v.province") + ' ' + inputAddress.get("v.postalCode");
        //console.log('v.meetingAddress', inputAddress.get("v.street") + ' ' + inputAddress.get("v.city") + ' ' + inputAddress.get("v.country") + ' ' + inputAddress.get("v.province") + ' ' + inputAddress.get("v.postalCode"));
        component.set('v.meetingAddress', fullAddress);
        component.set('v.meetingStreet', inputAddress.get("v.street"));
        component.set('v.meetingCity', inputAddress.get("v.city"));
        component.set('v.meetingCountry', inputAddress.get("v.country"));
        component.set('v.meetingProvince', inputAddress.get("v.province"));
        component.set('v.meetingZip', inputAddress.get("v.postalCode"));

    },
    submitInfo: function(component, event, helper) {
        helper.insert(component);
    },
    reschedule: function(component, event, helper) {
        if(component.get('v.isReschedule')){
            var action = component.get("c.rescheduleMeeting");
            action.setParams({
                "directorid": component.get("v.directorid"),
                "startDate": component.get("v.startDates"),
                "endTime": component.get("v.endTime"),
                "opportunityID" : component.get("v.recordId"),
                "endDates" : component.get('v.endDates')
            });
            action.setCallback(this, function (response) {
                var state = response.getState();
                if (state === "SUCCESS") {
                    var compEvents = component.getEvent("componentEventFired");// getting the Instance of event
                    compEvents.setParams({ "message" : "Meeting Event Fired" });// setting the attribute of event
                    compEvents.fire();
                }
            });
            $A.enqueueAction(action);
        }
    },
    backtoUnit: function(component, event, helper) {
        component.set('v.step', "MeetingPropertiesDetails")
    },
    continuetoSubmit: function(component, event, helper) {
        component.set('v.step', "Summary")
    },
    handleChangeMeetingType: function (cmp, event) {
        var selectedOptionValue = event.getParam("value");
        component.set('v.meetingType', selectedOptionValue);
        if (component.get('v.meetingType') == 'Phone') {
            component.set('v.showPhone', true);
            component.set('v.showAddress', false);
        } else if (component.get('v.meetingType') == 'In_Person') {
            component.set('v.showAddress', true);
            component.set('v.showPhone', false);
        } else {
            component.set('v.showAddress', false);
            component.set('v.showPhone', false);
        }
    },
    handleChangeMeetingProbability: function (cmp, event) {
        var selectedOptionValue = event.getParam("value");
        component.set('v.meetingProbability', selectedOptionValue);
    },
    handleChangeMeetingStatus: function (cmp, event) {
        var selectedOptionValue = event.getParam("value");
        component.set('v.meetingStatus', selectedOptionValue);
    }
})