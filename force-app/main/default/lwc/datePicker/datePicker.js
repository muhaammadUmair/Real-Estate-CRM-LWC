import { LightningElement, api, track } from 'lwc';
//import moment from 'moment';
import { loadScript } from 'lightning/platformResourceLoader';
import jqueryResource from '@salesforce/resourceUrl/jsfile';


//const today = moment();

export default class DatePicker extends LightningElement {

    lastClass;
    @api fromDateStr;
    @api toDateStr;
    @api name;
    @track isShow = false;
    @track dateContext; // = moment();
    @track selectedDate; // = moment();
    @track selectedDates;
    @track dates = [];

    get formattedSelectedDate() {
        return (this.selectedDate ? this.selectedDate.format('YYYY-MM-DD') : null);
    }
    get year() {
        return (this.dateContext ? this.dateContext.format('Y') : null);
    }
    get month() {
        return (this.dateContext ? this.dateContext.format('MMMM') : null);
    }

    @api
    myNameIs() {
        return this.name;
    }
    previousMonth() {
        this.dateContext = moment(this.dateContext).subtract(1, 'month');
        this.refreshDateNodes();
    }

    nextMonth() {
        this.dateContext = moment(this.dateContext).add(1, 'month');
        this.refreshDateNodes();
    }

    goToday() {
        this.selectedDate = moment();
        this.dateContext = moment();
        this.refreshDateNodes();
    }
    @api
    initializeTime() {
        if (moment) {
            let fromDate = moment();
            let toDate = moment();
            this.selectedDates = [];
            if (this.fromDateStr != "") {
                fromDate = moment(this.fromDateStr).clone().add(-1, 'day');
                this.selectedDates.push(fromDate);
            }
            if (this.toDateStr != "") {
                toDate = moment(this.toDateStr).clone().add(+1, 'day');
                this.selectedDates.push(toDate);
                //this.refreshDateNodes();
            }
            this.selectedDate = fromDate;
            this.dateContext = toDate;
        }

    }
    @api
    deleteTime() {
        if (moment) {
            let fromDate = moment();
            let toDate = moment();
            this.selectedDates = [];
            this.selectedDate = fromDate;
            this.dateContext = toDate;
            this.fromDateStr = "";
            this.toDateStr = "";
            this.refreshDateNodes();
        }


    }
    @api
    showMe() {
        this.isShow = true;
    }
    @api
    hideMe() {
        this.isShow = false;
    }
    @api
    setSelected(e) {
        /*const selectedDate = this.template.querySelector('.selected');
        if (selectedDate) {
            selectedDate.className = this.lastClass;
        }*/

        const { date } = e.target.dataset;
        if (this.selectedDates.length > 1) {
            this.selectedDates = [];
            this.clearSelector();
        }
        this.selectedDates.push(moment(date));
        this.selectedDate = moment(date);
        this.dateContext = moment(date);
        this.lastClass = e.target.className;
        e.target.className = 'selected';
        if (this.selectedDates.length == 2) {
            setTimeout(function() {
                this.hideMe();
            }.bind(this), 1000);
        }
        this.sendDateToParent();
        this.refreshDateNodes();
    }
    sendDateToParent() {
        let dates = [];
        for (let i = 0; i < this.selectedDates.length; i++) {
            //2021-04-21
            dates.push(this.selectedDates[i].format("YYYY-MM-DD"));
        }
        // Creates the event with the contact ID data.
        const selectedEvent = new CustomEvent('dateselection', { detail: dates });

        // Dispatches the event.
        this.dispatchEvent(selectedEvent);

    }
    closeMe() {
        const closeEvent = new CustomEvent('close');
        this.dispatchEvent(closeEvent);
    }
    clearSelector() {
        const selectedDate = this.template.querySelectorAll('.selected');
        if (selectedDate) {
            for (let i = 0; i < selectedDate.length; i++) {
                selectedDate[i].className = this.lastClass;
            }
        }

    }
    refreshDateNodes() {
        this.dates = [];

        const startWeek = moment(this.dateContext).startOf('month').week();
        const endWeek = moment(this.dateContext).endOf('month').week();
        if (startWeek > endWeek) {
            endWeek = 5 + startWeek;
        }
        const currentMoment = moment(this.dateContext);
        // startOf mutates moment, hence clone before use
        //const start = this.dateContext.clone().startOf('month');
        //const startWeek = start.isoWeek();
        // months do not always have the same number of weeks. eg. February
        //const numWeeks = moment.duration(currentMoment.endOf('month') - start).weeks() + 1;
        //this.selectedDates.find(sDate => day.isSame(sDate, 'day'))
        let isDate = false;
        let startDate = undefined;
        let endDate = undefined;
        if (this.selectedDates) {
            if (this.selectedDates.length == 1) {
                startDate = this.selectedDates[0];
                endDate = this.selectedDates[0];
                isDate = true;
                //dRange = moment().range(this.selectedDates[0], this.selectedDates[0]);
            } else if (this.selectedDates.length == 2) {
                // help moment('2010-01-20').isAfter('2010-01-21'); 
                if (moment(this.selectedDates[1]).isAfter(this.selectedDates[0])) {
                    startDate = this.selectedDates[0];
                    endDate = this.selectedDates[1];

                } else {
                    startDate = this.selectedDates[1];
                    endDate = this.selectedDates[0];

                }
                isDate = true;
                //dRange = moment().range(this.selectedDates[0], this.selectedDates[1]);
            }

        }
        for (var week = startWeek; week <= endWeek; week++) {

            //for (let week = startWeek; week <= startWeek + numWeeks; week++) {
            Array(7)
                .fill(0)
                .forEach((n, i) => {
                    const day = currentMoment
                        .week(week)
                        .startOf('week')
                        .clone()
                        .add(n + i, 'day');
                    let className = '';
                    if (day.month() === this.dateContext.month()) {
                        if (day.isSame(moment(), 'day')) {
                            className = 'today';
                        } else if ( //this.selectedDates &&
                            //this.selectedDates.find(sDate => day.isSame(this.sDate, 'day'))
                            isDate &&
                            //moment('2010-10-20').isBetween('2010-10-19', '2010-10-25'); 
                            moment(day.format("YYYY-MM-DD")).isBetween(startDate.format("YYYY-MM-DD"), endDate.format("YYYY-MM-DD"))

                        ) {
                            className = 'selected';
                        } else {
                            className = 'date';
                        }
                    } else {
                        className = 'padder';
                    }
                    this.dates.push({
                        className,
                        formatted: day.format('YYYY-MM-DD'),
                        text: day.format('DD')
                    });
                });
        }
    }

    connectedCallback() {
        Promise.all([

                loadScript(this, jqueryResource + "/moment.min.js"),


            ]).then(() => {
                this.initializeTime();
                this.refreshDateNodes();
            })
            .catch(error => {
                var errorMsg = 'error';
                if (error) {
                    errorMsg = error.message;
                }
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Error loading',
                        message: errorMsg,
                        variant: 'error'
                    })

                );
            });

    }
}