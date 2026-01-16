# Owner/Contact Management

## Overview
The Owner/Contact Management system provides comprehensive tools for managing property owners, their contact information, and relationships with properties.

## Components

### 1. ownerDetails
**Location:** `force-app/main/default/lwc/ownerDetails/`

**Purpose:** Display and manage detailed owner information

**Key Features:**
- Owner information display
- Primary owner management
- DISC personality assessment visualization
- Last contacted date tracking
- Purchase history (date and price)
- Navigation between owners
- Stage-based workflow integration
- Next/Previous owner navigation

**Stage Support:**
- Meaningful Discussion
- First Meeting
- Market Analysis (Proposal stage)

**Data Displayed:**
- Owner name and contact details
- Property ownership information
- Communication history
- DISC profile scores (Dominance, Influence, Steadiness, Conscientiousness)
- Purchase date and price
- Last contacted information
- User photo (if available)

### 2. propertyOwnerManager
**Location:** `force-app/main/default/lwc/propertyOwnerManager/`

**Purpose:** Manage multiple owners for a single property

**Key Features:**
- **Multiple Owner Support:**
  - Display all owners for a property
  - Primary owner designation
  - Radio button selection for primary owner
  - Visual indication of current primary owner

- **Phone Number Management:**
  - Up to 10 phone numbers per owner
  - Phone status indicators (Good/Bad/Unknown)
  - Show/hide good phone numbers
  - Primary phone designation
  - Status dropdown for each phone

- **Owner Forms:**
  - Expandable owner details
  - Show/hide form functionality
  - Edit owner information
  - Link to full owner record

- **Primary Owner Selection:**
  - Radio button interface
  - Immediate visual feedback
  - Updates primary owner flag
  - Updates property relationship

**Phone Status Options:**
- Good
- Bad
- Unknown

**Form Actions:**
- Show/Hide owner details
- Set as primary owner
- View full owner record
- Update phone statuses

### 3. mergeOwners
**Location:** `force-app/main/default/lwc/mergeOwners/`

**Purpose:** Identify and merge duplicate owner/account records

**Key Features:**
- **Duplicate Detection:**
  - Based on billing street address
  - Groups potential duplicates
  - Sorts by name for easy review

- **Master Record Selection:**
  - Click to select master record
  - Multiple selection within group
  - Visual indication of selected records
  - Color-coded selection (variant)

- **Merge Functionality:**
  - Select multiple records to merge
  - Designate master record
  - Preview before merge
  - Success/error messaging

- **Pagination:**
  - Page-based navigation
  - Display page number
  - Previous/Next buttons
  - Handles large duplicate sets

- **Profile Support:**
  - Partner Community User URLs
  - Internal User URLs
  - Community settings integration

**Merge Process:**
1. View duplicate groups
2. Select records to merge within group
3. Designate master record
4. Confirm merge
5. System merges records and related data

### 4. ownerDetailsSubtab
**Location:** `force-app/main/default/lwc/ownerDetailsSubtab/`

**Purpose:** Display owner details in subtab format

**Features:**
- Subtab-compatible owner information
- Integrated with main owner details
- Supports tabbed interface

### 5. propertyOwner
**Location:** `force-app/main/default/lwc/propertyOwner/`

**Purpose:** Property-owner relationship management

**Features:**
- Property-owner associations
- Ownership details
- Relationship metadata

## Owner Data Structure

### Owner Record Fields
- **Identification:**
  - Owner ID
  - Name
  - External ID

- **Contact Information:**
  - Phone numbers (1-10)
  - Phone statuses
  - Email addresses
  - Physical address

- **Property Relationships:**
  - Primary owner flag
  - Number of properties owned
  - Current updating property

- **Communication:**
  - Last contacted date
  - Attempt date
  - Language preference
  - Lead status

- **DISC Profile:**
  - Dominance score
  - Influence score
  - Steadiness score
  - Conscientiousness score
  - Primary trait
  - Secondary trait

- **Purchase History:**
  - Purchase date
  - Purchase price
  - Date acquired

## DISC Personality Assessment

### DISC Scoring
- **Dominance (D):** Results-oriented, direct
- **Influence (I):** Enthusiastic, outgoing
- **Steadiness (S):** Cooperative, supportive
- **Conscientiousness (C):** Analytical, detail-oriented

### Display Features
- Visual DISC chart
- First and second dominant traits
- Score values for all traits
- Helps agents tailor communication style

## Navigation Features

### Owner Navigation
- **Next Button:**
  - Move to next owner in list
  - Maintains search context
  - Disables at last record

- **Previous Button:**
  - Move to previous owner
  - Returns to prior record
  - Disables at first record

- **Index Tracking:**
  - Current position in results
  - Total number of results
  - Visual feedback on position

## Integration Points

### Search Integration
- Launched from search results
- Maintains filter context
- Returns to search with updates

### Communication Integration
- Links to call logging
- Links to notes
- Links to email
- Links to letters

### Pipeline Integration
- First Meeting component
- Proposal component
- Stage-specific views

## User Profile Support

### Community Users
- Custom URL structure
- Community settings integration
- Limited field visibility

### Internal Users
- Standard Salesforce URLs
- Full field access
- Advanced features

## Technical Implementation

### Data Loading
- Apex Continuation for owner data
- Wire services for real-time updates
- Lazy loading for performance

### State Management
- Current owner tracking
- Property context
- Stage context
- Navigation state

### Event Communication
- Custom events for updates
- Parent-child communication
- Sibling component updates

## Usage Scenarios

### Scenario 1: View Owner Details
1. Search for properties
2. Click sidebar icon for property
3. View owner details panel
4. Review DISC profile
5. Check phone statuses
6. View communication history

### Scenario 2: Set Primary Owner
1. Open property owner manager
2. View all owners for property
3. Select new primary owner (radio button)
4. System updates primary flag
5. Updates reflected in search

### Scenario 3: Merge Duplicates
1. Navigate to merge owners page
2. Review duplicate groups
3. Select records to merge
4. Choose master record
5. Confirm and merge
6. Duplicates consolidated

### Scenario 4: Navigate Owners
1. Open owner details from search
2. Review current owner
3. Click "Next" to view next owner
4. Continue through list
5. Click "Previous" to go back
6. Close panel when done

## Best Practices

1. **Always verify primary owner** before making changes
2. **Check DISC profile** before calling to tailor approach
3. **Review phone statuses** before dialing
4. **Merge duplicates regularly** to maintain data quality
5. **Use navigation buttons** to efficiently review multiple owners
6. **Document communication** in notes immediately

## Data Quality

### Duplicate Prevention
- Regular duplicate review
- Merge similar records
- Standardize address formats

### Phone Number Quality
- Mark bad numbers immediately
- Update status after each call
- Remove invalid numbers

### Owner Information
- Keep contact details current
- Update DISC profiles
- Track purchase history
