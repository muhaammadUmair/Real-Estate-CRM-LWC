Public Class CalculateWorkingDays{
    public static Decimal getExpectedIncome(Decimal dayOfYear,String Frequency,Decimal totalDialsGoal,Decimal listingsescrowgoal,Decimal escrowclosinggoal,Decimal meaningfuldiscussionproposalgoal,Decimal proposalslistinggoal,Decimal avgnetfeeclosinggoal,Decimal callsmeaningfuldiscussiongoal){        
        if(Frequency == 'Daily'){
            totalDialsGoal = totalDialsGoal *260;
        }
        if(Frequency == 'Weekly'){
            totalDialsGoal = totalDialsGoal *260;
            totalDialsGoal = totalDialsGoal /5;
        }
        if(Frequency == 'Monthly'){
            totalDialsGoal = totalDialsGoal *260;
            totalDialsGoal = totalDialsGoal /21.66;
        }
        if(Frequency == 'Yearly'){
            totalDialsGoal = totalDialsGoal *260;
            totalDialsGoal = totalDialsGoal /260;
        }
        System.debug('totalDialsGoal'+totalDialsGoal);
            Decimal a = escrowclosinggoal / listingsescrowgoal;
            a = a / proposalslistinggoal;
            a = a / meaningfuldiscussionproposalgoal;
            a = a / callsmeaningfuldiscussiongoal;
            a = a * totalDialsGoal;
        System.debug('????a?????????'+a);
        date myDate = System.today();
        System.debug('myDate'+myDate);
		Integer day = myDate.dayOfYear();
        System.debug('day'+day);
        Decimal remainingdays = 365 - day;
        remainingdays = remainingdays / 365;
        System.debug('remainingdays'+remainingdays);
        Decimal b = avgnetfeeclosinggoal * a * remainingdays;
        Decimal actualFee = PipelineReportController.getActualFee();
        Decimal c = 0;
            if (actualFee != null) {
                 c = actualFee + b;
            } else {
                 c  = b + 0;
            }
        System.debug('c????'+c);
        return c;
    }
    /*//array of seven boolean indicating working days, Monday is index 0
    private static final List<Integer> noOfMonthDays;
    //array of seven boolean indicating working days, Monday is index 0
    private static final List<Boolean> isWorkingDay;
    //count of the number of working days in the array
    private static final Integer workingDaysInWeek;
    static {
        noOfMonthDays = new List<Integer> { 0, 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };
        //my real implementation uses the Salesforce BusinessHours Object to populate this array
        isWorkingDay = new List<Boolean> { true, true, true, true, true, false, false };
        //You will have real problems if this number does not match the number of true flags in the array
        workingDaysInWeek = 5;
    }
    
    private static final Date monday = Date.newInstance(1900, 1, 3);
    private static Integer getDayOfWeek(Date value) {
        return Math.mod(monday.daysBetween(value), 7);
    }
    
    public static Integer getWorkingDays(Date startDate, Date endDate) {
        //save some calculations when the number of working days is 0
        if(workingDaysInWeek == 0 || startDate == null || endDate == null) {
            return 0;
        } else {
            Integer difference = startDate.daysBetween(endDate);
            if(difference == 0) {
                //If the 2 dates are the same day check if the day is a working day or not
                return isWorkingDay[getDayOfWeek(startDate)] ? 1 : 0;
            } else if(workingDaysInWeek == 7) {
                //when every day is a working day return the difference
                return difference;
            } else {
                //The guts of the solution
                Integer wholeWeeks = Math.floor(difference / 7).intValue();
                Integer workingDays = wholeWeeks * workingDaysInWeek;
                Integer dayOfWeek = getDayOfWeek(endDate);
                for(Integer remainder = Math.mod(difference, 7); remainder >= 0; remainder--) {
                    if(isWorkingDay[dayOfWeek]) {
                        workingDays++;
                    }
                    dayOfWeek--;
                    if(dayOfWeek < 0) {
                        dayOfWeek = 6;
                    }
                }
                return workingDays;
            }
        }
    }
    public static Integer getWeekDays() {
        return 5;
    }
    public static Integer getMonthDays() {
        DateTime dt = Datetime.now();
        return getWorkingDays( 
            //Start Date Of Month
            Date.newInstance(
                Integer.valueOf( dt.format('yyyy')), 
                Integer.valueOf( dt.format('MM')), 
                1
            ), 
            // End Date Of Month
            Date.newInstance(
                Integer.valueOf( dt.format('yyyy')), 
                Integer.valueOf( dt.format('MM')), 
                noOfMonthDays[Integer.valueOf( dt.format('MM'))]
            )
        );
    }
    public static Integer getYearDays() {
        DateTime dt = Datetime.now();
        return getWorkingDays( 
            //Start Date Of Year
            Date.newInstance(
                Integer.valueOf( dt.format('yyyy')), 
                1, 
                1
            ), 
            // End Date Of Month
            Date.newInstance(
                Integer.valueOf( dt.format('yyyy')), 
                12, 
                noOfMonthDays[12]
            )
        );
    }*/
}