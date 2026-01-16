import { LightningElement, track, wire, api } from "lwc";
import GetOwnersByPropertyID1 from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetOwnersByPropertyID";
import GetSalesByPropertyID from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetSalesByPropertyID";
import SetPrimaryOwnersByPropertyID from "@salesforce/apexContinuation/MasterPropertySearchPageController.SetPrimaryOwnersByPropertyID";
import GetCurrentUserProfile from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUserProfile";
import GetCommunitySetting from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCommunitySetting";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { hideSpinner, showSpinner } from "c/util";

export default class OwnerDetails extends LightningElement {
    @track genrateError = true;
    @track showNextButton = true;
    @track showPreviousButton = false;
    @track ownersList = "";
    @track i = 0;
    @track propertyid;
    @track ownerid;
    @track primaryOwnerID = "";
    @track showButton = true;
    @api selectedpropertyid;
    @track logacalldone = false;
    @track numberofowner = 1;
    @track fullnumber;
    @track lenghtofOwnerResult;
    @track resultOwnerList = [];
    @track lastcontacteddate = "";
    //@track userPhotoURL = "";
    @track Dominance = 0;
    @track Conscientious = 0;
    @track Influence = 0;
    @track Steadiness = 0;
    @track showDisc = false;
    @track showSecondDisc = true;
    @track firstDisc;
    @track firstDiscNumber;
    @track secondDisc;
    @track secondDiscNumber;
    @track showLastContacted = false;
    @track showUser = false;
    @track speedMode = false;
    @track purchaseDate;
    @track purchasePrice;
    @track recordId;
    @track properties = false;
    @track componentClicked = '';
    /*@wire(GetOwnersByPropertyID1)
    wiredContinuation;*/


    // constructor() {
    //     super();
    //     this.template.addEventListener('onmyevent', this.focusMyComponent.bind(this));
    // }


    sort_by_key(array, key) {
        return array.sort(function(a, b) {
            var x = a[key];
            var y = b[key];
            return x < y ? -1 : x > y ? 1 : 0;
        });
    }

    @track currentUserProfile;
    @track communitySetting;
    @track  showFirstMeeting = false;
    @track  showProposal = false;
    @track  oppId = '';
    @track  pipelinePropertyId = '';
    @track isProposal = false;
    @track isMeaningFulDiscussion = true;
    @api
    handleAction(ProId, CurrentOwnerId, ProName, speedMode, currentProfile, communitySetting,stagename,oppId,pipelinePropertyId) {
        this.oppId = oppId;
        this.pipelinePropertyId = pipelinePropertyId;
        console.log('oppId>>>>>>>',oppId);
        console.log('pipelinePropertyId>>>>>>>>',pipelinePropertyId);
        if(stagename == 'MeaningFul Discussion'){
            this.showFirstMeeting = false;
            this.isProposal = false;
            this.showProposal = false;
            this.isMeaningFulDiscussion = true;
        }
        else if(stagename == 'First Meeting'){
            this.showFirstMeeting = true;
            this.isProposal = false;
            this.isMeaningFulDiscussion = false;
            this.showProposal = false;
        }
        else if(stagename == 'Market Analysis'){
            this.showFirstMeeting = false;
            this.showProposal = true;
            this.isProposal = true;
            this.isMeaningFulDiscussion = false;
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-reschedule-proposal")
                        .forEach((element) => {
                            element.isRescheduleCompo = false;
                        });
                }.bind(this),
                1000
            );
            
        }
        else{
            this.showFirstMeeting = false;
            this.showProposal = false;
            this.isProposal = false;
            this.isMeaningFulDiscussion = true;
        }
        this.recordId = ProId;
        this.currentUserProfile = currentProfile;
        this.communitySetting = communitySetting;
        this.speedMode = speedMode;

        if (this.speedMode == false) {
            if (localStorage.getItem('Detail') == 'Hide') {
                this.showDetailCom = false;
                this.detailLabel = "Show Detail";
            } else if (localStorage.getItem('Detail') == 'Show') {
                this.showDetailCom = true;
                this.detailLabel = "Hide Detail";
            }
            if (localStorage.getItem('Email') == 'Hide') {
                this.emailLabel = "Show Email";
                this.showEmail = false;
            } else if (localStorage.getItem('Email') == 'Show') {
                this.emailLabel = "Hide Email";
                this.showEmail = true;
            }
        } else if (this.speedMode == true) {
            if (localStorage.getItem('Detail') == 'Hide') {
                this.showDetailCom = false;
                this.detailLabel = "Show Detail";
            } else if (localStorage.getItem('Detail') == 'Show') {
                this.showDetailCom = true;
                this.detailLabel = "Hide Detail";
            }
            if (localStorage.getItem('Email') == 'Hide') {
                this.emailLabel = "Show Email";
                this.showEmail = false;
            } else if (localStorage.getItem('Email') == 'Show') {
                this.emailLabel = "Hide Email";
                this.showEmail = true;
            }

        }


        this.i = 0;
        this.propertyid = ProId;
        this.ownerid = CurrentOwnerId;
        var ownerids = CurrentOwnerId;
        if (ProId != null && ProId != '') {
            GetOwnersByPropertyID1({ pid: ProId })
                .then((result) => {
                    var ownernumber = 1;
                    if (result != null && result.length > 0) {
                        this.i = result.length;
                        this.a = result.length;
                        this.lenghtofOwnerResult = result.length;
                        if (this.i == 1) {
                            this.showButton = false;
                        } else {
                            this.showButton = true;
                        }
                        this.i = 0;

                        result.forEach((each) => {
                            each.showDisc = false;
                            ////console.log("each.showDisc1", each.showDisc);
                            each.Current_Updating_Property__c = this.propertyid;
                            each.primaryOwnerRadio = [{ label: " Primary", value: each.Id }];
                            ////console.log('each?? ', each);
                            if (each.Dominance__c != 0 || each.Conscientious__c != 0 || each.Influence__c != 0 || each.Steadiness__c != 0) {
                                var discArr = [
                                    { label: "D", val: each.Dominance__c },
                                    { label: "C", val: each.Conscientious__c },
                                    { label: "I", val: each.Influence__c },
                                    { label: "S", val: each.Steadiness__c }
                                ];
                                var discSortedArr = this.sort_by_key(discArr, 'val');
                                ////console.log('discSortedArr?? ', discSortedArr);
                                each.firstDisc = discSortedArr[3];
                                each.secondDisc = discSortedArr[2];
                                if (each.secondDisc.val > 0) {
                                    each.showSecondDisc = true;
                                } else {
                                    each.showSecondDisc = false;
                                }
                                each.showDisc = true;
                            } else {
                                each.showDisc = false;
                            }
                            if (each.Languages__c == "Spanish") {
                                each.showSpanish = true;
                            } else {
                                each.showSpanish = false;;
                            }
                            if (each.Last_Contact_String__c != null && each.Last_Contact_String__c != "") {
                                each.lastcontacteddate = each.Last_Contact_String__c;
                                each.showLastContacted = true;

                            }
                            if (each.LastModifiedUser__r != null && each.LastModifiedUser__r != '') {
                                if (each.LastModifiedUser__r.SmallPhotoUrl != null && each.LastModifiedUser__r.SmallPhotoUrl != "") {
                                    each.userPhotoURL = each.LastModifiedUser__r.SmallPhotoUrl;
                                    each.showUser = true;
                                } else {
                                }
                                if (each.LastModifiedUser__r.Name != null && each.LastModifiedUser__r.Name != "") {
                                    each.userName = each.LastModifiedUser__r.Name;
                                } else {
                                }
                                if (each.LastModifiedUser__r.Id != null && each.LastModifiedUser__r.Id != "") {
                                    if (this.currentUserProfile == "Partner Community User") {
                                        each.accHrefUser = 'https://bigrealestate.force.com/homepage/s/profile/' + each.LastModifiedUser__r.Id;

                                    } else {
                                        each.accHrefUser = "/" + each.LastModifiedUser__r.Id;
                                    }
                                } else {
                                }
                            }

                            if (each.Spanish_Speaker_Founder__r != null && each.Spanish_Speaker_Founder__r != '') {
                                if (each.Spanish_Speaker_Founder__r.SmallPhotoUrl != null && each.Spanish_Speaker_Founder__r.SmallPhotoUrl != "") {
                                    each.spanishUserPhotoURL = each.Spanish_Speaker_Founder__r.SmallPhotoUrl;
                                    each.showSpanishUser = true;
                                }
                                if (each.Spanish_Speaker_Founder__r.Name != null && each.Spanish_Speaker_Founder__r.Name != "") {
                                    each.spanishUserName = each.Spanish_Speaker_Founder__r.Name;
                                }
                                if (each.Spanish_Speaker_Founder__r.Id != null && each.Spanish_Speaker_Founder__r.Id != "") {
                                    if (this.currentUserProfile == "Partner Community User") {
                                        each.spanishHrefUser = 'https://bigrealestate.force.com/homepage/s/profile/' + each.Spanish_Speaker_Founder__r.Id;

                                    } else {
                                        each.spanishHrefUser = "/" + each.Spanish_Speaker_Founder__r.Id;
                                    }
                            }
                        }
                        console.log('each.Id>>>>>>', each.Id);
                        console.log('CurrentOwnerId>>>>>>', CurrentOwnerId);
                            if (each.Id == CurrentOwnerId) {
                                each.iscurrent = true;
                                this.primaryOwnerID = each.Id;
                                each.numberofowner = 1;
                                each.fullnumber = this.a;
                            } else {
                                each.iscurrent = false;
                                each.numberofowner = ownernumber + 1;
                                ownernumber = ownernumber + 1;

                                each.fullnumber = this.a;
                            }
                            if ( each.Id == CurrentOwnerId) {
                                each.isShowForm = true;
                                ownerids = each.Id;
                            } else {
                                each.isShowForm = false;
                            }
                            this.i = this.i + 1;
                            if (this.currentUserProfile == "Partner Community User") {
                                each.accHref = communitySetting.Account_URL__c + each.Id;

                            } else {
                                each.accHref = "/" + each.Id;
                            }

                            if (
                                each.BillingStreet != null &&
                                each.BillingStreet != "" &&
                                each.BillingCity != null &&
                                each.BillingCity != "" &&
                                each.BillingState != null &&
                                each.BillingState != "" &&
                                each.BillingPostalCode != null &&
                                each.BillingPostalCode != ""
                            ) {
                                each.Address =
                                    each.BillingStreet +
                                    " " +
                                    each.BillingCity +
                                    " " +
                                    each.BillingState +
                                    " " +
                                    each.BillingPostalCode;
                            }
                            each.Property = ProName;

                            if (this.currentUserProfile == "Partner Community User") {
                                each.accHrefProp = communitySetting.Property_URL__c + ProId;

                            } else {
                                each.accHrefProp = "/" + ProId;
                            }
                        });
                    }
                    this.ownersList = result;
                    console.log("this.ownersList>>>>>>>", this.ownersList);
                    this.ownersList.sort(compare);
                    console.log("this.ownersListsort", this.ownersList);

                    function compare(a, b) {
                        const bandA = a.numberofowner;
                        const bandB = b.numberofowner;

                        let comparison = 0;
                        if (bandA > bandB) {
                            comparison = 1;
                        } else if (bandA < bandB) {
                            comparison = -1;
                        }
                        return comparison;
                    }
                })
                .catch((error) => {
                    console.log(error);
                });
            GetSalesByPropertyID({ pid: ProId })
                .then((result) => {
                    console.log('Map of Sales', result);
                    if (result != null) {
                        if (result.Sale_Date__c != null && result.Sale_Date__c != '') {
                            this.purchaseDate = result.Sale_Date__c.split('-')[1]+'/'+result.Sale_Date__c.split('-')[2]+'/'+result.Sale_Date__c.split('-')[0];
                            //var date = new Date(result.Sale_Date__c);
                            //this.purchaseDate = ((date.getMonth() > 8) ? (date.getMonth() + 1) : ('0' + (date.getMonth() + 1))) + '/' + ((date.getDate() > 9) ? date.getDate() : ('0' + date.getDate())) + '/' + date.getFullYear();
                        } else {
                            this.purchaseDate = 'N/A';
                        }
                        if (result.Sale_Amount__c != null && result.Sale_Amount__c != '') {
                            if (result.Sale_Amount__c != 0) {
                                this.purchasePrice = '$' + result.Sale_Amount__c;
                            } else {
                                this.purchasePrice = 'N/A';
                            }

                        } else {
                            this.purchasePrice = 'N/A';
                        }
                    } else {
                        this.purchaseDate = 'N/A';
                        this.purchasePrice = 'N/A';
                    }

                }).catch((error) => {
                    console.log('Error in sales', error);
                });

            function myFunction(p1, p2) {
                return p1 * p2;
            }
            //////console.log(this.i);
            showSpinner(this);
            
             
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-quick-links")
                        .forEach((element) => {
                            element.handleActionQuickLinks(this.isProposal,this.showFirstMeeting);
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-proposal-summary-compo")
                        .forEach((element) => {
                            element.loadProposalSummary(this.oppId,this.isProposal,this.pipelinePropertyId);
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-due-diligence")
                        .forEach((element) => {
                            element.getDueDiligence(this.pipelinePropertyId);
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.ownerid = ownerids;
                    var currentProfile = this.currentUserProfile;
                    var communitySetting = this.communitySetting;
                    this.template
                        .querySelectorAll("c-get-owner-phones")
                        .forEach((element) => {
                            element.getOwnerPhones(this.propertyid, ownerids, this.primaryOwnerID, currentProfile, communitySetting);
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.ownerid = ownerids;
                    this.template
                        .querySelectorAll("c-get-deleted-records")
                        .forEach((element) => {
                            element.getRecordsByOwner(ownerids);
                        });
                }.bind(this),
                1000
            );
            if (this.speedMode == false) {
                setTimeout(
                    function() {
                        //console.log('this.selectedOwnerID2' + ownerids)
                        this.ownerid = ownerids;

                        var currentProfile = this.currentUserProfile;
                        var communitySetting = this.communitySetting;
                        this.template
                            .querySelectorAll("c-get-ownwe-email")
                            .forEach((element) => {
                                element.getOwnerEmails(ownerids, currentProfile, communitySetting);
                            });
                    }.bind(this),
                    1000
                );
                setTimeout(
                    function() {

                        var currentProfile = this.currentUserProfile;
                        var communitySetting = this.communitySetting;
                        //console.log('this.selectedOwnerID3' + ownerids)
                        this.template
                            .querySelectorAll("c-owner-details-subtab")
                            .forEach((element) => {
                                element.ownerDetailHandleAction(ownerids, this.propertyid, currentProfile, communitySetting);
                            });
                    }.bind(this),
                    1000
                );
            }

            setTimeout(
                function() {

                    var currentProfile = this.currentUserProfile;
                    var communitySetting = this.communitySetting;
                    //console.log('this.selectedOwnerID4' + ownerids)
                    this.template.querySelectorAll("c-logacallform").forEach((element) => {
                        element.getLogaCallsOnly(this.propertyid, ownerids, currentProfile, communitySetting);
                    });
                }.bind(this),
                1000
            );
            hideSpinner(this);
        }
    }

    @track relatedListLabel = "Show";
    @track isSHowRelatedList = false;
    handleRightRelatedListSHowHide(event) {
        if (this.isSHowRelatedList == false) {
            this.isSHowRelatedList = true;
            this.relatedListLabel = "Hide";
            if (this.speedMode == false) {
                setTimeout(
                    function() {

                        var currentProfile = this.currentUserProfile;
                        var communitySetting = this.communitySetting;
                        this.template
                            .querySelectorAll("c-owner-details-subtab")
                            .forEach((element) => {
                                element.ownerDetailHandleAction(thisOwner.Id, this.propertyid, currentProfile, communitySetting);
                            });
                    }.bind(this),
                    1000
                );
            }
        } else if (this.isSHowRelatedList == true) {
            this.isSHowRelatedList = false;
            this.relatedListLabel = "Show";
        }
    }

    showNext(event) {
        /*this.emailLabel = "Show Email";
        this.showEmail = false;
        this.showDetailCom = false;
        this.detailLabel = "Show Detail";*/
        this.showPreviousButton = true;
        const accInd = parseInt(event.target.name);
        var thisOwner1 = this.ownersList[accInd];
        var ownernuber;
        if (this.i == 1) {
            this.showButton = false;
        } else {
            this.showButton = true;
        }
        var a = accInd + 1;
        if (a <= this.i) {
            var thisOwner = this.ownersList[a];
            if (a == this.i - 1) {
                this.showNextButton = false;
            }
        }
        /*else{
              this.showNextButton = false;
            }*/
        if (thisOwner != thisOwner1) {
            thisOwner.isShowForm = true;
            thisOwner1.isShowForm = false;
        }

        setTimeout(
            function() {
                this.ownerid = thisOwner.Id;

                var currentProfile = this.currentUserProfile;
                var communitySetting = this.communitySetting;
                this.template
                    .querySelectorAll("c-get-owner-phones")
                    .forEach((element) => {
                        ////console.debug("test1");
                        element.getOwnerPhones(this.propertyid, thisOwner.Id, this.primaryOwnerID, currentProfile, communitySetting);
                    });
            }.bind(this),
            1000
        );
        if (this.speedMode == false) {
            setTimeout(
                function() {

                    var currentProfile = this.currentUserProfile;
                    var communitySetting = this.communitySetting;
                    this.template
                        .querySelectorAll("c-owner-details-subtab")
                        .forEach((element) => {
                            element.ownerDetailHandleAction(thisOwner.Id, this.propertyid, currentProfile, communitySetting);
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {

                    var currentProfile = this.currentUserProfile;
                    var communitySetting = this.communitySetting;
                    this.template
                        .querySelectorAll("c-get-ownwe-email")
                        .forEach((element) => {
                            element.getOwnerEmails(thisOwner.Id, currentProfile, communitySetting);
                        });
                }.bind(this),
                1000
            );
        }


        setTimeout(
            function() {

                var currentProfile = this.currentUserProfile;
                var communitySetting = this.communitySetting;
                this.template.querySelectorAll("c-logacallform").forEach((element) => {
                    element.getLogaCallsOnly(this.propertyid, thisOwner.Id, currentProfile, communitySetting);
                });
            }.bind(this),
            1000
        );
        setTimeout(
            function() {
                this.ownerid = thisOwner.Id;
                this.template
                    .querySelectorAll("c-get-deleted-records")
                    .forEach((element) => {
                        element.getRecordsByOwner(thisOwner.Id);
                    });
            }.bind(this),
            1000
        );
    }
    showPrevious(event) {
        /*this.emailLabel = "Show Email";
        this.showEmail = false;
        this.showDetailCom = false;
        this.detailLabel = "Show Detail";*/
        this.showNextButton = true;
        const accInd = parseInt(event.target.name);
        var thisOwner1 = this.ownersList[accInd];
        var ownernuber;
        if (this.i == 1) {
            this.showButton = false;
        } else {
            this.showButton = true;
        }
        var a = accInd - 1;
        if (a >= 0) {
            var thisOwner = this.ownersList[a];
            if (a == 0) {
                this.showPreviousButton = false;
            }
        }
        /*else{
              this.showPreviousButton = false;
            }*/
        if (thisOwner != thisOwner1) {
            thisOwner.isShowForm = true;
            thisOwner1.isShowForm = false;
        }

        setTimeout(
            function() {
                this.ownerid = thisOwner.Id;

                var currentProfile = this.currentUserProfile;
                var communitySetting = this.communitySetting;
                this.template
                    .querySelectorAll("c-get-owner-phones")
                    .forEach((element) => {
                        ////console.debug("test1");
                        element.getOwnerPhones(this.propertyid, thisOwner.Id, this.primaryOwnerID, currentProfile, communitySetting);
                    });
            }.bind(this),
            1000
        );
        if (this.speedMode == false) {
            setTimeout(
                function() {

                    var currentProfile = this.currentUserProfile;
                    var communitySetting = this.communitySetting;
                    this.template
                        .querySelectorAll("c-owner-details-subtab")
                        .forEach((element) => {
                            element.ownerDetailHandleAction(thisOwner.Id, this.propertyid, currentProfile, communitySetting);
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {

                    var currentProfile = this.currentUserProfile;
                    var communitySetting = this.communitySetting;
                    this.template
                        .querySelectorAll("c-get-ownwe-email")
                        .forEach((element) => {
                            element.getOwnerEmails(thisOwner.Id, currentProfile, communitySetting);
                        });
                }.bind(this),
                1000
            );
        }


        setTimeout(
            function() {

                var currentProfile = this.currentUserProfile;
                var communitySetting = this.communitySetting;
                this.template.querySelectorAll("c-logacallform").forEach((element) => {
                    element.getLogaCallsOnly(this.propertyid, thisOwner.Id, currentProfile, communitySetting);
                });
            }.bind(this),
            1000
        );
        setTimeout(
            function() {
                this.ownerid = thisOwner.Id;
                this.template
                    .querySelectorAll("c-get-deleted-records")
                    .forEach((element) => {
                        element.getRecordsByOwner(thisOwner.Id);
                    });
            }.bind(this),
            1000
        );
    }
    handleChangePrimaryOwner(event) {
        var aaccInd = parseInt(event.target.label);
        var thisOwner = this.ownersList[aaccInd];
        ////console.log(this.propertyid);
        console.log('?????????????????????????????????????????SetPrimaryOwnersByPropertyID', thisOwner);
        SetPrimaryOwnersByPropertyID({
                proID: this.propertyid,
                ownerId: thisOwner.Id
            })
            .then((result) => {
                const ev = new ShowToastEvent({
                    title: "Phone Updated",
                    variant: "success",
                    message: result
                });
                this.dispatchEvent(ev);
                var i = 0;
                this.ownersList.forEach((each) => {
                    if (aaccInd == i) {
                        each.iscurrent = true;
                        this.primaryOwnerID = each.Id;
                    } else {
                        each.iscurrent = false;
                    }
                    i++;
                });
            })
            .catch((error) => {
                //console.log(error);
            });
        ////console.log("refresh owner");
        var a = thisOwner.Name + ',' + thisOwner.accHref + ',primaryChange';
        console.log('?????????????a', a)
        const selectedEvent = new CustomEvent("tableupdate", {
            detail: a
        });
        this.dispatchEvent(selectedEvent);
    }
    logACallCreated(event) {
        var opid = event.detail;
        if (opid.includes("fix")) {
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-get-ownwe-email")
                        .forEach((element) => {
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-owner-details-subtab")
                        .forEach((element) => {
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-get-owner-phones")
                        .forEach((element) => {
                            console.log('call from log');
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-first-meeting-detail")
                        .forEach((element) => {
                            console.log('call from log');
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
        } else {

            opid = opid + ',logacall';
            const selectedEvent = new CustomEvent("tableupdate", {
                detail: opid
            });

            // Dispatches the event.
            this.dispatchEvent(selectedEvent);
        }
    }
    update(event) {
        var opid = event.detail;
        var thisOwner = this.ownersList[opid];
        ////console.log(this.propertyid);
        console.log('?????????????????????????????????????????SetPrimaryOwnersByPropertyID', thisOwner);
        SetPrimaryOwnersByPropertyID({
                proID: this.propertyid,
                ownerId: thisOwner.Id
            })
            .then((result) => {
                const ev = new ShowToastEvent({
                    title: "Phone Updated",
                    variant: "success",
                    message: result
                });
                this.dispatchEvent(ev);
                var i = 0;
                this.ownersList.forEach((each) => {
                    if (aaccInd == i) {
                        each.iscurrent = true;
                        this.primaryOwnerID = each.Id;
                    } else {
                        each.iscurrent = false;
                    }
                    i++;
                });
            })
            .catch((error) => {
                //console.log(error);
            });
        ////console.log("refresh owner");
        var a = thisOwner.Name + ',' + thisOwner.accHref + ',primaryChange';
        console.log('?????????????a', a)
        const selectedEvent = new CustomEvent("tableupdate", {
            detail: a
        });
        this.dispatchEvent(selectedEvent);
    }
    phoneUpdated(event) {
        var opid = event.detail;
        console.log("refresh phone", opid);
        if (opid.includes("fix")) {
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-get-ownwe-email")
                        .forEach((element) => {
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-owner-details-subtab")
                        .forEach((element) => {
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template.querySelectorAll("c-logacallform").forEach((element) => {
                        element.unfixByComp();
                    });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-first-meeting-detail")
                        .forEach((element) => {
                            console.log('call from log');
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
        } else {
            setTimeout(
                function() {
                    var currentProfile = this.currentUserProfile;
                    var communitySetting = this.communitySetting;
                    this.template
                        .querySelectorAll("c-get-owner-phones")
                        .forEach((element) => {
                            ////console.debug("test1");
                            element.getOwnerPhones(this.propertyid, this.ownerid, this.primaryOwnerID, currentProfile, communitySetting);
                        });
                }.bind(this),
                2000
            );
            //}
            /**/
            //console.log("refresh phone");
            hideSpinner(this);
            //console.log("hide spinner");
            const selectedEvent = new CustomEvent("tableupdate", {
                detail: opid
            });
            this.dispatchEvent(selectedEvent);

        }
    }

    emailUpdated(event) {
        var opid = event.detail;
        if (opid.includes("fix")) {
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-owner-details-subtab")
                        .forEach((element) => {
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template.querySelectorAll("c-logacallform").forEach((element) => {
                        element.unfixByComp();
                    });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-get-owner-phones")
                        .forEach((element) => {
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-first-meeting-detail")
                        .forEach((element) => {
                            console.log('call from log');
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
        }
        if (this.speedMode == false) {
            setTimeout(
                function() {
                    var currentProfile = this.currentUserProfile;
                    var communitySetting = this.communitySetting;
                    this.template
                        .querySelectorAll("c-get-ownwe-email")
                        .forEach((element) => {
                            element.getOwnerEmails(this.ownerid, currentProfile, communitySetting);
                        });
                }.bind(this),
                1000
            );
        }
        hideSpinner(this);
        /*var opid = 'email';
        const selectedEvent = new CustomEvent("tableupdate" {
            detail: opid
        });
        this.dispatchEvent(selectedEvent);*/
    }
    firstMeeting(event) {
        var opid = event.detail;
        if (opid.includes("fix")) {
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-owner-details-subtab")
                        .forEach((element) => {
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template.querySelectorAll("c-logacallform").forEach((element) => {
                        element.unfixByComp();
                    });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-get-owner-phones")
                        .forEach((element) => {
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-get-ownwe-email")
                        .forEach((element) => {
                            console.log('call from log');
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
        }
        hideSpinner(this);
    }
    detailUpdated(event) {
        var opid = event.detail;
        if (opid.includes("fix")) {
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-get-ownwe-email")
                        .forEach((element) => {
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template.querySelectorAll("c-logacallform").forEach((element) => {
                        element.unfixByComp();
                    });
                }.bind(this),
                1000
            );
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-get-owner-phones")
                        .forEach((element) => {
                            element.unfixByComp();
                        });
                }.bind(this),
                1000
            );
        }
    }
    @track showDetailCom = false;
    @track detailLabel = "Show Detail";
    handleShowDetail(event) {
        if (this.showDetailCom == false) {
            this.detailLabel = "Hide Detail";
            localStorage.setItem('Detail', 'Show');
            setTimeout(
                function() {
                    var currentProfile = this.currentUserProfile;
                    var communitySetting = this.communitySetting;
                    this.template
                        .querySelectorAll("c-owner-details-subtab")
                        .forEach((element) => {
                            element.ownerDetailHandleAction(this.ownerid, this.propertyid, currentProfile, communitySetting);
                        });
                }.bind(this),
                1000
            );
            var a = 'changeSpeedMode';
            const selectedEvent = new CustomEvent("tableupdate", {
                detail: a
            });
            this.dispatchEvent(selectedEvent);
            this.showDetailCom = true;
        } else if (this.showDetailCom == true) {
            localStorage.setItem('Detail', 'Hide');
            this.detailLabel = "Show Detail";
            this.showDetailCom = false;

            var a = 'changeSpeedMode';
            const selectedEvent = new CustomEvent("tableupdate", {
                detail: a
            });
            this.dispatchEvent(selectedEvent);
        }

    }

    @track showEmail = false;
    @track emailLabel = "Show Email";
    handleShowEmail(event) {
        if (this.showEmail == false) {
            localStorage.setItem('Email', 'Show');
            this.emailLabel = "Hide Email";
            setTimeout(
                function() {

                    var currentProfile = this.currentUserProfile;
                    var communitySetting = this.communitySetting;
                    this.template
                        .querySelectorAll("c-get-ownwe-email")
                        .forEach((element) => {
                            element.getOwnerEmails(this.ownerid, currentProfile, communitySetting);
                        });
                }.bind(this),
                1000
            );
            var a = 'changeSpeedMode';
            const selectedEvent = new CustomEvent("tableupdate", {
                detail: a
            });
            this.dispatchEvent(selectedEvent);
            this.showEmail = true;
        } else if (this.showEmail == true) {
            this.emailLabel = "Show Email";
            localStorage.setItem('Email', 'Hide');
            this.showEmail = false;
            var a = 'changeSpeedMode';
            const selectedEvent = new CustomEvent("tableupdate", {
                detail: a
            });
            this.dispatchEvent(selectedEvent);
        }

    }

    focusMyComponent(event){
        console.log('quickLinkClicked>>>>>',event.detail);
        this.componentClicked = event.detail;
        if(this.componentClicked == 'MarketAnalysis'){
            const topDiv = this.template.querySelector('c-proposal-summary-compo');
            topDiv.scrollIntoView({behavior: "smooth", block: "center", inline: "nearest"});
        }
        else if(this.componentClicked == 'Statements'){
            const topDiv = this.template.querySelector('c-pipeline-statements');
            topDiv.scrollIntoView({behavior: "smooth", block: "center", inline: "nearest"});
        }
        else if(this.componentClicked == 'DueDiligence'){
            const topDiv = this.template.querySelector('c-due-diligence');
            topDiv.scrollIntoView({behavior: "smooth", block: "center", inline: "nearest"});
        }
        else if(this.componentClicked == 'Phone'){
            const topDiv = this.template.querySelector('c-get-owner-phones');
            topDiv.scrollIntoView({behavior: "smooth", block: "center", inline: "nearest"});
        }
        else if(this.componentClicked == 'Call'){
            const topDiv = this.template.querySelector('c-logacallform');
            topDiv.scrollIntoView({behavior: "smooth", block: "center", inline: "nearest"});
        }
        else if(this.componentClicked == 'AnalysisHistory'){
            const topDiv = this.template.querySelector('c-proposal-history');
            topDiv.scrollIntoView({behavior: "smooth", block: "center", inline: "nearest"});
        }
        else if(this.componentClicked == 'RelatedList'){
            const topDiv = this.template.querySelector('c-owner-details-subtab');
            topDiv.scrollIntoView({behavior: "smooth", block: "center", inline: "nearest"});
        }
        else if(this.componentClicked == 'DeletedCalls'){
            const topDiv = this.template.querySelector('c-get-deleted-records');
            topDiv.scrollIntoView({behavior: "smooth", block: "center", inline: "nearest"});
        }
    }
}