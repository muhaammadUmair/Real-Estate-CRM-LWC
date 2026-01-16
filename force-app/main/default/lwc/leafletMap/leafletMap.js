import { LightningElement, api, track } from 'lwc'
import Leaflet from '@salesforce/resourceUrl/Leaflet'
import Markers from '@salesforce/resourceUrl/Markers'
import { loadStyle, loadScript } from 'lightning/platformResourceLoader'

export default class LeafletMap extends LightningElement {
    @track map
    @track markerGroup
    @track propertyId
    @track ownerId
    @track proName

    @api height
    @api propertyDetail = [];

    @api
    setMarkers(pins) {
        this.resetMarkerGroup()

        const newMarkers = pins.map(this.createMarker);
        newMarkers.forEach(marker => marker.addTo(this.markerGroup))
        console.log('this.markerGroup ', this.markerGroup);
        this.sizeMap()

        return newMarkers
    }

    @api
    zoomToPin(lat, lng) {
        this.map.setView([lat, lng], 17);
    }

    @api
    addMarker(pin) {
        const newMarker = this.createMarker(pin)
        newMarker.addTo(this.markerGroup)
        this.sizeMap()
        return newMarker
    }

    @api
    removeMarker(marker) {
        this.markerGroup.removeLayer(marker)
        this.sizeMap()
    }

    @api
    sizeMap() {
        this.map.fitBounds(this.markerGroup.getBounds().pad(0.1))
    }

    createMarker(pin) {
        var myIcon = L.icon({
            iconUrl: Markers + '/img/' + pin.record.iconName, //marker-icon-blue.png',
            shadowUrl: Markers + '/img/marker-shadow.png',
            iconSize: [25, 41],
            iconAnchor: [12, 41],
            popupAnchor: [1, 34],
            shadowSize: [41, 41]

        });
        const marker = L.marker([pin.lat, pin.lng], { record: pin.record, icon: myIcon })
        marker.bindPopup('<span class="record-avatar-container slds-avatar slds-avatar_small slds-avatar--circle icon slds-m-right_x-small" style="background-color: rgb(127, 141, 225);"><img force-recordavatar_recordavatar="" src="https://bigrealestate--developerp.my.salesforce.com/img/icon/t4v35/standard/home_120.png" title="Account" alt="Account"></span><b>' + pin.record.Name + '</b>', { offset: [0, -56] }).openPopup();
        //bindTooltip(pin.record.Name, {direction: 'top', });
        return marker
    }

    resetMarkerGroup() {
        if (this.markerGroup) {
            this.markerGroup.clearLayers()
        } else {
            this.markerGroup = new L.featureGroup()
            this.markerGroup.on('click', event => this.clickMarker(this, event))
            this.markerGroup.on('dblclick', event => this.dblclickMarker(this, event))
            this.markerGroup.on('mouseover', event => { event.target.openToolTip() })
            this.markerGroup.addTo(this.map)
        }
    }

    renderedCallback() {
        this.initializeLeaflet()
    }

    initializeLeaflet() {
        Promise.all([
                loadScript(this, Leaflet + '/leaflet.js'),
                loadStyle(this, Leaflet + '/leaflet.css')
            ])
            .then(() => {
                const mapEl = this.template.querySelector('.map-root')
                mapEl.style = 'height: ' + this.height + ';'
                this.map = L.map(mapEl, { zoomControl: true })
                    .setView([32.955740, -96.824257], 14) // Default View
                L.tileLayer('http://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', //'https://server.arcgisonline.com/ArcGIS/rest/services/World_Street_Map/MapServer/tile/{z}/{y}/{x}',
                    {
                        attribution: '&copy; ' + ' Contributors' //attribution: 'Label'
                    }).addTo(this.map)
                this.fireMapReady()
            })
            .catch(error => {
                console.error('Error loading leaflet styles', error.message)
            })
    }

    fireMapReady() {
        const ready = new CustomEvent('ready')
        this.dispatchEvent(ready)
    }

    clickMarker(self, { layer }) {
        console.log("singleClick");
        self.fireMarker(layer)
    }

    fireMarker(layer) {
        const pinclick = new CustomEvent('pinclick', {
            detail: layer.options.record.Id
        })

        this.dispatchEvent(pinclick)
    }

    dblclickMarker(self, { layer }) {
        this.propertyId = layer.options.record.Id;
        this.ownerId = layer.options.record.ownerId;
        this.proName = layer.options.record.Name;
        this.StageName = layer.options.record.StageName;
        this.propertyDetail.push({
            'proId': this.propertyId,
            'oId': this.ownerId,
            'pName': this.proName,
            'pStage':this.StageName
        });
        const latlong = layer.getLatLng();
        self.map.setView([latlong.lat, latlong.lng], 17);
        console.log("this.lmappropertyId", this.propertyDetail);
        const selectedEvent = new CustomEvent("doubleclickmarker", {
            detail: this.propertyDetail,
        });
        //console.log("this.lmappropertyId2",this.propertyDetail);
        this.dispatchEvent(selectedEvent);
    }

}