# Notes Management

## Overview
Comprehensive note-taking and management system for tracking important information about properties, owners, and interactions.

## Components

### getNotes
**Location:** `force-app/main/default/lwc/getNotes/`

**Purpose:** Display, create, edit, and manage notes

## Key Features

### 1. Note Display
- **Data Table View:**
  - Title column (URL-linked to note record)
  - Content column (full note text)
  - Action column (Edit/Delete)

- **Sorting:**
  - Sort by title
  - Chronological by creation date

### 2. Note Creation
- **Quick Create:**
  - New note button
  - Form modal
  - Required fields validation
  - Auto-save functionality

- **Form Fields:**
  - Title (required)
  - Content (required)
  - Property association
  - Owner association
  - Private/Public flag
  - Category/tags

### 3. Note Editing
- **Edit Actions:**
  - Click edit from row action
  - Opens edit form
  - Pre-populated with existing data
  - Save or cancel options

- **Inline Editing:**
  - Quick content updates
  - Title editing
  - Save on blur

### 4. Note Deletion
- **Delete Actions:**
  - Click delete from row action
  - Confirmation dialog
  - Permanent deletion
  - Success/error messaging

## Note Structure

### Note Object (Note__c)
- **Standard Fields:**
  - Name (Title)
  - Content__c (Note text)
  - Property__c (Related property)
  - Owner__c (Related owner)
  - IsPublic__c (Visibility)
  - Category__c (Classification)

- **System Fields:**
  - CreatedBy
  - CreatedDate
  - LastModifiedBy
  - LastModifiedDate

### Note Types
1. **Call Notes:** Linked to call logs
2. **Meeting Notes:** Linked to meetings
3. **Research Notes:** Property/owner research
4. **Follow-up Notes:** Action items
5. **General Notes:** Miscellaneous information

## Note Categories

### Property Notes
- Property condition
- Neighborhood insights
- Comparable sales
- Renovation potential
- Market trends

### Owner Notes
- Personal preferences
- Communication preferences
- Decision-making style
- Key motivations
- Family situation

### Transaction Notes
- Negotiation points
- Terms discussed
- Obstacles/concerns
- Deal structure ideas
- Closing timeline

## Access Control

### Public Notes
- Visible to all team members
- Shared in collaboration
- Synced to property/owner records

### Private Notes
- Visible only to creator
- Not shared with team
- Personal reminders
- Strategy notes

## Integration Points

### Property Records
- Notes tab on property detail
- Quick note from property page
- Note count displayed

### Owner Records
- Notes tab on owner detail
- Quick note from owner page
- Recent notes widget

### Activity Timeline
- Notes appear in timeline
- Sorted with other activities
- Filter by note type

### Search Integration
- Notes visible in sidebar
- Create note while searching
- Context-aware note creation

## Note Features

### Rich Text Support
- **Formatting:**
  - Bold, italic, underline
  - Bullet lists
  - Numbered lists
  - Links

- **Content:**
  - Long-form text
  - Contact information
  - Addresses
  - Numbers/calculations

### Attachments
- Attach files to notes
- Image attachments
- Document references
- Link to related records

### Tagging
- Category tags
- Custom tags
- Filter by tags
- Tag-based search

## Workflow Actions

### Note Creation Flow
1. Click "New Note" button
2. Note form appears
3. Enter title (required)
4. Enter content (required)
5. Select associations (property/owner)
6. Set visibility (public/private)
7. Add category/tags
8. Click Save
9. Success message
10. Note appears in list

### Note Edit Flow
1. Click Edit action
2. Edit form opens
3. Modify fields
4. Click Save
5. Confirmation message
6. Updated note displayed

### Note Delete Flow
1. Click Delete action
2. Confirmation dialog appears
3. Confirm deletion
4. Note removed from database
5. Success message
6. List refreshes

## Data Columns

### Title Column
- **Type:** URL
- **Target:** _blank (new tab)
- **Tooltip:** Shows full title
- **Sortable:** Yes
- **Link:** Points to Note__c record

### Content Column
- **Type:** Text
- **Display:** Full content
- **Truncation:** None
- **Sortable:** No

### Actions Column
- **Type:** Action menu
- **Actions:**
  - Edit: Opens edit form
  - Delete: Triggers delete confirmation
- **Alignment:** Right

## Search & Filter

### Search Notes
- Search by title
- Search by content
- Search by date range
- Search by creator
- Search by category

### Filter Options
- By property
- By owner
- By date created
- By last modified
- By public/private
- By category

## Best Practices

### Note Writing
1. **Be Specific:** Include relevant details
2. **Use Clear Titles:** Make notes easy to find
3. **Date-Stamp Important Info:** Include dates in content
4. **Tag Appropriately:** Use consistent categorization
5. **Review Regularly:** Keep notes current

### Note Organization
1. **Consistent Categories:** Use standard categories
2. **Delete Outdated Notes:** Keep system clean
3. **Link to Records:** Always associate with property/owner
4. **Use Public Wisely:** Share relevant info with team
5. **Private for Strategy:** Keep personal strategy notes private

### Content Guidelines
1. **Professional Language:** Maintain professionalism
2. **Factual Information:** Record facts, not assumptions
3. **Action Items:** Include next steps
4. **Contact Details:** Record important contact info
5. **Key Dates:** Note important dates and deadlines

## Use Cases

### Use Case 1: Call Follow-up Note
**Scenario:** Just had call with property owner
1. Open owner details
2. Click new note
3. Title: "Call with [Owner] - [Date]"
4. Content: Discussion summary, next steps
5. Public: Yes (share with team)
6. Category: Call Note
7. Save

### Use Case 2: Property Research Note
**Scenario:** Researched property comparables
1. Open property detail
2. Click new note
3. Title: "Comparable Analysis - [Date]"
4. Content: Comp details, price analysis
5. Public: Yes
6. Category: Research Note
7. Save

### Use Case 3: Strategy Note
**Scenario:** Planning approach for difficult owner
1. Open owner detail
2. Click new note
3. Title: "Approach Strategy"
4. Content: Strategy details, talking points
5. Public: No (private)
6. Category: Strategy Note
7. Save

## Reporting

### Note Metrics
- Total notes created
- Notes per property
- Notes per owner
- Notes by category
- Notes by user
- Note creation trends

### Activity Reports
- Most noted properties
- Most active users
- Category distribution
- Note activity over time

## Technical Details

### Data Loading
- Lazy loading for performance
- Real-time updates
- Pagination for large lists
- Infinite scroll option

### Performance
- Optimized queries
- Caching strategy
- Minimal re-renders
- Efficient data structure

### Error Handling
- Save validation
- Network error handling
- Duplicate detection
- User-friendly error messages

## Mobile Considerations
- Responsive note forms
- Touch-friendly actions
- Voice-to-text support
- Offline note creation
- Sync when connected

## Future Enhancements
- Voice note recording
- AI-powered note suggestions
- Auto-tagging based on content
- Note templates
- Collaborative notes
- Note sharing with external parties
- Note analytics and insights
- Smart reminders based on note content
