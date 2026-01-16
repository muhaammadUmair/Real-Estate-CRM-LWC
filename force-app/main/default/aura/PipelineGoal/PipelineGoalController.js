({
    init: function(component, event, helper) {
        var now = new Date();
        var start = new Date(now.getFullYear(), 0, 0);
        var diff = now - start;
        var oneDay = 1000 * 60 * 60 * 24;
        var day = Math.floor(diff / oneDay);
        var remainingdays = 366 - day;
        remainingdays = remainingdays / 365;
        component.set('v.dayOfYear', remainingdays);
        component.set('v.today', true);
        component.set('v.week', false);
        component.set('v.month', false);
        component.set('v.year', false);
        helper.fetchPipelineReport(component);

    },
    attemptedcallsgoalChange: function(component, event, helper) {
        component.set('v.attemptedcallsgoal', component.find('attemptedcallsgoaltype').get('v.value'));
        if (component.get('v.loggedcallsgoal') != null && component.get('v.loggedcallsgoal') != '') {
            helper.totalDial(component);
            helper.calculation(component);

        }
    },
    loggedcallsgoalChange: function(component, event, helper) {
        component.set('v.loggedcallsgoal', component.find('loggedcallsgoaltype').get('v.value'));
        if (component.get('v.attemptedcallsgoal') != null && component.get('v.attemptedcallsgoal') != '') {
            helper.totalDial(component);
            helper.calculation(component);
        }
    },
    letterssentgoalChange: function(component, event, helper) {
        component.set('v.letterssentgoal', component.find('letterssentgoaltype').get('v.value'));
    },
    callsmeaningfuldiscussiongoalChange: function(component, event, helper) {
        component.set('v.callsmeaningfuldiscussiongoal', component.find('callsmeaningfuldiscussiongoaltype').get('v.value'));
        helper.calculation(component);
    },
    meaningfuldiscussionproposalgoalChange: function(component, event, helper) {
        component.set('v.meaningfuldiscussionproposalgoal', component.find('meaningfuldiscussionproposalgoaltype').get('v.value'));
        helper.calculation(component);
    },
    proposalslistinggoalChange: function(component, event, helper) {
        component.set('v.proposalslistinggoal', component.find('proposalslistinggoaltype').get('v.value'));
        helper.calculation(component);
    },
    listingsescrowgoalChange: function(component, event, helper) {
        component.set('v.listingsescrowgoal', component.find('listingsescrowgoaltype').get('v.value'));
        helper.calculation(component);
    },
    firstMeetingsProposalGoalChange: function(component, event, helper) {
        component.set('v.firstMeetingsProposalGoal', component.find('firstMeetingsProposalGoaltype').get('v.value'));
        helper.calculation(component);
    },
    escrowclosinggoalChange: function(component, event, helper) {
        component.set('v.escrowclosinggoal', component.find('escrowclosinggoaltype').get('v.value'));
        helper.calculation(component);
        /*if (component.get('v.listingsescrowgoal') != null && component.get('v.listingsescrowgoal') != '' &&
            component.get('v.proposalslistinggoal') != null && component.get('v.proposalslistinggoal') != '' &&
            component.get('v.callsmeaningfuldiscussiongoal') != null && component.get('v.callsmeaningfuldiscussiongoal') != '' &&
            component.get('v.meaningfuldiscussionproposalgoal') != null && component.get('v.meaningfuldiscussionproposalgoal') != '' &&
            component.get('v.totalDialsGoal') != null && component.get('v.totalDialsGoal') != '' &&
            component.get('v.avgnetfeeclosinggoal') != null && component.get('v.avgnetfeeclosinggoal') != '') {
            var a = component.get('v.escrowclosinggoal') / component.get('v.listingsescrowgoal');
            a = a / component.get('v.proposalslistinggoal');
            a = a / component.get('v.meaningfuldiscussionproposalgoal');
            a = a / component.get('v.callsmeaningfuldiscussiongoal');
            a = a * component.get('v.totalDialsGoal');
            var b = component.get('v.avgnetfeeclosinggoal') * a * component.get('v.dayOfYear');
            var c = component.get('v.actualFee') + b;
            component.set('v.expectedIncome', c);
            var d = component.get('v.expectedIncome') / component.get('v.totalDialsGoal');
            component.set('v.dollarPerDialgoal', d);
            var aa = component.get('v.dollarPerDialgoal') * 150;
            component.set('v.projectedIncome', aa);
        }*/
    },
    avgnetfeeclosinggoalChange: function(component, event, helper) {
        component.set('v.avgnetfeeclosinggoal', component.find('avgnetfeeclosinggoaltype').get('v.value'));
        helper.calculation(component);
    },
    backtoMain: function(component, event, helper) {
        component.set('v.goalstep', "PipelineReport")
    },
    handleClickToday: function(component, event, helper) {
        component.set('v.today', true);
        component.set('v.week', false);
        component.set('v.month', false);
        component.set('v.year', false);
        helper.fetchPipelineReport(component);
    },
    handleClickWeek: function(component, event, helper) {
        component.set('v.today', false);
        component.set('v.week', true);
        component.set('v.month', false);
        component.set('v.year', false);
        helper.fetchPipelineReport(component);
    },
    handleClickMonth: function(component, event, helper) {
        component.set('v.today', false);
        component.set('v.week', false);
        component.set('v.month', true);
        component.set('v.year', false);
        helper.fetchPipelineReport(component);
    },
    handleClickYear: function(component, event, helper) {
        component.set('v.today', false);
        component.set('v.week', false);
        component.set('v.month', false);
        component.set('v.year', true);
        helper.fetchPipelineReport(component);
    },




})