# Mapping & Visualization

## Overview
Interactive mapping system for visualizing property locations, owner distributions, and geographic market analysis.

## Components

### 1. leafletMap
**Location:** `force-app/main/default/lwc/leafletMap/`

**Purpose:** Interactive map with property markers and navigation

### 2. leafletExample
**Location:** `force-app/main/default/lwc/leafletExample/`

**Purpose:** Example implementation of mapping features

### 3. lightningExampleMapSingleMarker
**Location:** `force-app/main/default/lwc/lightningExampleMapSingleMarker/`

**Purpose:** Single property marker display

## Leaflet Map Features

### Map Library
**Leaflet.js Integration:**
- Open-source mapping library
- Lightweight and performant
- Mobile-friendly
- Extensive plugin support
- Custom marker support

### Map Display
**Default View:**
- Center point: Dallas, TX area (32.955740, -96.824257)
- Zoom level: 14
- Street map tile layer
- OpenStreetMap tiles

### Map Controls
- **Zoom Controls:**
  - Zoom in button
  - Zoom out button
  - Double-click to zoom
  - Scroll wheel zoom

- **Pan Controls:**
  - Click and drag
  - Touch gestures (mobile)
  - Smooth animation

- **Full Screen:**
  - Expand to full screen
  - Exit full screen
  - Keyboard shortcuts

## Property Markers

### Marker Features
**Custom Icons:**
- Color-coded by status
- Different icons for property types
- Size variations
- Shadow effects
- Hover states

**Marker Colors:**
- **Blue:** Open status
- **Green:** Meaningful Discussion
- **Red:** Follow Up needed
- **Yellow:** Left Message
- **Gray:** Closed/Inactive

### Marker Information
**Popup Content:**
- Property name
- Property address
- Number of units
- Primary owner name
- Lead status
- Last contacted date
- Quick action buttons

**Tooltip Content:**
- Property name (on hover)
- Status indicator
- Unit count

### Marker Interactions
**Click Actions:**
- Open property details sidebar
- Display full property information
- Load owner details
- Show activity timeline

**Double-Click Actions:**
- Zoom to property location
- Center map on property
- Expand details panel

**Hover Actions:**
- Show property name tooltip
- Highlight marker
- Display preview information

## Map Markers Management

### Add Markers
**Methods:**
- `setMarkers(pins)`: Add multiple markers
- `addMarker(pin)`: Add single marker
- Automatic marker group management
- Marker clustering for dense areas

**Marker Data Structure:**
```javascript
{
  lat: 34.0522,
  lng: -118.2437,
  record: {
    Name: "Property Name",
    iconName: "marker-icon-blue.png",
    Id: "propertyId",
    Status: "Open"
  }
}
```

### Remove Markers
- `removeMarker(marker)`: Remove specific marker
- Clear all markers
- Filter markers by criteria
- Selective removal

### Update Markers
- Update marker position
- Change marker icon
- Update popup content
- Refresh marker data

## Map Features

### Auto-Fit Bounds
**Purpose:** Automatically zoom and pan to show all markers

**Features:**
- `sizeMap()`: Fit all markers in view
- Padding adjustment (0.1 buffer)
- Smooth zoom animation
- Maintain aspect ratio

### Zoom to Location
**Purpose:** Focus on specific property

**Features:**
- `zoomToPin(lat, lng)`: Zoom to coordinates
- Zoom level: 17 (street level)
- Center on property
- Smooth animation

### Marker Groups
**Purpose:** Organize markers by category

**Features:**
- Feature group management
- Click events on groups
- Show/hide groups
- Group-level styling

## Map Events

### Click Events
**Marker Click:**
- Trigger custom event
- Pass property data
- Open sidebar
- Update selection state

**Map Click:**
- Close open popups
- Deselect markers
- Reset view
- Custom actions

### Double-Click Events
**Marker Double-Click:**
- Zoom to marker
- Open detailed view
- Custom actions

**Map Double-Click:**
- Zoom in
- Default behavior

### Hover Events
**Marker Hover:**
- Show tooltip
- Highlight marker
- Preview information

**Mouse Out:**
- Hide tooltip
- Reset marker state

## Integration with Search

### Search Result Mapping
**Display Search Results:**
- Map markers for all results
- Color-coded by status
- Clickable to open sidebar
- Synchronized with table

### Map-Table Sync
**Features:**
- Click map marker to highlight table row
- Click table row to highlight marker
- Scroll to table row
- Pan to marker

### Filter Integration
**Map Updates:**
- Filters update map markers
- Hide filtered markers
- Update marker count
- Refresh map bounds

## Map State Management

### Show/Hide Map
**Toggle Functionality:**
- Button to show/hide map
- State persists (localStorage)
- Label changes: "Show Map" / "Hide Map"
- Smooth transition

**Storage Key:** `myMap`
**Values:** `'Show'` or `'Hide'`

### Map Height
**Configurable Height:**
- Set via `@api height` property
- Default: Responsive
- Dynamic adjustment
- Mobile-optimized

### Map Position
**Layout Options:**
- Full width above table
- Split view with table
- Sidebar map view
- Overlay mode

## Speed Mode Integration

### Speed Mode Effects
**When Active:**
- Map hidden by default
- Maximize table view
- Quick toggle available
- State synchronized

**Purpose:**
- Faster browsing
- Reduced page load
- Focus on data table
- Mobile optimization

## Map Customization

### Tile Layers
**OpenStreetMap:**
- Default tile provider
- Free and open source
- Regular updates
- Good detail level

**Alternative Layers:**
- Satellite view
- Terrain view
- Dark mode
- Custom tiles

### Map Styling
- Custom CSS
- Themed markers
- Branded colors
- Responsive design

### Attribution
- Required attribution
- OpenStreetMap credit
- Leaflet credit
- Custom branding

## Property Clustering

### Marker Clustering
**Purpose:** Handle dense property concentrations

**Features:**
- Automatic clustering
- Cluster zoom on click
- Cluster count display
- Color-coded clusters

**Cluster Behavior:**
- Zoom out: Properties cluster
- Zoom in: Clusters expand
- Click: Zoom to cluster
- Hover: Show count

## Geographic Analysis

### Market Visualization
**Features:**
- Properties by market
- Heat map of activity
- Concentration areas
- Coverage gaps

### Neighborhood Mapping
- Property distribution
- Neighborhood boundaries
- Market segmentation
- Strategic targeting

### Owner Distribution
- Multiple properties owned
- Geographic spread
- Ownership patterns
- Investment areas

## Map Performance

### Optimization
- Lazy loading
- Marker clustering
- Viewport rendering
- Efficient updates

### Load Management
- Progressive loading
- Tile caching
- Marker pooling
- Memory management

## Mobile Mapping

### Mobile Features
- Touch gestures
- Pinch to zoom
- Swipe to pan
- Responsive markers

### Mobile Optimization
- Simplified markers
- Larger touch targets
- Reduced animations
- Faster loading

## Map Tools

### Measurement Tools
- Distance measurement
- Area calculation
- Route planning
- Property boundaries

### Drawing Tools
- Draw polygons
- Draw circles
- Define territories
- Mark boundaries

### Search Tools
- Search by location
- Find nearby properties
- Radius search
- Custom area search

## Data Layers

### Property Data
- All properties in search
- Recently contacted
- Hot leads
- Pipeline properties

### Market Data
- Market boundaries
- Neighborhood zones
- ZIP code areas
- School districts

### Custom Layers
- Agent territories
- Competition properties
- Target areas
- Excluded zones

## Integration Points

### Owner Details Sidebar
- Click marker to open sidebar
- Auto-load owner information
- Map remains visible
- Pan to property

### Property Details
- Link from property page
- Show property on map
- Nearby properties
- Market context

### Pipeline View
- Pipeline properties on map
- Stage-based coloring
- Click to view details
- Track progress geographically

## Future Enhancements
- 3D building views
- Street view integration
- Traffic layer
- Public transit layer
- Custom boundary drawing
- Heat map visualization
- Route optimization
- Driving directions
- Offline map support
- Satellite imagery
- Historical imagery
- Property value overlay
- Demographic overlays
- Custom territory management
- Geo-fencing alerts
