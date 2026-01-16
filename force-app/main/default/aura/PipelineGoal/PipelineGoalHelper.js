({
    fetchPipelineReport: function(component) {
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
                            if (ele.Total_Dials__c != null && ele.Total_Dials__c != '') {
                                component.set('v.Total_Dials', ele.Total_Dials__c);
                            } else {
                                component.set('v.Total_Dials', 0);
                            }
                            if (ele.Projected_Income__c != null && ele.Projected_Income__c != '') {
                                component.set('v.Projected_Income', ele.Projected_Income__c);
                            } else {
                                component.set('v.Projected_Income', 0);
                            }
                            if (ele.First_Meetings_Proposal_Goal__c != null && ele.First_Meetings_Proposal_Goal__c != '') {
                                component.set('v.firstMeetingsProposalGoal', ele.First_Meetings_Proposal_Goal__c);
                            } else {
                                component.set('v.firstMeetingsProposalGoal', 0);
                            }
                            if (ele.First_Meetings_Proposal_Summary__c != null && ele.First_Meetings_Proposal_Summary__c != '') {
                                component.set('v.First_Meetings_Proposal_Summary', ele.First_Meetings_Proposal_Summary__c);
                            } else {
                                component.set('v.First_Meetings_Proposal_Summary', 0);
                            }
                            if (ele.Proposals_Listing_Summary__c != null && ele.Proposals_Listing_Summary__c != '') {
                                component.set('v.Proposals_Listing_Summary', ele.Proposals_Listing_Summary__c);
                            } else {
                                component.set('v.Proposals_Listing_Summary', 0);
                            }
                            if (ele.Listings_Escrow_Summary__c != null && ele.Listings_Escrow_Summary__c != '') {
                                component.set('v.Listings_Escrow_Summary__c', ele.Listings_Escrow_Summary__c);
                            } else {
                                component.set('v.Listings_Escrow_Summary__c', 0);
                            }
                            if (ele.Meaningful_Discussion_Proposal_Summary__c != null && ele.Meaningful_Discussion_Proposal_Summary__c != '') {
                                component.set('v.Meaningful_Discussion_Proposal_Summary', ele.Meaningful_Discussion_Proposal_Summary__c);
                            } else {
                                component.set('v.Meaningful_Discussion_Proposal_Summary', 0);
                            }
                            if (ele.Calls_Meaningful_Discussion_Summary__c != null && ele.Calls_Meaningful_Discussion_Summary__c != '') {
                                component.set('v.Calls_Meaningful_Discussion_Summary', ele.Calls_Meaningful_Discussion_Summary__c);
                            } else {
                                component.set('v.Calls_Meaningful_Discussion_Summary', 0);
                            }
                            if (ele.Escrow_Closing_Summary__c != null && ele.Escrow_Closing_Summary__c != '') {
                                component.set('v.Escrow_Closing_Summary', ele.Escrow_Closing_Summary__c);
                            } else {
                                component.set('v.Escrow_Closing_Summary', 0);
                            }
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
                            if (ele.Dollars_per_Dial_Goal__c != null && ele.Dollars_per_Dial_Goal__c != '') {
                                component.set('v.dollarPerDialgoal', ele.Dollars_per_Dial_Goal__c);
                            } else {
                                component.set('v.dollarPerDialgoal', 0);
                            }
                            if (ele.Expected_Income__c != null && ele.Expected_Income__c != '') {
                                component.set('v.expectedIncome', ele.Expected_Income__c);
                            } else {
                                component.set('v.expectedIncome', 0);
                            }
                            if (ele.Total_Dials_Goal__c != null && ele.Total_Dials_Goal__c != '') {
                                component.set('v.totalDialsGoal', ele.Total_Dials_Goal__c);
                            } else {
                                component.set('v.totalDialsGoal', 0);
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
    calculation: function(component) {
        if (component.get('v.listingsescrowgoal') != null && component.get('v.listingsescrowgoal') != '' &&
            component.get('v.escrowclosinggoal') != null && component.get('v.escrowclosinggoal') != '' &&
            component.get('v.meaningfuldiscussionproposalgoal') != null && component.get('v.meaningfuldiscussionproposalgoal') != '' &&
            component.get('v.proposalslistinggoal') != null && component.get('v.proposalslistinggoal') != '' &&
            component.get('v.totalDialsGoal') != null && component.get('v.totalDialsGoal') != '' &&
            component.get('v.avgnetfeeclosinggoal') != null && component.get('v.avgnetfeeclosinggoal') != '' &&
            component.get('v.callsmeaningfuldiscussiongoal') != null && component.get('v.callsmeaningfuldiscussiongoal') != '' &&
            component.get('v.firstMeetingsProposalGoal') != null && component.get('v.firstMeetingsProposalGoal') != '') {
            var a = component.get('v.totalDialsGoal') / component.get('v.callsmeaningfuldiscussiongoal');
            a = a / component.get('v.meaningfuldiscussionproposalgoal');
            a = a / component.get('v.firstMeetingsProposalGoal');
            a = a / component.get('v.proposalslistinggoal');
            a = a / component.get('v.listingsescrowgoal');
            a = a / component.get('v.escrowclosinggoal');
            var b = parseInt(component.get('v.avgnetfeeclosinggoal')) * a;

            component.set('v.expectedIncome', b);
            var d = component.get('v.expectedIncome') / component.get('v.totalDialsGoal');
            component.set('v.dollarPerDialgoal', d);
            if (component.get('v.Total_Dials') != null) {
                var Projected_Income = component.get('v.Total_Dials') * component.get('v.dollarPerDialgoal');
                component.set('v.Projected_Income', Projected_Income);
            }
            var Years_Projected_Income;
            Years_Projected_Income = component.get('v.expectedIncome') * component.get('v.dayOfYear');
            var c;
            if (component.get('v.actualFee') != null && component.get('v.actualFee') != undefined) {
                c = component.get('v.actualFee') + Years_Projected_Income;
            } else {
                c = Years_Projected_Income + 0;
            }
            component.set('v.Years_Projected_Income', c);
            var e = component.get('v.totalDialsGoal') / 260;
            e = Math.round(e / component.get('v.callsmeaningfuldiscussiongoal'));
            component.set('v.Calls_Meaningful_Discussion_Summary', e);
            e = Math.round(e / component.get('v.meaningfuldiscussionproposalgoal'));
            component.set('v.Meaningful_Discussion_Proposal_Summary', e);
            e = Math.round(e / component.get('v.firstMeetingsProposalGoal'));
            component.set('v.First_Meetings_Proposal_Summary', e);
            e = e / component.get('v.proposalslistinggoal');
            component.set('v.Proposals_Listing_Summary', e);
            e = e / component.get('v.listingsescrowgoal');
            component.set('v.Listings_Escrow_Summary', e);
            e = e / component.get('v.escrowclosinggoal');
            component.set('v.Escrow_Closing_Summary', e);
            //var aa = component.get('v.dollarPerDialgoal') * 150;
            //component.set('v.projectedIncome', aa);
        }
    },
    totalDial: function(component) {
        var totalDial = 0;
        var a = component.get('v.loggedcallsgoal');
        var b = component.get('v.attemptedcallsgoal');
        totalDial = (parseInt(a) + parseInt(b)) * 260;
        component.set('v.Total_Dials_Per_Selected', (parseInt(a) + parseInt(b)));
        /*if (component.get('v.today')) {
            totalDial = totalDial / 1;
        } else if (component.get('v.week')) {
            totalDial = totalDial / 5;
        } else if (component.get('v.month')) {
            totalDial = totalDial / 21.66;
        } else if (component.get('v.year')) {
            totalDial = totalDial / 260;
        }*/
        component.set('v.totalDialsGoal', totalDial);
    }
})