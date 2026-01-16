# Pipeline & Meeting Management

## Overview
Comprehensive system for managing the sales pipeline, from first contact through closing, with emphasis on meeting scheduling and management.

## Components

### 1. pipelinePropertyComp
**Location:** `force-app/main/default/lwc/pipelinePropertyComp/`

**Purpose:** Display and manage properties in the pipeline

### 2. pipelineStatements
**Location:** `force-app/main/default/lwc/pipelineStatements/`

**Purpose:** Manage financial statements related to pipeline properties

### 3. createPipeLineMeeting
**Location:** `force-app/main/default/lwc/createPipeLineMeeting/`

**Purpose:** Create new pipeline meetings with director assignment

### 4. firstMeetingDetail
**Location:** `force-app/main/default/lwc/firstMeetingDetail/`

**Purpose:** Manage first meeting details, including rescheduling and cancellation

## Pipeline Stages

### Stage Progression
1. **Open:** Initial contact attempts
2. **Left Message:** Voicemail left, awaiting callback
3. **Follow Up:** Scheduled follow-up contact
4. **Meaningful Discussion:** Substantive conversation
5. **First Meeting:** In-person or virtual meeting scheduled
6. **Market Analysis:** Property analysis and proposal preparation
7. **Proposal Presented:** Formal proposal delivered
8. **Negotiation:** Terms being discussed
9. **Under Contract:** Agreement signed
10. **Closed:** Transaction completed

### Stage Transitions
- Automatic transitions based on activities
- Manual stage updates
- Stage-specific required fields
- Stage change notifications

## Meeting Management

### Meeting Types
- **First Meeting:** Initial meeting with property owner
- **Follow-up Meeting:** Additional discussions
- **Proposal Meeting:** Present formal proposal
- **Property Tour:** Site visit and inspection
- **Negotiation Meeting:** Discuss terms
- **Closing Meeting:** Final signing

### First Meeting Creation

#### Director Selection
**Available Directors:**
- Steve Bogoyevac
- David O'Keefe
- Izzy Sanchez
- Mike Kenworthy

**Director Images:**
- Professional photos displayed
- Radio button selection
- Director assignment to meeting

#### Meeting Fields
- **Meeting Status:**
  - Tentative: Not confirmed
  - Confirmed: Owner confirmed attendance
  - Completed: Meeting held
  - Cancelled: Meeting cancelled
  - No-Show: Owner didn't attend

- **Meeting Probability:**
  - Percentage (0-100%)
  - Indicates likelihood of deal
  - Affects pipeline forecasting

- **Meeting Duration:**
  - 15 minutes
  - 30 minutes
  - 45 minutes
  - 1 hour
  - 1 hour 30 minutes
  - 2 hours
  - 2 hours 30 minutes
  - 3 hours

- **Meeting Type:**
  - First Meeting
  - Follow-up
  - Proposal Presentation
  - Property Tour
  - Negotiation
  - Closing

- **Meeting Location:**
  - Property site
  - Office
  - Coffee shop
  - Virtual (Zoom/phone)
  - Other

### Meeting Status Management

#### Status Options
- **Tentative:**
  - Initial status for new meetings
  - Owner has not confirmed
  - Reminder emails sent
  - May require confirmation call

- **Confirmed:**
  - Owner confirmed attendance
  - Meeting details finalized
  - Calendar invite sent
  - Preparation tasks triggered

- **Completed:**
  - Meeting successfully held
  - Notes required
  - Follow-up tasks created
  - Stage may advance

- **Cancelled:**
  - Meeting cancelled
  - Reason documented
  - Reschedule option available
  - Notification sent

- **No-Show:**
  - Owner didn't attend
  - Follow-up required
  - May indicate lower interest
  - Reschedule attempt

### Meeting Standing (when status is Confirmed)
- **Tentative:** Still awaiting final confirmation
- **Confirmed:** Fully confirmed and ready

## First Meeting Detail Component

### Features
- **Meeting Information Display:**
  - Director name
  - Meeting probability
  - Meeting status
  - Meeting notes
  - Date and time

- **Actions Available:**
  - Reschedule meeting
  - Cancel meeting
  - Update status
  - Add/edit notes
  - Mark as completed

- **Fix/Unfix Panel:**
  - Pin panel to screen
  - Scroll with content
  - Unfix to release
  - Event communication to parent

### Reschedule Meeting
**Process:**
1. Click reschedule button
2. Select new date/time
3. Update duration if needed
4. Add reschedule reason
5. Notify owner
6. Update calendar
7. Save changes

**Rescheduling Triggers:**
- Owner request
- Conflict arose
- Weather/emergency
- Director unavailable
- Property issue

### Cancel Meeting
**Process:**
1. Click cancel button
2. Confirmation dialog
3. Select cancellation reason
4. Decide on opportunity status:
   - Keep opportunity (reschedule later)
   - Close opportunity
5. Notify owner
6. Update records
7. Remove from calendar

**Cancellation Reasons:**
- Owner not interested
- Property sold elsewhere
- Timing not right
- Cannot reach owner
- Owner unresponsive
- Other

### Meeting Notes
**Purpose:** Capture important information from meeting

**Note Fields:**
- Meeting summary
- Owner feedback
- Property condition notes
- Owner motivations
- Concerns/objections
- Next steps
- Follow-up tasks

**Note Actions:**
- Add during meeting
- Edit after meeting
- Share with team
- Link to property/owner
- Include in pipeline report

## Pipeline Property Component

### Property Display
- **Property Information:**
  - Property name
  - Address
  - Number of units
  - Property type
  - Market/Neighborhood

- **Owner Information:**
  - Primary owner name
  - Contact information
  - Number of properties owned
  - Ownership duration

- **Pipeline Information:**
  - Current stage
  - Days in stage
  - Next action
  - Assigned director
  - Meeting scheduled

### Pipeline Actions
- Schedule meeting
- Update stage
- Add note
- Log call
- Send proposal
- View history

## Pipeline Statements

### Financial Statement Management
- **Upload Statements:**
  - Rent roll
  - P&L (Profit & Loss)
  - Balance sheet
  - Tax returns
  - Operating statements

- **Statement Analysis:**
  - Income verification
  - Expense review
  - NOI calculation
  - Cap rate analysis
  - Cash flow projection

- **Statement Storage:**
  - Secure document storage
  - Version control
  - Access control
  - Audit trail

## Meeting Workflow Integration

### Pre-Meeting
1. Meeting created in system
2. Director assigned and notified
3. Owner receives confirmation
4. Property research compiled
5. Meeting agenda prepared
6. Calendar event created

### During Meeting
1. Access meeting details
2. Take notes in real-time
3. Update probability if needed
4. Capture action items
5. Schedule follow-up if appropriate

### Post-Meeting
1. Mark meeting as completed
2. Complete meeting notes
3. Update opportunity stage
4. Create follow-up tasks
5. Send thank you email
6. Schedule next meeting if needed

## Calendly Integration

### Features
- Embedded Calendly widget
- Real-time availability
- Automatic scheduling
- Calendar synchronization
- Confirmation emails
- Reminder notifications

### Meeting Booking Flow
1. Owner clicks scheduling link
2. Views director availability
3. Selects preferred time
4. Provides contact information
5. Confirms booking
6. Receives confirmation
7. Meeting created in CRM
8. Director notified

## Pipeline Reporting

### Pipeline Metrics
- **Overall Metrics:**
  - Total opportunities
  - Total pipeline value
  - Win rate
  - Average deal size
  - Average days to close

- **By Stage:**
  - Count in each stage
  - Value in each stage
  - Average time in stage
  - Conversion rate to next stage
  - Stage velocity

- **By Director:**
  - Opportunities assigned
  - Meetings scheduled
  - Win rate
  - Average deal size
  - Revenue generated

### Meeting Reports
- Meetings scheduled
- Meetings completed
- No-show rate
- Reschedule rate
- Meeting-to-deal conversion

## Best Practices

### Meeting Scheduling
1. **Timely Scheduling:** Schedule within 48 hours of meaningful discussion
2. **Confirmation:** Always confirm meeting day before
3. **Preparation:** Review property details before meeting
4. **Punctuality:** Arrive early, respect owner's time
5. **Follow-up:** Send recap email within 24 hours

### Meeting Management
1. **Take Notes:** Capture all important details
2. **Action Items:** Document next steps clearly
3. **Update Status:** Mark completed promptly
4. **Share Info:** Share relevant notes with team
5. **Schedule Follow-up:** Book next meeting before leaving

### Pipeline Management
1. **Regular Reviews:** Review pipeline weekly
2. **Update Stages:** Keep stages current
3. **Clean Data:** Remove dead opportunities
4. **Forecast Accurately:** Use realistic probabilities
5. **Track Metrics:** Monitor key performance indicators

## Integration Points

### Calendar Integration
- Sync with Google Calendar
- Sync with Outlook
- Two-way sync
- Conflict detection
- Availability checking

### Email Integration
- Meeting invitations
- Confirmation emails
- Reminder emails
- Thank you emails
- Follow-up emails

### Task Management
- Pre-meeting tasks
- Post-meeting tasks
- Follow-up reminders
- Action item tracking

## Future Enhancements
- AI-powered meeting scheduling
- Video meeting integration
- Automatic meeting transcription
- Meeting analytics and insights
- Predictive pipeline forecasting
- Smart meeting recommendations
- Automated meeting preparation
- Post-meeting action automation
- Meeting outcome prediction
- Advanced pipeline visualization
