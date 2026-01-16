# Communication & Activity Tracking

## Overview
Comprehensive system for logging, tracking, and managing all communications with property owners and prospects.

## Components

### 1. logACall
**Location:** `force-app/main/default/lwc/logACall/`

**Purpose:** Quick call logging interface

**Key Features:**
- Context-aware (works from Account or Property records)
- Dynamic form based on outcome selection
- Quick access from record pages
- Form show/hide toggle

**Call Outcomes:**
- Open
- Left Message
- Follow up
- Meaningful Discussion
- Unreachable w/ Provided Info

**Conditional Fields:**
When "Left Message", "Follow up", or "Meaningful Discussion" selected:
- Additional detail fields appear
- Comment field
- Follow-up date
- Next steps

### 2. logacallowners
**Location:** `force-app/main/default/lwc/logacallowners/`

**Purpose:** Display call history for specific owner

**Features:**
- Property-owner specific history
- Chronological call display
- Call outcome visible
- Date/time stamps
- Comments displayed

**Displayed Information:**
- Call outcome
- Call date/time
- Comments
- Associated property
- User who logged call

### 3. logACallSearch
**Location:** `force-app/main/default/lwc/logACallSearch/`

**Purpose:** Search and filter call logs

**Features:**
- Search by date range
- Filter by outcome
- Filter by owner
- Filter by property
- Export results

### 4. logACallAndNotes
**Location:** `force-app/main/default/lwc/logACallAndNotes/`

**Purpose:** Combined view of calls and notes

**Features:**
- Unified timeline view
- Calls and notes interleaved
- Chronological sorting
- Quick create for both
- Filter by type

### 5. logacallform
**Location:** `force-app/main/default/lwc/logacallform/`

**Purpose:** Detailed call logging form

**Features:**
- Full form interface
- All call fields
- Required field validation
- Related record association
- Save and create new option

**Form Fields:**
- Subject (Outcome)
- Date/Time
- Comments
- Duration
- Next steps
- Follow-up date
- Property association
- Owner association
- Lead sort fields (optional):
  - Potential Motivation to Sell
  - Looking For
  - Buyer Location

### 6. logacallShared
**Location:** `force-app/main/default/lwc/logacallShared/`

**Purpose:** Shared call logging components

**Features:**
- Reusable call form elements
- Shared validation logic
- Common field components

### 7. logACallWithFirstMeeting
**Location:** `force-app/main/default/lwc/logACallWithFirstMeeting/`

**Purpose:** Call logging integrated with first meeting scheduling

**Features:**
- Log call result
- Schedule first meeting in one flow
- Meeting probability
- Director assignment
- Follow-up automation

## Call Outcome Workflow

### Open
**Use Case:** Initial contact attempt, no answer
- No additional fields required
- Marks as attempted
- Updates attempt date
- Increments attempt count

### Left Message
**Use Case:** Left voicemail
- **Required Fields:**
  - Message details
  - Call back expectation
- **Actions:**
  - Updates status
  - Sets follow-up reminder
  - Tracks message content

### Follow Up
**Use Case:** Need to contact again
- **Required Fields:**
  - Follow-up date
  - Reason for follow-up
  - Next steps
- **Actions:**
  - Creates task/reminder
  - Updates lead status
  - Schedules next contact

### Meaningful Discussion
**Use Case:** Had substantial conversation
- **Required Fields:**
  - Discussion summary
  - Owner interest level
  - Next steps
  - Meeting probability (optional)
- **Actions:**
  - May trigger first meeting creation
  - Updates pipeline stage
  - Marks as qualified lead
  - Assigns to director (if applicable)

**Lead Sort Fields (for Meaningful Discussion):**
- **Potential Motivation to Sell:**
  - Increase Cash Flow
  - 1031 to Passive
  - Upgrade Location
  - Upgrade Building
  - Cash Out
  - Change Property Type
  - Move Out of Area

- **Looking For:**
  - GRM (Gross Rent Multiplier)
  - CAP (Capitalization Rate)
  - UPSIDE
  - PPSF Below Average
  - PPU Below Average
  - Year Built

- **Buyer Location:**
  - Downtown LA, East LA, West LA
  - West LA Beach Adjacent
  - Long Beach+
  - South Bay | Beach Adjacent
  - OC (Orange County) regions
  - San Fernando Valley
  - San Gabriel Valley
  - And many more specific locations

### Unreachable w/ Provided Info
**Use Case:** Cannot reach with current contact info
- **Actions:**
  - Triggers research request
  - Updates phone statuses
  - Marks for skip calling

## Activity Timeline

### Chronological Display
- All activities in one view
- Calls, notes, emails, letters
- Most recent first
- Filter by activity type
- Date range filtering

### Activity Types
1. **Calls:**
   - Outcome icon
   - Date/time
   - Duration
   - Comments preview

2. **Notes:**
   - Note icon
   - Title
   - Content preview
   - Edit/delete actions

3. **Emails:**
   - Email icon
   - Subject
   - Sent/received
   - Open tracking

4. **Letters:**
   - Letter icon
   - Send date
   - Delivery status
   - Template used

## Call Analytics

### Metrics Tracked
- Total calls made
- Calls by outcome
- Average call duration
- Contact rate
- Meaningful discussion rate
- Follow-up compliance

### Reports Available
- Daily call summary
- Agent performance
- Best calling times
- Outcome trends
- Conversion rates

## Integration Points

### Property Records
- Log call from property page
- Auto-populate property context
- Link call to property

### Account/Owner Records
- Log call from account page
- Auto-populate owner context
- Link call to owner

### Search Results
- Quick call button in results
- Log without leaving search
- Updates status in real-time

### Pipeline
- Calls trigger stage changes
- Meaningful discussions create opportunities
- First meeting scheduling

## Automation

### Status Updates
- Call outcome updates lead status
- Attempt date auto-updates
- Last contacted date updates
- Status bucket auto-assignment

### Task Creation
- Follow-up calls create tasks
- Reminders set automatically
- Calendar integration

### Notifications
- Follow-up reminders
- Missed follow-up alerts
- Team notifications on meaningful discussions

## Mobile Support
- Mobile-optimized call logging
- Quick outcome selection
- Voice-to-text for comments
- One-tap dial integration

## Best Practices

### Call Logging
1. **Log immediately** after call ends
2. **Be specific** in comments
3. **Set follow-up dates** when needed
4. **Use correct outcome** for reporting accuracy
5. **Update phone status** if number is bad

### Meaningful Discussions
1. **Capture all relevant details**
2. **Complete lead sort fields**
3. **Set realistic follow-up dates**
4. **Schedule first meeting if appropriate**
5. **Notify team of hot leads**

### Follow-ups
1. **Review daily follow-up list**
2. **Complete follow-ups on time**
3. **Update status after follow-up**
4. **Escalate if multiple attempts fail**

## Data Quality

### Required Information
- Date/time of call
- Outcome/result
- Comments (for certain outcomes)
- Associated property/owner

### Optional Information
- Call duration
- Lead sort criteria
- Meeting probability
- Director assignment

## Reporting

### Standard Reports
- Calls by User
- Calls by Outcome
- Calls by Date Range
- Meaningful Discussion Rate
- Follow-up Completion Rate

### Custom Reports
- Agent performance scorecards
- Best time to call analysis
- Outcome trend analysis
- Conversion funnel

## Future Enhancements
- AI-powered call summarization
- Automatic transcription
- Sentiment analysis
- Call recording integration
- Predictive best time to call
- Automated follow-up suggestions
