# Proposal Management

## Overview
Comprehensive system for creating, managing, and tracking property acquisition proposals through the entire proposal lifecycle.

## Components

### 1. proposalSideBar
**Location:** `force-app/main/default/lwc/proposalSideBar/`

**Purpose:** Display proposal information in sidebar

### 2. proposalSummaryCompo
**Location:** `force-app/main/default/lwc/proposalSummaryCompo/`

**Purpose:** Summary view of proposal details

### 3. proposalHistory
**Location:** `force-app/main/default/lwc/proposalHistory/`

**Purpose:** Track historical proposals and versions

### 4. proposalHostorySidebar
**Location:** `force-app/main/default/lwc/proposalHostorySidebar/`

**Purpose:** Historical proposal sidebar display

### 5. updateProposal
**Location:** `force-app/main/default/lwc/updateProposal/`

**Purpose:** Update proposal details and attachments

### 6. updateProposalSidebar
**Location:** `force-app/main/default/lwc/updateProposalSidebar/`

**Purpose:** Sidebar for proposal updates

### 7. rescheduleProposal
**Location:** `force-app/main/default/lwc/rescheduleProposal/`

**Purpose:** Reschedule proposal presentation meetings

### 8. manageProposalCoAgents
**Location:** `force-app/main/default/lwc/manageProposalCoAgents/`

**Purpose:** Manage co-agents on proposals

## Proposal Lifecycle

### 1. Market Analysis Stage
**Triggered when:** Opportunity moves to "Market Analysis" stage

**Activities:**
- Property analysis
- Market research
- Comparable sales analysis
- Financial modeling
- Proposal preparation

### 2. Proposal Creation
**Components:**
- Property details
- Purchase price
- Terms and conditions
- Financing structure
- Timeline
- Due diligence period
- Contingencies

### 3. Proposal Review
**Internal Review:**
- Director approval
- Legal review
- Financial review
- Risk assessment

### 4. Proposal Presentation
**Scheduling:**
- Schedule presentation meeting
- Director assignment
- Location selection
- Materials preparation

### 5. Proposal Negotiation
**Activities:**
- Counter-offers
- Term modifications
- Price adjustments
- Condition changes

### 6. Proposal Acceptance
**Final Steps:**
- Acceptance documentation
- Contract preparation
- Earnest money deposit
- Due diligence begins

## Proposal Components

### Proposal Summary
**Key Information:**
- Property name and address
- Purchase price
- Closing date
- Due diligence period
- Earnest money amount
- Contingencies
- Special terms

### Financial Details
**Included:**
- Purchase price breakdown
- Financing terms
- Closing costs estimate
- Proforma financial statements
- ROI projections
- Cash flow analysis

### Property Analysis
**Components:**
- Market analysis
- Comparable sales
- Property condition report
- Rent roll analysis
- Expense analysis
- Capital improvements needed

### Terms and Conditions
**Standard Terms:**
- Purchase price
- Earnest money deposit
- Due diligence period
- Closing date
- Title requirements
- Inspection rights
- Seller representations

**Special Conditions:**
- Seller financing
- Leaseback options
- Equipment inclusion/exclusion
- Tenant lease assignments
- Property improvements

## Update Proposal Features

### File Upload Types

#### 1. PDF File
**Purpose:** Main proposal document

**Contents:**
- Complete proposal
- All terms and conditions
- Signatures pages
- Exhibits and schedules

**Actions:**
- Upload new version
- View current version
- Download
- Share with owner
- Track views

#### 2. Rep Agreement File
**Purpose:** Representation agreement

**Contents:**
- Buyer representation agreement
- Commission structure
- Exclusive rights period
- Terms and conditions

**Actions:**
- Upload signed agreement
- Track execution status
- Store securely
- Link to proposal

#### 3. Due Diligence Files
**Purpose:** Supporting documentation

**Types:**
- Inspection reports
- Appraisals
- Environmental reports
- Survey documents
- Title reports
- Financial statements
- Tenant information

**Management:**
- Category-based organization
- Version control
- Access restrictions
- Download tracking

### File Management
- **Upload Progress:** Real-time upload status
- **File Validation:** Type and size checking
- **Version Control:** Track document versions
- **Access Control:** Restrict by role
- **Audit Trail:** Track all file actions

## Proposal History

### Version Tracking
**Tracked Information:**
- Version number
- Date created
- Created by
- Changes made
- Previous version link

### Change Log
**Recorded Changes:**
- Price changes
- Term modifications
- Condition additions/removals
- Date changes
- Special term updates

### Comparison View
- Side-by-side comparison
- Highlight changes
- Show differences
- Track negotiations

## Reschedule Proposal Presentation

### Features
- Select new date/time
- Update duration
- Notify all parties
- Update calendar
- Add reschedule reason
- Track reschedule count

### Reschedule Reasons
- Owner request
- Conflict arose
- Need more information
- Additional analysis required
- Director unavailable

### Communication
- Automatic email notifications
- Calendar updates
- Team notifications
- Owner confirmation

## Co-Agent Management

### Co-Agent Features
- **Add Co-Agents:**
  - Select from agent list
  - Define role
  - Set commission split
  - Assign responsibilities

- **Co-Agent Roles:**
  - Lead agent
  - Supporting agent
  - Specialist (financing, legal, etc.)
  - Transaction coordinator

- **Commission Management:**
  - Define split percentages
  - Calculate individual commissions
  - Track earned commissions
  - Payment processing

### Co-Agent Permissions
- View proposal
- Edit proposal (with approval)
- Communicate with owner
- Upload documents
- View financial details

### Co-Agent Communication
- Shared notes
- Task assignments
- Status updates
- Team messages
- Document sharing

## Proposal Status Tracking

### Status Types
- **Draft:** Proposal being prepared
- **Internal Review:** Under internal review
- **Ready:** Ready for presentation
- **Presented:** Presented to owner
- **Under Review:** Owner reviewing
- **Negotiating:** In negotiation
- **Accepted:** Owner accepted
- **Rejected:** Owner rejected
- **Withdrawn:** Proposal withdrawn
- **Expired:** Proposal expired

### Status Transitions
- Automatic status updates
- Manual status override
- Status change notifications
- Status history tracking

## Proposal Sidebar

### Displayed Information
- Proposal status
- Property details
- Purchase price
- Key dates
- Assigned director
- Co-agents
- Recent activities
- Action items

### Quick Actions
- Update status
- Upload document
- Schedule meeting
- Add note
- Share proposal
- Generate report

## Proposal Analytics

### Metrics Tracked
- Time to create proposal
- Time from presentation to decision
- Acceptance rate
- Average negotiation time
- Price adjustment frequency
- Common objections

### Reports Available
- Proposal pipeline
- Win/loss analysis
- Director performance
- Property type analysis
- Price point analysis
- Time-to-close metrics

## Integration Points

### Pipeline Integration
- Proposal stage in pipeline
- Automatic stage updates
- Pipeline value calculation
- Forecasting integration

### Document Generation
- Auto-generate proposal PDFs
- Merge property data
- Include financial analysis
- Append exhibits

### Email Integration
- Send proposal via email
- Track email opens
- Track link clicks
- Track document downloads

### Calendar Integration
- Schedule presentation
- Set reminder dates
- Track due dates
- Deadline notifications

## Best Practices

### Proposal Creation
1. **Complete Analysis:** Thorough market research
2. **Clear Terms:** Unambiguous language
3. **Competitive Price:** Market-appropriate offer
4. **Reasonable Contingencies:** Protect both parties
5. **Professional Presentation:** Well-formatted documents

### Proposal Presentation
1. **Prepare Thoroughly:** Know all details
2. **Anticipate Questions:** Be ready to answer
3. **Build Rapport:** Establish trust
4. **Listen Actively:** Understand concerns
5. **Follow Up Promptly:** Quick response to questions

### Negotiation Strategy
1. **Stay Flexible:** Willing to adjust terms
2. **Understand Motivations:** Know owner's goals
3. **Creative Solutions:** Think beyond price
4. **Document Everything:** Track all discussions
5. **Maintain Professionalism:** Even in disagreement

## Compliance & Legal

### Required Disclosures
- As-is condition
- Commission disclosure
- Agency relationships
- Material facts
- Property defects

### Documentation
- Signed acknowledgments
- Disclosure forms
- Representation agreements
- Authorization forms

### Review Process
- Legal review required
- Compliance check
- Risk assessment
- Approval workflow

## Security & Access

### Proposal Security
- Encrypted storage
- Secure transmission
- Access logging
- Download tracking

### Access Control
- Role-based access
- Owner access (limited)
- Internal team access
- External party access (controlled)

### Audit Trail
- All views logged
- All changes tracked
- Download history
- Share history

## Future Enhancements
- AI-powered proposal generation
- Predictive acceptance modeling
- Automated comparable analysis
- Digital signature integration
- Real-time collaboration
- Mobile proposal viewing
- Interactive proposal presentations
- Automated negotiation suggestions
- Market condition alerts
- Owner behavior analytics
