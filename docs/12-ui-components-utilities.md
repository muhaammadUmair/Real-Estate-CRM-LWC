# UI Components & Utilities

## Overview
Reusable UI components and utility functions that support the entire application.

## Components

### 1. datePicker
**Location:** `force-app/main/default/lwc/datePicker/`

**Purpose:** Custom date range picker with dual date selection

**Features:**
- **Date Range Selection:**
  - Select from date
  - Select to date
  - Visual date highlighting
  - Intuitive interface

- **Calendar Navigation:**
  - Previous month
  - Next month
  - Go to today
  - Month/Year display

- **Date Display:**
  - Formatted date strings
  - Custom date formats
  - Range display
  - Clear selection

**Methods:**
- `myNameIs()`: Get picker instance name
- `showMe()`: Display picker
- `hideMe()`: Hide picker
- `initializeTime()`: Initialize date range
- `deleteTime()`: Clear date selection
- `setSelected(date)`: Set selected date

### 2. dateRangeComponent
**Location:** `force-app/main/default/lwc/dateRangeComponent/`

**Purpose:** Date range selection component

**Features:**
- From/To date selection
- Preset ranges (Today, Last 7 days, Last 30 days)
- Custom range input
- Quick selection buttons

### 3. spinner
**Location:** `force-app/main/default/lwc/spinner/`

**Purpose:** Loading spinner indicator

**Features:**
- Show/hide functionality
- Overlay backdrop
- Customizable size
- Customizable message
- Centered positioning

**Usage:**
```javascript
import { showSpinner, hideSpinner } from 'c/util';
showSpinner(this);
// ... async operation
hideSpinner(this);
```

### 4. paginator
**Location:** `force-app/main/default/lwc/paginator/`

**Purpose:** Pagination controls for data tables

**Features:**
- Next/Previous buttons
- Page number display
- Total pages display
- First/Last page navigation
- Disable logic for boundaries

### 5. bucketbar
**Location:** `force-app/main/default/lwc/bucketbar/`

**Purpose:** Visual status bucket bar with counts

**Features:**
- **Status Buckets:**
  - Open (Green)
  - Left Message (Blue)
  - Follow Up (Red)
  - Meaningful Discussion (Yellow)

- **Bucket Interaction:**
  - Click to select/deselect
  - Multi-select support
  - Active/inactive states
  - Color-coded indicators

- **Count Display:**
  - Real-time counts
  - Update on filter change
  - Visual feedback

- **Status Filtering:**
  - Click bucket to filter
  - Multiple bucket selection
  - All/None selection
  - Status update events

**Methods:**
- `getStatusCount()`: Update bucket counts
- `handleBucletClick()`: Handle bucket selection
- `updateStatus()`: Emit status change event

### 6. imageControl
**Location:** `force-app/main/default/lwc/imageControl/`

**Purpose:** Image display and control component

**Features:**
- Image preview
- Zoom in/out
- Rotate
- Download
- Full-screen view

### 7. quickLinks
**Location:** `force-app/main/default/lwc/quickLinks/`

**Purpose:** Quick navigation links panel

**Features:**
- Frequently used links
- Context-sensitive links
- Collapsible panel
- Icon-based navigation

### 8. util
**Location:** `force-app/main/default/lwc/util/`

**Purpose:** Shared utility functions

**Functions:**

#### showSpinner(component)
- Shows loading spinner
- Adds overlay
- Disables interactions
- Component context

#### hideSpinner(component)
- Hides loading spinner
- Removes overlay
- Re-enables interactions
- Component context

#### sortBy(field, reverse, primer)
- Array sorting function
- Field-based sorting
- Ascending/descending
- Custom primer function

**Usage:**
```javascript
import { sortBy } from 'c/util';
array.sort(sortBy('fieldName', 'asc'));
```

### 9. salesforceCodexDataTable
**Location:** `force-app/main/default/lwc/salesforceCodexDataTable/`

**Purpose:** Advanced data table with extended features

**Features:**
- Sortable columns
- Inline editing
- Row actions
- Custom cell renderers
- Responsive design
- Virtual scrolling

### 10. dynamicRecordCreationRows
**Location:** `force-app/main/default/lwc/dynamicRecordCreationRows/`

**Purpose:** Dynamically add/remove form rows

**Features:**
- Add new row
- Remove row
- Row validation
- Dynamic form fields
- Bulk data entry

## Event Management Components

### 1. handleEvent
**Location:** `force-app/main/default/lwc/handleEvent/`

**Purpose:** Central event handling

**Features:**
- Custom event handling
- Event delegation
- Event bubbling
- Event capture

### 2. registerEvent
**Location:** `force-app/main/default/lwc/registerEvent/`

**Purpose:** Event registration system

**Features:**
- Register custom events
- Event listeners
- Unregister events
- Event lifecycle management

### 3. one_pubsub
**Location:** `force-app/main/default/lwc/one_pubsub/`

**Purpose:** Pub-sub event system for component communication

**Features:**
- **Publish Events:**
  - Fire events from any component
  - Event name and payload
  - Broadcast to subscribers

- **Subscribe to Events:**
  - Listen for specific events
  - Callback function
  - Unsubscribe capability

- **Event Types:**
  - Custom events
  - System events
  - Cross-component communication

**Usage:**
```javascript
// Subscribe
this.subscription = subscribe('eventName', this.handleEvent.bind(this));

// Publish
publish('eventName', { data: value });

// Unsubscribe
unsubscribe(this.subscription);
```

## Social & Collaboration Components

### 1. chatterFeed
**Location:** `force-app/main/default/lwc/chatterFeed/`

**Purpose:** Display Salesforce Chatter feed

**Features:**
- Feed display
- Post creation
- Comments
- Likes
- File attachments
- Mentions

### 2. coAgentCompo
**Location:** `force-app/main/default/lwc/coAgentCompo/`

**Purpose:** Co-agent collaboration components

**Features:**
- Agent selection
- Role assignment
- Commission split
- Communication

## Calendar Components

### 1. jsCalendar
**Location:** `force-app/main/default/lwc/jsCalendar/`

**Purpose:** JavaScript calendar implementation

**Features:**
- Month view
- Day selection
- Event display
- Date navigation
- Custom styling

### 2. calendlyComponent
**Location:** `force-app/main/default/lwc/calendlyComponent/`

**Purpose:** Calendly integration component

**Features:**
- Embedded Calendly widget
- Meeting scheduling
- Event tracking
- Calendar sync

## Stage Management Components

### 1. stagePageLayout
**Location:** `force-app/main/default/lwc/stagePageLayout/`

**Purpose:** Single stage page layout

**Features:**
- Stage-specific layout
- Field visibility
- Action buttons
- Progress indicator

### 2. stagePageLayouts
**Location:** `force-app/main/default/lwc/stagePageLayouts/`

**Purpose:** Multiple stage layouts management

**Features:**
- Stage-based routing
- Layout switching
- Stage progression
- Field requirements

## Test Components

### 1. testDisc
**Location:** `force-app/main/default/lwc/testDisc/`

**Purpose:** DISC personality test component

**Features:**
- Test questions
- Score calculation
- Results display
- Profile visualization

### 2. testForChild
**Location:** `force-app/main/default/lwc/testForChild/`

**Purpose:** Child component testing

**Features:**
- Parent-child communication
- Event testing
- Data flow testing
- Component lifecycle

## Income & Expenses Components

### 1. incomeAndExpenses
**Location:** `force-app/main/default/lwc/incomeAndExpenses/`

**Purpose:** Income and expense tracking

**Features:**
- Income entry
- Expense entry
- Category management
- Summary calculations

### 2. statementsHistoryAndManage
**Location:** `force-app/main/default/lwc/statementsHistoryAndManage/`

**Purpose:** Financial statement history and management

**Features:**
- Statement list
- Version history
- Upload statements
- Download/view
- Analysis tools

## Best Practices

### Component Usage
1. **Reusability:** Use shared components when possible
2. **Consistency:** Follow standard patterns
3. **Documentation:** Comment complex logic
4. **Error Handling:** Always handle errors gracefully
5. **Performance:** Optimize for speed

### Event Handling
1. **Use pub-sub:** For cross-component communication
2. **Descriptive Names:** Use clear event names
3. **Clean Up:** Unsubscribe when component destroyed
4. **Error Handling:** Handle event errors
5. **Documentation:** Document events fired/consumed

### Utility Functions
1. **Import When Needed:** Don't import unused functions
2. **Consistent Usage:** Follow standard patterns
3. **Error Handling:** Validate inputs
4. **Performance:** Optimize for common cases
5. **Testing:** Test utility functions thoroughly

## Performance Optimization

### Loading Optimization
- Lazy loading components
- Code splitting
- Minimal bundle size
- Efficient imports

### Rendering Optimization
- Virtual scrolling
- Pagination
- Conditional rendering
- Memoization

### Event Optimization
- Debouncing
- Throttling
- Event delegation
- Unsubscribe cleanup

## Accessibility

### Standards
- WCAG 2.1 AA compliance
- Keyboard navigation
- Screen reader support
- Focus management
- ARIA labels

### Component Accessibility
- Semantic HTML
- Proper labels
- Focus indicators
- Keyboard shortcuts
- Error announcements

## Future Enhancements
- More reusable components
- Advanced data table features
- Enhanced date pickers
- Better mobile components
- Accessibility improvements
- Performance monitoring
- Component library documentation
- Visual component gallery
- Usage analytics
- A/B testing framework
