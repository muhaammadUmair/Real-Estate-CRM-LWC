import { LightningElement, track, api } from 'lwc';

export default class Bucketbar extends LightningElement {
    @api statusCount;
    @api pickVal;
    @track bucketManager = []
    @track selectedStatus = 'Open';
    showPickVal = false;
    connectedCallback() {
        if(this.pickVal){
            this.showPickVal = true;
            
        }
        else{
            this.showPickVal = false;
            console.log('statusCount.LeftMessage', this.statusCount.LeftMessage);
            this.bucketManager = [{ label: 'Open', val: 'Open', isSelected: true, class: 'slds-path__item slds-is-current-green slds-is-active-green', activeClass: 'slds-path__item slds-is-current-green slds-is-active-green', inActiveClass: 'slds-path__item slds-is-incomplete slds-is-inactive-green', ind: 0, count: this.statusCount.Open != undefined ? this.statusCount.Open : '0' },
                { label: 'LVM', val: 'Left Message', isSelected: false, class: 'slds-path__item slds-is-incomplete slds-is-inactive-blue', activeClass: 'slds-path__item slds-is-current-blue slds-is-active-blue', inActiveClass: 'slds-path__item slds-is-incomplete slds-is-inactive-blue', ind: 1, count: this.statusCount.LeftMessage != undefined ? this.statusCount.LeftMessage : '0' },
                { label: 'Follow up', val: 'Follow up', isSelected: false, class: 'slds-path__item slds-is-incomplete slds-is-inactive-red', activeClass: 'slds-path__item slds-is-current-red slds-is-active-red', inActiveClass: 'slds-path__item slds-is-incomplete slds-is-inactive-red', ind: 2, count: this.statusCount.Followup != undefined ? this.statusCount.Followup : '0' },
                { label: 'Meaningful Discussion', val: 'Meaningful Discussion', isSelected: false, class: 'slds-path__item slds-is-incomplete slds-is-inactive-yellow', activeClass: 'slds-path__item slds-is-current-yellow slds-is-active-yellow', inActiveClass: 'slds-path__item slds-is-incomplete slds-is-inactive-yellow', ind: 3, count: this.statusCount.MeaningfulDiscussion != undefined ? this.statusCount.MeaningfulDiscussion : '0' },
                //{ label: 'Unreachable', val: 'Unreachable', isSelected: false, class: 'slds-path__item slds-is-incomplete slds-is-inactive-black', activeClass: 'slds-path__item slds-is-current-black slds-is-active-black', inActiveClass: 'slds-path__item slds-is-incomplete slds-is-inactive-black', ind: 4, count: this.statusCount.Unreachable != undefined ? this.statusCount.Unreachable : '0' },
            ];
        }
        
    }
    @api
    getStatusCount() {
        console.log('fromstatusCount.LeftMessage', this.statusCount.LeftMessage);
        this.bucketManager[0].count = this.statusCount.Open != undefined ? this.statusCount.Open : '0';
        this.bucketManager[1].count = this.statusCount.LeftMessage != undefined ? this.statusCount.LeftMessage : '0';
        this.bucketManager[2].count = this.statusCount.Followup != undefined ? this.statusCount.Followup : '0';
        this.bucketManager[3].count = this.statusCount.MeaningfulDiscussion != undefined ? this.statusCount.MeaningfulDiscussion : '0';
        //this.bucketManager[4].count = this.statusCount.Unreachable != undefined ? this.statusCount.Unreachable : '0'; 

    }
    handleBucletClick(event) {
        var ind = event.currentTarget.dataset.bucketind;
        var bucketObj = this.bucketManager[parseInt(ind)];
        if (bucketObj.isSelected) {
            //alert("Active");
            bucketObj.class = bucketObj.inActiveClass;

        } else {
            //alert("In active");
            bucketObj.class = bucketObj.activeClass; //'slds-path__item slds-is-current slds-is-active';
        }
        bucketObj.isSelected = !bucketObj.isSelected;
        this.selectedStatus = [];
        this.bucketManager.forEach(each => {
            if (each.isSelected) {
                //alert(each.val);
                this.selectedStatus.push(each.val);
            }

        });
        this.updateStatus();
        //return false;
    }
    updateStatus() {
        if (this.bucketManager[0].isSelected == false && this.bucketManager[1].isSelected == false && this.bucketManager[2].isSelected == false && this.bucketManager[3].isSelected == false) {
            this.bucketManager[0].class = this.bucketManager[0].activeClass;
        }
        const selectedEvent = new CustomEvent('updatestatus1', { detail: this.selectedStatus });

        // Dispatches the event.
        this.dispatchEvent(selectedEvent);
        //this.dispatchEvent(new CustomEvent('updatestatus1', { detail: this.selectedStatus }));
    }
}