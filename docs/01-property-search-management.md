# Property Search & Management

## Overview
The Property Search & Management feature provides a comprehensive search interface for finding and filtering properties based on various criteria.

## Components

### searchPropertyFilter
**Location:** `force-app/main/default/lwc/searchPropertyFilter/`

**Primary Functions:**
- Advanced property search with multi-criteria filtering
- Real-time search results with pagination
- Map integration for visual property location
- Export search results to CSV
- Save and manage custom searches
- Speed mode for rapid browsing

## Key Features

### 1. Advanced Filtering
- **Location Filters:**
  - Market selection (multi-select)
  - Neighborhood selection (multi-select)
  - City selection (multi-select)
  - ZIP code selection (multi-select)

- **Property Attributes:**
  - Number of units (range: from/to)
  - Year built (range: from/to)
  - Building square footage (range: from/to)
  - Zoning classification

- **Owner Filters:**
  - Number of properties owned (range)
  - Number of months owned
  - Last contacted date (range)
  - Attempted contact date (range)
  - Date acquired (range)

- **Status Filters:**
  - Lead status (Open, Left Message, Follow up, Meaningful Discussion)
  - GBD (Big Data) status (Yes, No, All)
  - Likely to Sell indicator (Yes, No, None)
  - Phone availability
  - Language preference (All, English, Spanish)

### 2. Search Results Display
- **Data Table Features:**
  - Sortable columns
  - Property name with URL link
  - Primary owner with URL link
  - Status indicator
  - GBD status icon
  - Likely to Sell image indicator
  - Last contacted date
  - Number of units
  - Number of properties owned
  - Phone number with status
  - Attempt date
  - Action buttons (Get BIG Data, Sidebar)

### 3. Pagination
- Page-based navigation
- Display page number
- Next/Previous buttons
- Configurable page size (default: 50 first page, 20 subsequent pages)
- Total record count display

### 4. Map Integration
- **Map Display:**
  - Show/Hide map toggle
  - Property markers with custom icons
  - Clickable markers for property details
  - Auto-zoom to fit all markers
  - Map state persistence (localStorage)

### 5. Speed Mode
- **Purpose:** Rapid browsing without extra panels
- **Features:**
  - Hides map, detail panel, and email panel
  - Maximizes table view
  - Persists state across sessions
  - Toggle on/off with notification

### 6. Export Functionality
- **CSV Export:**
  - Export current search results
  - Opens in new window (VF page)
  - Includes all filter parameters
  - Supports both Community and Internal users
  - Different URLs based on user profile

### 7. Save Search
- **Save Custom Searches:**
  - Name your search
  - Save all filter criteria
  - Load saved searches
  - Delete saved searches
  - Manage saved search list

### 8. Status Bucket Bar
- **Visual Status Overview:**
  - Open (Green)
  - Left Message (Blue)
  - Follow up (Red)
  - Meaningful Discussion (Yellow)
  - Count display for each status
  - Click to filter by status

### 9. Sorting
- **Sortable Fields:**
  - Property name
  - Primary owner
  - Last contacted date
  - Number of units
  - Number of properties owned
  - Phone number
  - Server-side sorting

### 10. Side Panel Integration
- **Owner Details Sidebar:**
  - Opens on row action
  - Displays owner information
  - Integrated with speed mode
  - Next/Previous navigation through results
  - Property and owner context

## User Profiles
- Supports Partner Community Users
- Supports Internal Users
- Different URL structures based on profile
- Community settings integration

## Technical Details

### State Management
- Uses `@track` for reactive properties
- localStorage for persistent settings (map, detail, email, speedMode)
- Offset-based pagination

### API Integration
- `getSearchProperties`: Fetch property results
- `getSearchPropertiesCounts`: Get total count
- `getSearchforStatusCounts`: Get status counts
- `GetMerketsDetails`: Get filter options
- `SaveSearchByOwnerId`: Manage saved searches
- `GetCurrentUserProfile`: User profile detection
- `GetCommunitySetting`: Community configuration

### Filter Labels
- Dynamic labels showing selected count
- Example: "Market (3)" when 3 markets selected
- Updates as filters change

### Performance Optimization
- Speed mode for faster browsing
- Configurable page sizes
- Server-side filtering and sorting
- Cached filter options

## Usage Scenarios

1. **Agent Search Flow:**
   - Agent applies filters (market, units, status)
   - Views results in table
   - Clicks sidebar button to see owner details
   - Navigates through results using next/previous
   - Logs call and updates status

2. **Bulk Export:**
   - Configure search filters
   - Click export CSV
   - Opens in new window with all results
   - Download for offline analysis

3. **Saved Search:**
   - Configure complex filter combination
   - Save search with descriptive name
   - Load saved search for daily prospecting
   - Update or delete as needed

## Future Enhancements
- Bulk actions on selected properties
- Advanced sorting (multi-column)
- Filter presets/templates
- Real-time collaboration indicators
- Mobile-optimized view
