({
    init: function(component, event, helper) {
        component.set('v.today', true);
        component.set('v.week', false);
        component.set('v.month', false);
        component.set('v.year', false);
        helper.fetchPipelineGoal(component);
        helper.fetchPipelineReport(component);
        helper.fetchActualFee(component);
    },
    handleSelectRecordClick: function(component, event, helper) {
        console.log(event.currentTarget.value);
    },
    handleClick: function(component, event, helper) {
        component.set('v.step', "PipelineGoal")
    },
    handleClickToday: function(component, event, helper) {
        component.set('v.today', true);
        component.set('v.week', false);
        component.set('v.month', false);
        component.set('v.year', false);
        component.set('v.checkButton', 'Daily');
        helper.fetchPipelineReport(component);
    },
    handleClickWeek: function(component, event, helper) {
        component.set('v.today', false);
        component.set('v.week', true);
        component.set('v.month', false);
        component.set('v.year', false);
        component.set('v.checkButton', 'WEEK');
        helper.fetchPipelineReport(component);
    },
    handleClickMonth: function(component, event, helper) {
        component.set('v.today', false);
        component.set('v.week', false);
        component.set('v.month', true);
        component.set('v.year', false);
        component.set('v.checkButton', 'MONTH');
        helper.fetchPipelineReport(component);
    },
    handleClickYear: function(component, event, helper) {
        component.set('v.today', false);
        component.set('v.week', false);
        component.set('v.month', false);
        component.set('v.year', true);
        component.set('v.checkButton', 'YEAR');
        helper.fetchPipelineReport(component);
    },
})