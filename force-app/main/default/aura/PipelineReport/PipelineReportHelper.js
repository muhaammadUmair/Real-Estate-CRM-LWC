({
    fetchPipelineReport: function(component) {
        var action = component.get("c.getPipelineReport");
        action.setParams({});
        action.setCallback(this, function(response) {
            var state = response.getState();
            var result = [];
            if (state === "SUCCESS") {
                var result1 = response.getReturnValue();
                result1.forEach(function(res) {
                    if (component.get('v.today') && res.frequency__c == 'Daily') {
                        result = res;
                        component.set('v.selectedRecord', res.Id);
                    } else if (component.get('v.week') && res.frequency__c == 'Weekly') {
                        result = res;
                        component.set('v.selectedRecord', res.Id);
                    } else if (component.get('v.month') && res.frequency__c == 'Monthly') {
                        result = res;
                        component.set('v.selectedRecord', res.Id);
                    } else if (component.get('v.year') && res.frequency__c == 'Yearly') {
                        result = res;
                        component.set('v.selectedRecord', res.Id);
                    }
                });
                //results.forEach(function(result) {    
                if (result.Active_Listings__c != null && result.Active_Listings__c != '') {
                    component.set('v.activelisting', result.Active_Listings__c);
                }
                if (result.Attempted_Calls__c != null && result.Attempted_Calls__c != '') {
                    component.set('v.attemptedcalls', result.Attempted_Calls__c);
                }
                if (result.Attempted_Calls_Goal__c != null && result.Attempted_Calls_Goal__c != '') {
                    component.set('v.attemptedcallsgoal', result.Attempted_Calls_Goal__c);
                }
                if (result.Avg_Net_Fee_Closing_Goal__c != null && result.Avg_Net_Fee_Closing_Goal__c != '') {
                    component.set('v.avgnetfeeclosinggoal', result.Avg_Net_Fee_Closing_Goal__c);
                }
                if (result.Avg_Net_Fee_Closing_Historical__c != null && result.Avg_Net_Fee_Closing_Historical__c != '') {
                    component.set('v.avgnetfeeclosinghistorical', result.Avg_Net_Fee_Closing_Historical__c);
                }
                if (result.Calls_Meaningful_Discussion_Goal__c != null && result.Calls_Meaningful_Discussion_Goal__c != '') {
                    component.set('v.callsmeaningfuldiscussiongoal', result.Calls_Meaningful_Discussion_Goal__c);
                }
                if (result.Calls_Meaningful_Discussion_Historical__c != null && result.Calls_Meaningful_Discussion_Historical__c != '') {
                    component.set('v.callsmeaningfuldiscussionhistorical', result.Calls_Meaningful_Discussion_Historical__c);
                }
                if (result.Dollars_per_Dial__c != null && result.Dollars_per_Dial__c != '') {
                    component.set('v.dollarsperdial', result.Dollars_per_Dial__c);
                }
                if (result.Dollars_per_Dial_Goal__c != null && result.Dollars_per_Dial_Goal__c != '') {
                    component.set('v.dollarsperdialgoal', result.Dollars_per_Dial_Goal__c);
                }
                if (result.Escrow_Closing_Goal__c != null && result.Escrow_Closing_Goal__c != '') {
                    component.set('v.escrowclosinggoal', result.Escrow_Closing_Goal__c);
                }
                if (result.Escrow_Closing_Historical__c != null && result.Escrow_Closing_Historical__c != '') {
                    component.set('v.escrowclosinggoalhistorical', result.Escrow_Closing_Historical__c);
                }
                if (result.Expected_Income__c != null && result.Expected_Income__c != '') {
                    component.set('v.expected_income', result.Expected_Income__c);
                }
                if (result.First_Meetings_Complete__c != null && result.First_Meetings_Complete__c != '') {
                    component.set('v.firstmeetingcompelete', result.First_Meetings_Complete__c);
                }
                if (result.First_Meetings_Scheduled__c != null && result.First_Meetings_Scheduled__c != '') {
                    component.set('v.firstmeetingscheduled', result.First_Meetings_Scheduled__c);
                }
                if (result.In_Escrow__c != null && result.In_Escrow__c != '') {
                    component.set('v.inescrow', result.In_Escrow__c);
                }
                if (result.Letters_Sent__c != null && result.Letters_Sent__c != '') {
                    component.set('v.lettersent', result.Letters_Sent__c);
                }
                if (result.Letters_Sent_Goal__c != null && result.Letters_Sent_Goal__c != '') {
                    component.set('v.letterssentgoal', result.Letters_Sent_Goal__c);
                }
                if (result.Listings_Escrow_Goal__c != null && result.Listings_Escrow_Goal__c != '') {
                    component.set('v.listingsescrowgoal', result.Listings_Escrow_Goal__c);
                }
                if (result.Listings_Escrow_Historical__c != null && result.Listings_Escrow_Historical__c != '') {
                    component.set('v.listingsescrowhistorical', result.Listings_Escrow_Historical__c);
                }
                if (result.Logged_Calls__c != null && result.Logged_Calls__c != '') {
                    component.set('v.loggedcalls', result.Logged_Calls__c);
                }
                if (result.Logged_Calls_Goal__c != null && result.Logged_Calls_Goal__c != '') {
                    component.set('v.loggedcallsgoal', result.Logged_Calls_Goal__c);
                }
                if (result.Meaningful_Discussion__c != null && result.Meaningful_Discussion__c != '') {
                    component.set('v.meaningfuldiscussion', result.Meaningful_Discussion__c);
                }
                if (result.Meaningful_Discussion_Proposal_Goal__c != null && result.Meaningful_Discussion_Proposal_Goal__c != '') {
                    component.set('v.meaningfuldiscussionproposalgoal', result.Meaningful_Discussion_Proposal_Goal__c);
                }
                if (result.Meaningful_Discussion_Proposal_Historica__c != null && result.Meaningful_Discussion_Proposal_Historica__c != '') {
                    component.set('v.meaningfuldiscussionproposalhistorical', result.Meaningful_Discussion_Proposal_Historica__c);
                }
                if (result.Non_Contingent__c != null && result.Non_Contingent__c != '') {
                    component.set('v.noncontingent', result.Non_Contingent__c);
                }
                if (result.Projected_Income__c != null && result.Projected_Income__c != '') {
                    component.set('v.projectedincome', result.Projected_Income__c);
                }
                if (result.Proposals_Presented__c != null && result.Proposals_Presented__c != '') {
                    component.set('v.proposalpresented', result.Proposals_Presented__c);
                }
                if (result.Proposals_Scheduled__c != null && result.Proposals_Scheduled__c != '') {
                    component.set('v.proposalscheduled', result.Proposals_Scheduled__c);
                }
                if (result.Proposals_Listing_Goal__c != null && result.Proposals_Listing_Goal__c != '') {
                    component.set('v.proposalslistinggoal', result.Proposals_Listing_Goal__c);
                }
                if (result.Proposals_Listing_Historical__c != null && result.Proposals_Listing_Historical__c != '') {
                    component.set('v.proposalslistinghistorical', result.Proposals_Listing_Historical__c);
                }
                if (result.Total_Dials_Goal__c != null && result.Total_Dials_Goal__c != '') {
                    component.set('v.totaldialsgoal', result.Total_Dials_Goal__c);
                }
                if (result.YTD_Income__c != null && result.YTD_Income__c != '') {
                    component.set('v.ytdincome', result.YTD_Income__c);
                }
                //});
            } else if (state === "INCOMPLETE") {
                // do something
            } else if (state === "ERROR") {
                var errors = response.getError();
                if (errors) {
                    if (errors[0] && errors[0].message) {
                        console.log("Error message: " +
                            errors[0].message);
                    }
                } else {
                    console.log("Unknown error");
                }
            }
        });
        $A.enqueueAction(action);
    },
    fetchPipelineGoal: function(component) {
        var action = component.get("c.getId");
        action.setParams({});
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                result.forEach(function(ele) {
                    if (component.get('v.today')) {
                        if (ele.frequency__c == 'Daily') {
                            component.set('v.recordId', ele.Id);
                            if (ele.Attempted_Calls_Goal__c != null && ele.Attempted_Calls_Goal__c != '') {
                                component.set('v.attemptedcallsgoal', ele.Attempted_Calls_Goal__c);
                            } else {
                                component.set('v.attemptedcallsgoal', 0);
                            }
                            if (ele.Avg_Net_Fee_Closing_Goal__c != null && ele.Avg_Net_Fee_Closing_Goal__c != '') {
                                component.set('v.avgnetfeeclosinggoal', ele.Avg_Net_Fee_Closing_Goal__c);
                            } else {
                                component.set('v.avgnetfeeclosinggoal', 0);
                            }
                            if (ele.Calls_Meaningful_Discussion_Goal__c != null && ele.Calls_Meaningful_Discussion_Goal__c != '') {
                                component.set('v.callsmeaningfuldiscussiongoal', ele.Calls_Meaningful_Discussion_Goal__c);
                            } else {
                                component.set('v.callsmeaningfuldiscussiongoal', 0);
                            }
                            if (ele.Logged_Calls_Goal__c != null && ele.Logged_Calls_Goal__c != '') {
                                component.set('v.loggedcallsgoal', ele.Logged_Calls_Goal__c);
                            } else {
                                component.set('v.loggedcallsgoal', 0);
                            }
                            if (ele.Letters_Sent_Goal__c != null && ele.Letters_Sent_Goal__c != '') {
                                component.set('v.letterssentgoal', ele.Letters_Sent_Goal__c);
                            } else {
                                component.set('v.letterssentgoal', 0);
                            }
                            if (ele.Proposals_Listing_Goal__c != null && ele.Proposals_Listing_Goal__c != '') {
                                component.set('v.proposalslistinggoal', ele.Proposals_Listing_Goal__c);
                            } else {
                                component.set('v.proposalslistinggoal', 0);
                            }
                            if (ele.Listings_Escrow_Goal__c != null && ele.Listings_Escrow_Goal__c != '') {
                                component.set('v.listingsescrowgoal', ele.Listings_Escrow_Goal__c);
                            } else {
                                component.set('v.listingsescrowgoal', 0);
                            }
                            if (ele.Escrow_Closing_Goal__c != null && ele.Escrow_Closing_Goal__c != '') {
                                component.set('v.escrowclosinggoal', ele.Escrow_Closing_Goal__c);
                            } else {
                                component.set('v.escrowclosinggoal', 0);
                            }
                            if (ele.Meaningful_Discussion_Proposal_Goal__c != null && ele.Meaningful_Discussion_Proposal_Goal__c != '') {
                                component.set('v.meaningfuldiscussionproposalgoal', ele.Meaningful_Discussion_Proposal_Goal__c);
                            } else {
                                component.set('v.meaningfuldiscussionproposalgoal', 0);
                            }
                        }
                    } else if (component.get('v.week')) {
                        if (ele.frequency__c == 'Weekly') {
                            component.set('v.recordId', ele.Id);
                            if (ele.Attempted_Calls_Goal__c != null && ele.Attempted_Calls_Goal__c != '') {
                                component.set('v.attemptedcallsgoal', ele.Attempted_Calls_Goal__c);
                            } else {
                                component.set('v.attemptedcallsgoal', 0);
                            }
                            if (ele.Avg_Net_Fee_Closing_Goal__c != null && ele.Avg_Net_Fee_Closing_Goal__c != '') {
                                component.set('v.avgnetfeeclosinggoal', ele.Avg_Net_Fee_Closing_Goal__c);
                            } else {
                                component.set('v.avgnetfeeclosinggoal', 0);
                            }
                            if (ele.Calls_Meaningful_Discussion_Goal__c != null && ele.Calls_Meaningful_Discussion_Goal__c != '') {
                                component.set('v.callsmeaningfuldiscussiongoal', ele.Calls_Meaningful_Discussion_Goal__c);
                            } else {
                                component.set('v.callsmeaningfuldiscussiongoal', 0);
                            }
                            if (ele.Logged_Calls_Goal__c != null && ele.Logged_Calls_Goal__c != '') {
                                component.set('v.loggedcallsgoal', ele.Logged_Calls_Goal__c);
                            } else {
                                component.set('v.loggedcallsgoal', 0);
                            }
                            if (ele.Letters_Sent_Goal__c != null && ele.Letters_Sent_Goal__c != '') {
                                component.set('v.letterssentgoal', ele.Letters_Sent_Goal__c);
                            } else {
                                component.set('v.letterssentgoal', 0);
                            }
                            if (ele.Proposals_Listing_Goal__c != null && ele.Proposals_Listing_Goal__c != '') {
                                component.set('v.proposalslistinggoal', ele.Proposals_Listing_Goal__c);
                            } else {
                                component.set('v.proposalslistinggoal', 0);
                            }
                            if (ele.Listings_Escrow_Goal__c != null && ele.Listings_Escrow_Goal__c != '') {
                                component.set('v.listingsescrowgoal', ele.Listings_Escrow_Goal__c);
                            } else {
                                component.set('v.listingsescrowgoal', 0);
                            }
                            if (ele.Escrow_Closing_Goal__c != null && ele.Escrow_Closing_Goal__c != '') {
                                component.set('v.escrowclosinggoal', ele.Escrow_Closing_Goal__c);
                            } else {
                                component.set('v.escrowclosinggoal', 0);
                            }
                            if (ele.Meaningful_Discussion_Proposal_Goal__c != null && ele.Meaningful_Discussion_Proposal_Goal__c != '') {
                                component.set('v.meaningfuldiscussionproposalgoal', ele.Meaningful_Discussion_Proposal_Goal__c);
                            } else {
                                component.set('v.meaningfuldiscussionproposalgoal', 0);
                            }
                        }
                    } else if (component.get('v.month')) {
                        if (ele.frequency__c == 'Monthly') {
                            component.set('v.recordId', ele.Id);
                            if (ele.Attempted_Calls_Goal__c != null && ele.Attempted_Calls_Goal__c != '') {
                                component.set('v.attemptedcallsgoal', ele.Attempted_Calls_Goal__c);
                            } else {
                                component.set('v.attemptedcallsgoal', 0);
                            }
                            if (ele.Avg_Net_Fee_Closing_Goal__c != null && ele.Avg_Net_Fee_Closing_Goal__c != '') {
                                component.set('v.avgnetfeeclosinggoal', ele.Avg_Net_Fee_Closing_Goal__c);
                            } else {
                                component.set('v.avgnetfeeclosinggoal', 0);
                            }
                            if (ele.Calls_Meaningful_Discussion_Goal__c != null && ele.Calls_Meaningful_Discussion_Goal__c != '') {
                                component.set('v.callsmeaningfuldiscussiongoal', ele.Calls_Meaningful_Discussion_Goal__c);
                            } else {
                                component.set('v.callsmeaningfuldiscussiongoal', 0);
                            }
                            if (ele.Logged_Calls_Goal__c != null && ele.Logged_Calls_Goal__c != '') {
                                component.set('v.loggedcallsgoal', ele.Logged_Calls_Goal__c);
                            } else {
                                component.set('v.loggedcallsgoal', 0);
                            }
                            if (ele.Letters_Sent_Goal__c != null && ele.Letters_Sent_Goal__c != '') {
                                component.set('v.letterssentgoal', ele.Letters_Sent_Goal__c);
                            } else {
                                component.set('v.letterssentgoal', 0);
                            }
                            if (ele.Proposals_Listing_Goal__c != null && ele.Proposals_Listing_Goal__c != '') {
                                component.set('v.proposalslistinggoal', ele.Proposals_Listing_Goal__c);
                            } else {
                                component.set('v.proposalslistinggoal', 0);
                            }
                            if (ele.Listings_Escrow_Goal__c != null && ele.Listings_Escrow_Goal__c != '') {
                                component.set('v.listingsescrowgoal', ele.Listings_Escrow_Goal__c);
                            } else {
                                component.set('v.listingsescrowgoal', 0);
                            }
                            if (ele.Escrow_Closing_Goal__c != null && ele.Escrow_Closing_Goal__c != '') {
                                component.set('v.escrowclosinggoal', ele.Escrow_Closing_Goal__c);
                            } else {
                                component.set('v.escrowclosinggoal', 0);
                            }
                            if (ele.Meaningful_Discussion_Proposal_Goal__c != null && ele.Meaningful_Discussion_Proposal_Goal__c != '') {
                                component.set('v.meaningfuldiscussionproposalgoal', ele.Meaningful_Discussion_Proposal_Goal__c);
                            } else {
                                component.set('v.meaningfuldiscussionproposalgoal', 0);
                            }
                        }
                    } else if (component.get('v.year')) {
                        if (ele.frequency__c == 'Yearly') {
                            component.set('v.recordId', ele.Id);
                            if (ele.Attempted_Calls_Goal__c != null && ele.Attempted_Calls_Goal__c != '') {
                                component.set('v.attemptedcallsgoal', ele.Attempted_Calls_Goal__c);
                            } else {
                                component.set('v.attemptedcallsgoal', 0);
                            }
                            if (ele.Avg_Net_Fee_Closing_Goal__c != null && ele.Avg_Net_Fee_Closing_Goal__c != '') {
                                component.set('v.avgnetfeeclosinggoal', ele.Avg_Net_Fee_Closing_Goal__c);
                            } else {
                                component.set('v.avgnetfeeclosinggoal', 0);
                            }
                            if (ele.Calls_Meaningful_Discussion_Goal__c != null && ele.Calls_Meaningful_Discussion_Goal__c != '') {
                                component.set('v.callsmeaningfuldiscussiongoal', ele.Calls_Meaningful_Discussion_Goal__c);
                            } else {
                                component.set('v.callsmeaningfuldiscussiongoal', 0);
                            }
                            if (ele.Logged_Calls_Goal__c != null && ele.Logged_Calls_Goal__c != '') {
                                component.set('v.loggedcallsgoal', ele.Logged_Calls_Goal__c);
                            } else {
                                component.set('v.loggedcallsgoal', 0);
                            }
                            if (ele.Letters_Sent_Goal__c != null && ele.Letters_Sent_Goal__c != '') {
                                component.set('v.letterssentgoal', ele.Letters_Sent_Goal__c);
                            } else {
                                component.set('v.letterssentgoal', 0);
                            }
                            if (ele.Proposals_Listing_Goal__c != null && ele.Proposals_Listing_Goal__c != '') {
                                component.set('v.proposalslistinggoal', ele.Proposals_Listing_Goal__c);
                            } else {
                                component.set('v.proposalslistinggoal', 0);
                            }
                            if (ele.Listings_Escrow_Goal__c != null && ele.Listings_Escrow_Goal__c != '') {
                                component.set('v.listingsescrowgoal', ele.Listings_Escrow_Goal__c);
                            } else {
                                component.set('v.listingsescrowgoal', 0);
                            }
                            if (ele.Escrow_Closing_Goal__c != null && ele.Escrow_Closing_Goal__c != '') {
                                component.set('v.escrowclosinggoal', ele.Escrow_Closing_Goal__c);
                            } else {
                                component.set('v.escrowclosinggoal', 0);
                            }
                            if (ele.Meaningful_Discussion_Proposal_Goal__c != null && ele.Meaningful_Discussion_Proposal_Goal__c != '') {
                                component.set('v.meaningfuldiscussionproposalgoal', ele.Meaningful_Discussion_Proposal_Goal__c);
                            } else {
                                component.set('v.meaningfuldiscussionproposalgoal', 0);
                            }
                        }
                    }
                })
            } else if (state === "INCOMPLETE") {
                // do something
            } else if (state === "ERROR") {
                var errors = response.getError();
                if (errors) {
                    if (errors[0] && errors[0].message) {
                        console.log("Error message: " +
                            errors[0].message);
                    }
                } else {
                    console.log("Unknown error");
                }
            }
        });
        $A.enqueueAction(action);
    },
    fetchActualFee: function(component) {
        var action = component.get("c.getActualFee");
        action.setParams({});
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                component.set('v.actualFee', result);
            } else if (state === "INCOMPLETE") {
                // do something
            } else if (state === "ERROR") {
                var errors = response.getError();
                if (errors) {
                    if (errors[0] && errors[0].message) {
                        console.log("Error message: " +
                            errors[0].message);
                    }
                } else {
                    console.log("Unknown error");
                }
            }
        });
        $A.enqueueAction(action);
    },
})