# Real Estate CRM Documentation

Welcome to the Real Estate CRM documentation. This system provides comprehensive tools for property acquisition, owner relationship management, and sales pipeline tracking.

## Quick Links

### Getting Started
- [Project Overview & Architecture](00-project-overview.md) - System architecture and technical stack

### Feature Documentation

#### Core Features
1. [Property Search & Management](01-property-search-management.md)
   - Advanced property search
   - Multi-criteria filtering
   - Map integration
   - CSV export
   - Saved searches

2. [Owner/Contact Management](02-owner-contact-management.md)
   - Owner details and DISC profiles
   - Primary owner management
   - Duplicate merging
   - Multi-owner properties

3. [Communication & Activity Tracking](03-communication-activity-tracking.md)
   - Call logging system
   - Activity timeline
   - Multiple outcome types
   - Follow-up management

4. [Notes Management](04-notes-management.md)
   - Create and edit notes
   - Property/owner association
   - Public/private notes
   - Rich text support

5. [Phone & Email Management](05-phone-email-management.md)
   - Phone number validation
   - Email verification
   - Status tracking
   - Primary contact designation

6. [Letter/Mail Campaign Management](06-letter-mail-campaign-management.md)
   - Letter templates
   - Direct mail campaigns
   - Delivery tracking
   - Response monitoring

#### Pipeline & Sales
7. [Pipeline & Meeting Management](07-pipeline-meeting-management.md)
   - Sales pipeline stages
   - Meeting scheduling
   - Director assignment
   - Calendly integration

8. [Proposal Management](08-proposal-management.md)
   - Proposal creation
   - Version tracking
   - Co-agent management
   - Negotiation tracking

9. [Due Diligence & File Management](09-due-diligence-file-management.md)
   - Document upload and categorization
   - File version control
   - Due diligence checklist
   - Secure storage

#### Advanced Features
10. [Mapping & Visualization](10-mapping-visualization.md)
    - Interactive property maps
    - Custom markers
    - Geographic analysis
    - Map-table synchronization

11. [Research & Data Management](11-research-data-management.md)
    - Unreachable owner research
    - Skip tracing integration
    - Data quality management
    - Deleted record recovery

12. [UI Components & Utilities](12-ui-components-utilities.md)
    - Reusable components
    - Date pickers
    - Status buckets
    - Utility functions

## Document Organization

### By User Role

#### Real Estate Agents
- [Property Search & Management](01-property-search-management.md)
- [Owner/Contact Management](02-owner-contact-management.md)
- [Communication & Activity Tracking](03-communication-activity-tracking.md)
- [Phone & Email Management](05-phone-email-management.md)
- [Mapping & Visualization](10-mapping-visualization.md)

#### Senior Directors
- [Pipeline & Meeting Management](07-pipeline-meeting-management.md)
- [Proposal Management](08-proposal-management.md)
- [Due Diligence & File Management](09-due-diligence-file-management.md)

#### Research Team
- [Phone & Email Management](05-phone-email-management.md)
- [Research & Data Management](11-research-data-management.md)

#### Administrators
- [Project Overview & Architecture](00-project-overview.md)
- [UI Components & Utilities](12-ui-components-utilities.md)
- All feature documentation

### By Workflow

#### Lead Generation Workflow
1. [Property Search & Management](01-property-search-management.md) - Find properties
2. [Owner/Contact Management](02-owner-contact-management.md) - Identify owners
3. [Communication & Activity Tracking](03-communication-activity-tracking.md) - Initial contact
4. [Phone & Email Management](05-phone-email-management.md) - Contact validation

#### Pipeline Workflow
1. [Communication & Activity Tracking](03-communication-activity-tracking.md) - Log meaningful discussion
2. [Pipeline & Meeting Management](07-pipeline-meeting-management.md) - Schedule meeting
3. [Proposal Management](08-proposal-management.md) - Create proposal
4. [Due Diligence & File Management](09-due-diligence-file-management.md) - Collect documents

#### Data Quality Workflow
1. [Owner/Contact Management](02-owner-contact-management.md) - Identify duplicates
2. [Research & Data Management](11-research-data-management.md) - Research unreachable
3. [Phone & Email Management](05-phone-email-management.md) - Validate contacts

## Feature Matrix

| Feature | Agent | Director | Research | Admin |
|---------|-------|----------|----------|-------|
| Property Search | ✓ | ✓ | - | ✓ |
| Owner Management | ✓ | ✓ | ✓ | ✓ |
| Call Logging | ✓ | ✓ | - | ✓ |
| Notes | ✓ | ✓ | ✓ | ✓ |
| Phone/Email | ✓ | ✓ | ✓ | ✓ |
| Letters | ✓ | ✓ | - | ✓ |
| Pipeline | ✓ | ✓ | - | ✓ |
| Proposals | ✓ | ✓ | - | ✓ |
| Due Diligence | ✓ | ✓ | - | ✓ |
| Mapping | ✓ | ✓ | - | ✓ |
| Research | - | - | ✓ | ✓ |
| Deleted Records | - | - | - | ✓ |

## Component Reference

### Search & Filter Components
- **searchPropertyFilter** - Main search interface
- **bucketbar** - Status visualization
- **deletesearch** - Saved search management
- **leadSortRecord** - Lead sorting

### Owner Components
- **ownerDetails** - Owner detail panel
- **propertyOwnerManager** - Multi-owner management
- **mergeOwners** - Duplicate merging
- **ownerDetailsSubtab** - Subtab view

### Communication Components
- **logACall** - Quick call logging
- **logacallowners** - Owner call history
- **logACallSearch** - Search calls
- **logacallform** - Detailed call form
- **logACallAndNotes** - Combined view
- **logacallShared** - Shared components
- **logACallWithFirstMeeting** - Meeting integration

### Note Components
- **getNotes** - Note management
- **NOTE_OBJECT** - Note data object

### Contact Components
- **getOwnerPhones** - Phone management
- **getOwnerPhonesChild** - Phone child component
- **ownerPhoneList** - Phone list view
- **getOwnweEmail** - Email management

### Letter Components
- **getLetters** - Letter history
- **sendLetter** - Send letters
- **letterhead** - Letter header
- **letterhtml** - HTML rendering

### Pipeline Components
- **pipelinePropertyComp** - Pipeline properties
- **pipelineStatements** - Financial statements
- **createPipeLineMeeting** - Create meetings
- **firstMeetingDetail** - Meeting details

### Proposal Components
- **proposalSideBar** - Proposal sidebar
- **proposalSummaryCompo** - Proposal summary
- **proposalHistory** - History tracking
- **updateProposal** - Update proposals
- **rescheduleProposal** - Reschedule meetings
- **manageProposalCoAgents** - Co-agent management

### Document Components
- **dueDiligence** - Due diligence hub
- **fileUpload** - File upload
- **propertyPhotoSideBar** - Photo management

### Map Components
- **leafletMap** - Interactive map
- **leafletExample** - Map examples
- **lightningExampleMapSingleMarker** - Single marker

### Research Components
- **unreachableResearch** - Research interface
- **getDeletedRecords** - Deleted records

### UI Components
- **datePicker** - Date range picker
- **dateRangeComponent** - Date range selector
- **spinner** - Loading indicator
- **paginator** - Pagination controls
- **bucketbar** - Status buckets
- **imageControl** - Image control
- **quickLinks** - Quick navigation
- **util** - Utility functions

### Social Components
- **chatterFeed** - Chatter integration
- **coAgentCompo** - Co-agent collaboration

### Calendar Components
- **jsCalendar** - JavaScript calendar
- **calendly** - Calendly integration
- **calendlyComponent** - Calendly component

### Event Components
- **handleEvent** - Event handling
- **registerEvent** - Event registration
- **one_pubsub** - Pub-sub system

### Other Components
- **stagePageLayout** - Stage layout
- **stagePageLayouts** - Multiple layouts
- **incomeAndExpenses** - Financial tracking
- **statementsHistoryAndManage** - Statement management
- **salesforceCodexDataTable** - Advanced table
- **dynamicRecordCreationRows** - Dynamic rows
- **testDisc** - DISC testing
- **testForChild** - Child testing

## Search This Documentation

### Common Tasks
- **Find properties:** [Property Search](01-property-search-management.md#advanced-filtering)
- **Log a call:** [Call Logging](03-communication-activity-tracking.md#call-outcome-workflow)
- **Schedule meeting:** [Meeting Management](07-pipeline-meeting-management.md#first-meeting-creation)
- **Create proposal:** [Proposal Management](08-proposal-management.md#proposal-creation)
- **Upload documents:** [File Management](09-due-diligence-file-management.md#file-upload-features)
- **Research owner:** [Research](11-research-data-management.md#research-process)

### Common Questions
- **How do I filter properties?** See [Search Filters](01-property-search-management.md#1-advanced-filtering)
- **How do I merge duplicates?** See [Merge Owners](02-owner-contact-management.md#3-mergeowners)
- **How do I validate phone numbers?** See [Phone Validation](05-phone-email-management.md#phone-validation)
- **How do I reschedule a meeting?** See [Reschedule Meeting](07-pipeline-meeting-management.md#reschedule-meeting)
- **What file types are supported?** See [Supported Types](09-due-diligence-file-management.md#supported-file-types)

