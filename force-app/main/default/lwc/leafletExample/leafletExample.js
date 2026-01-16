import { LightningElement, api, track } from 'lwc'
//import getRecentContacts from '@salesforce/apex/RecentContactsMapAuraService.getRecentContacts'
import getPropertiesLocation from '@salesforce/apex/RecentContactsMapAuraService.getPropertiesLocation'
import Markers from '@salesforce/resourceUrl/Markers'

export default class RecentContactsMap extends LightningElement {
    @api contactMarkers
    @track map
    @track error
    @track mapData1;
    @track MarkersBase = Markers;
    @track MarkerBlue;
    @track MarkerGreen;
    @track MarkerRed;
    @track MarkerGold;
    @track MarkerBlack;
    MarkerOrange;
    @track MarkerBlueCount = 0;
    @track MarkerGreenCount = 0;
    @track MarkerRedCount = 0;
    @track MarkerGoldCount = 0;
    @track MarkerBlackCount = 0
    @api mapdata;

    @api height
    @api
    showMap(ownerList) {
        this.MarkerGreenCount = 0;
        this.MarkerBlueCount = 0;
        this.MarkerRedCount = 0;
        this.MarkerBlackCount = 0;
        this.MarkerGoldCount = 0;
        console.log("ownerList ", ownerList)
            //this.mapData = ownerList;
            //console.log("this.mapData ",this.mapData)
        this.contactMarkers = ownerList;
        this.map = this.template.querySelector('.leaflet-map')
        this.setMapMarkers();
        this.markerCounter();

    }
    onMapInit() {
        this.getContacts()
        this.map = this.template.querySelector('.leaflet-map');

        this.setMapMarkers();
        this.MarkerBlue = this.MarkersBase + '/img/marker-icon-blue.png';
        this.MarkerGreen = this.MarkersBase + '/img/marker-icon-green.png';
        this.MarkerRed = this.MarkersBase + '/img/marker-icon-red.png';
        this.MarkerGold = this.MarkersBase + '/img/marker-icon-gold.png';
        this.MarkerBlack = this.MarkersBase + '/img/marker-icon-black.png';
        this.MarkerOrange = this.MarkersBase + '/img/marker-icon-orange.png';
        this.markerCounter();

    }
    markerCounter() {
        this.contactMarkers.forEach((each) => {
            if (each.record.statusCode == 1) {
                this.MarkerGreenCount += 1;
            }
            if (each.record.statusCode == 2) {
                this.MarkerBlueCount += 1;
            }
            if (each.record.statusCode == 3) {
                this.MarkerRedCount += 1;
            }
            if (each.record.statusCode == 4) {
                this.MarkerBlackCount += 1;
            }
            if (each.record.statusCode == 5) {
                this.MarkerGoldCount += 1;
            }
        });
    }
    onMarkerClick(event) {
        const markerClick = new CustomEvent('markerclick', {
            detail: event.detail
        })

        this.dispatchEvent(markerClick)
    }

    getContacts() {
        /*getRecentContacts()
          .then(data => {
            //console.log(this.mapdata.length);
            //this.contactMarkers = this.mapdata;
            this.contactMarkers = this.mapdata;//data;
            console.log("this.contactMarkers ",this.contactMarkers);
            this.setMapMarkers()
          })
          .catch(error => {
            this.error = error
            this.contactMarkers = null
            console.error('Error getting contacts', error)
          });*/
        /*getPropertiesLocation({pros:this.mapdata })
        .then(data => {
          //console.log(this.mapdata.length);
          //this.contactMarkers = this.mapdata;
          this.contactMarkers = data;
          console.log("this.contactMarkers ",this.contactMarkers);
          this.setMapMarkers()
        })
        .catch(error => {
          this.error = error
          this.contactMarkers = null
          console.error('Error getting contacts', error)
        });*/

    }

    /*createPins (contacts) {
      return contacts.map(contact => {
        return {
          /*record: p.id,
          lat: p.Reonomy_GeoLocation__Latitude__s,
          lng: p.Reonomy_GeoLocation__Longitude__s
        }
      })
    }*/
    @track mapMarkers = [];
    setMapMarkers() {
        console.log("this.contactMarkers", this.contactMarkers);
        const markers = this.map.setMarkers(this.contactMarkers);
        markers.forEach(marker => {
            this.mapMarkers[marker.options.record.Id] = [marker._latlng.lat, marker._latlng.lng];
        });
        console.log('this.mapMarkers ', this.mapMarkers);
    }
    @api
    zoomToPin(propertyID) {
        const pMarker = this.mapMarkers[propertyID];
        this.map.zoomToPin(pMarker[0], pMarker[1]);
    }
    handleOpenSideBar(event) {
        console.log("this.mappropertyId2", event.detail);
        const filters = event.detail;
        const selectedEvent = new CustomEvent("opensidepanel", {
            detail: {filters},
        });
        console.log("event.detail", event.detail)
        this.dispatchEvent(selectedEvent);
        const selectedEven = new CustomEvent("opensidepanell", {
            detail:event.detail,
        });
        console.log("event.detail", );
        this.dispatchEvent(selectedEven);
    }
}