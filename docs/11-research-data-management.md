# Research & Data Management

## Overview
System for researching unreachable property owners, managing data quality, and handling deleted records.

## Components

### 1. unreachableResearch
**Location:** `force-app/main/default/lwc/unreachableResearch/`

**Purpose:** Research and manage unreachable property owners

### 2. getDeletedRecords / getDeletedRecods
**Location:** `force-app/main/default/lwc/getDeletedRecords/` and `getDeletedRecods/`

**Purpose:** View and restore deleted records

## Unreachable Research Features

### Research Queue
**Purpose:** Identify owners needing contact information research

**Queue Management:**
- Owners marked as "Unreachable"
- Automatic queue addition
- Priority sorting
- Assignment to researchers

### Research Process

#### 1. Identify Unreachable Owners
**Triggers:**
- Multiple failed contact attempts
- All phone numbers marked "Bad"
- No valid email addresses
- Returned mail

**Auto-Queue Criteria:**
- Status: "Unreachable w/ Provided Info"
- No good phone numbers
- High-value property
- Active in pipeline

#### 2. Research Assignment
**Assignment Options:**
- Automatic assignment
- Manual assignment
- Round-robin distribution
- Workload balancing

**Research Team:**
- Dedicated researchers
- Agent self-research
- External skip trace service
- Vendor integration

#### 3. Data Collection
**Research Sources:**
- **Public Records:**
  - Property records
  - Voter registration
  - Business registrations
  - Court records

- **Commercial Databases:**
  - Skip trace services
  - Data aggregators
  - Credit headers
  - Utility records

- **Online Sources:**
  - Social media
  - LinkedIn
  - Company websites
  - Public profiles

- **Direct Inquiry:**
  - Neighbors
  - Property managers
  - Tenants
  - Business associates

#### 4. Data Entry
**New Contact Information:**
- Add phone numbers
- Add email addresses
- Add physical addresses
- Add notes

**Data Attributes:**
- **Origin:** Where information was found
- **Type:** Researched, Public Record, etc.
- **Status:** New (needs validation)
- **Confidence:** High, Medium, Low
- **Date Researched:** Timestamp
- **Researcher:** Who found it

### Research Data Table

#### Phone Table
**Columns:**
- Phone number
- Status (New, Good, Bad, Unknown)
- Type (Researched, Mobile, Home, Work)

**Actions:**
- Click to call
- Update status
- Add notes
- Delete

#### Email Table
**Columns:**
- Email address
- Notes
- Type (Individual, Work, Other)

**Actions:**
- Send test email
- Verify deliverability
- Add notes
- Delete

#### Notes Table
**Columns:**
- Note content
- Research source
- Date added

**Actions:**
- Edit note
- Delete note
- View full details

### Research Forms

#### Add Phone Number
**Form Fields:**
- Phone number (required)
- Phone status (default: New)
- Phone type (default: Researched)
- Origin (where found)
- Notes
- Confidence level

**Validation:**
- Format checking
- Duplicate detection
- Area code validation
- Number type detection

#### Add Email Address
**Form Fields:**
- Email address (required)
- Email type (Individual, Work, Other)
- Origin (default: Individual)
- Notes
- Confidence level

**Validation:**
- Format checking
- Duplicate detection
- Domain validation
- Deliverability check

#### Add Note
**Form Fields:**
- Note content (required)
- Public/Private flag
- Category
- Source

### Filtering & Sorting

#### Filter Options
- **By Status:**
  - Sent to research
  - Research in progress
  - Research complete
  - Needs validation

- **By Page:**
  - Pagination controls
  - Page size options
  - Page number display

#### Sort Options
- By date added
- By researcher
- By priority
- By property value

### Research Actions

#### Mark as Sent
**Purpose:** Indicate research has been sent to external service

**Process:**
1. Select owner records
2. Click "Mark as Sent"
3. Confirm action
4. Status updated
5. Research service notified

#### Change Owner Status
**Purpose:** Update owner status based on research results

**Status Options:**
- Research Complete
- Back to Queue
- Unable to Locate
- No Further Research

#### Batch Operations
- Research multiple owners
- Update multiple records
- Bulk status changes
- Batch assignments

## Data Quality Management

### Phone Number Validation
**Validation Process:**
1. Format checking
2. Number type detection
3. Carrier lookup
4. Line type identification
5. Do Not Call check

**Validation Results:**
- Valid and active
- Invalid format
- Disconnected
- Wrong number
- Do Not Call list

### Email Validation
**Validation Process:**
1. Format checking
2. Domain validation
3. MX record check
4. SMTP verification
5. Deliverability test

**Validation Results:**
- Valid and deliverable
- Invalid format
- Domain not found
- Mailbox full
- Server rejection

### Address Validation
**Validation Process:**
1. Format standardization
2. USPS validation
3. Geocoding
4. Deliverability check

**Validation Results:**
- Valid deliverable address
- Invalid address
- Insufficient address
- PO Box
- Vacant property

## Deleted Records Management

### Deleted Records View
**Purpose:** View and restore accidentally deleted records

**Features:**
- List all deleted records
- Filter by object type
- Filter by deletion date
- Filter by user who deleted
- Search functionality

### Record Types
- Deleted Owners (Accounts)
- Deleted Properties
- Deleted Calls/Activities
- Deleted Notes
- Deleted Opportunities

### Restore Functionality
**Restore Process:**
1. View deleted records
2. Select record(s) to restore
3. Confirm restoration
4. Record(s) restored
5. Relationships restored
6. Success notification

**Restore Options:**
- Single record restore
- Bulk restore
- Selective field restore
- Related records option

### Deletion Audit
**Tracked Information:**
- Record deleted
- Deletion date/time
- User who deleted
- Deletion reason
- Related records affected

## Research Metrics

### Performance Metrics
- **Research Efficiency:**
  - Time to research
  - Research success rate
  - Information quality
  - Cost per research

- **Contact Success:**
  - New numbers found
  - Good number rate
  - Email success rate
  - Overall contact rate

- **Researcher Performance:**
  - Research completed
  - Success rate
  - Quality score
  - Average time

### Quality Metrics
- **Data Quality:**
  - Good phone ratio
  - Valid email ratio
  - Verified information
  - Confidence levels

- **Research ROI:**
  - Cost per owner
  - Contact rate improvement
  - Meaningful discussions
  - Deals closed

## Integration Points

### Search Integration
- Mark unreachable from search
- Auto-add to research queue
- Display research status
- Show new information

### Call Logging
- Update phone status
- Trigger research
- Track call attempts
- Validate information

### Owner Management
- Update owner records
- Add contact information
- Merge duplicate findings
- Sync with owner detail

## Research Workflow

### Standard Workflow
1. **Identification:**
   - Owner marked unreachable
   - Added to research queue
   - Priority assigned

2. **Assignment:**
   - Assigned to researcher
   - Deadline set
   - Instructions provided

3. **Research:**
   - Search public records
   - Check commercial databases
   - Online research
   - Direct inquiry

4. **Data Entry:**
   - Add phone numbers
   - Add email addresses
   - Add notes
   - Set confidence levels

5. **Validation:**
   - Test phone numbers
   - Verify emails
   - Validate addresses
   - Update statuses

6. **Completion:**
   - Mark research complete
   - Notify requesting agent
   - Update owner record
   - Remove from queue

### Escalation Workflow
**If research unsuccessful:**
1. Extended research
2. Third-party service
3. Field research
4. Skip tracing service
5. Mark as unable to locate

## Best Practices

### Research Guidelines
1. **Thorough Research:** Check all available sources
2. **Verify Information:** Validate before adding
3. **Document Sources:** Note where information found
4. **Confidence Levels:** Indicate reliability
5. **Privacy Compliance:** Follow all regulations

### Data Entry
1. **Accurate Information:** Double-check all data
2. **Complete Details:** Include all context
3. **Proper Attribution:** Note information source
4. **Timely Entry:** Enter immediately after finding
5. **Clear Notes:** Provide helpful context

### Validation
1. **Test Numbers:** Call to verify
2. **Verify Emails:** Send test emails
3. **Validate Addresses:** Check deliverability
4. **Update Status:** Mark as validated
5. **Document Results:** Note validation outcome

## Compliance & Privacy

### Legal Compliance
- FCRA (Fair Credit Reporting Act)
- TCPA (Telephone Consumer Protection Act)
- CAN-SPAM Act
- State privacy laws
- Professional standards

### Data Protection
- Secure storage
- Access controls
- Audit trails
- Data retention policies
- Disposal procedures

## Future Enhancements
- AI-powered skip tracing
- Automated validation services
- Real-time data enrichment
- Predictive research success
- Integrated skip trace vendors
- Automatic record matching
- Smart duplicate detection
- Continuous data monitoring
- Proactive information updates
- Machine learning for research optimization
