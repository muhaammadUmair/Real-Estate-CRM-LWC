# Due Diligence & File Management

## Overview
Comprehensive system for managing due diligence documents and files throughout the property acquisition process.

## Components

### 1. dueDiligence
**Location:** `force-app/main/default/lwc/dueDiligence/`

**Purpose:** Central hub for due diligence document management

### 2. fileUpload
**Location:** `force-app/main/default/lwc/fileUpload/`

**Purpose:** Generic file upload component with categorization

### 3. propertyPhotoSideBar
**Location:** `force-app/main/default/lwc/propertyPhotoSideBar/`

**Purpose:** Manage and display property photos

## Due Diligence Categories

### Financial Documents
- **Rent Roll:**
  - Current tenant list
  - Lease terms
  - Rental rates
  - Occupancy status

- **Operating Statements:**
  - Income statements
  - Profit & Loss (P&L)
  - Cash flow statements
  - Monthly/Annual statements

- **Tax Returns:**
  - Property tax returns
  - Entity tax returns
  - Schedule E
  - Supporting schedules

- **Bank Statements:**
  - Property account statements
  - Security deposit accounts
  - Operating accounts

### Legal Documents
- **Leases:**
  - Current tenant leases
  - Master leases
  - Commercial leases
  - Lease amendments

- **Contracts:**
  - Service contracts
  - Management agreements
  - Vendor contracts
  - Purchase agreement

- **Title Documents:**
  - Title report
  - Deed
  - Easements
  - Encumbrances

- **Entity Documents:**
  - Operating agreement
  - Partnership agreements
  - Corporate documents
  - Trust documents

### Property Documents
- **Inspection Reports:**
  - General inspection
  - Roof inspection
  - HVAC inspection
  - Electrical inspection
  - Plumbing inspection

- **Environmental Reports:**
  - Phase I Environmental
  - Phase II Environmental
  - Hazardous materials
  - Soil reports

- **Survey Documents:**
  - Property survey
  - Boundary survey
  - Topographic survey
  - ALTA survey

- **Permits & Certificates:**
  - Building permits
  - Certificate of Occupancy
  - Business licenses
  - Compliance certificates

### Property Condition
- **Photos:**
  - Exterior photos
  - Interior photos
  - Unit photos
  - Common area photos

- **Videos:**
  - Property walkthrough
  - Virtual tour
  - Drone footage

- **Appraisals:**
  - Current appraisal
  - Historical appraisals
  - Broker price opinions

- **Capital Improvements:**
  - Improvement history
  - Planned improvements
  - Cost estimates
  - Contractor bids

## File Upload Features

### Supported File Types
- **Documents:**
  - .pdf
  - .doc, .docx
  - .xls, .xlsx

- **Images:**
  - .jpg, .jpeg
  - .png

- **Other:**
  - .csv
  - Text files

### Upload Process
1. Click "Upload" button
2. Select file category
3. Browse for file(s)
4. Multiple file selection supported
5. Upload progress shown
6. Success notification
7. File appears in table

### File Categorization
**Category Selection:**
- Dropdown menu
- Required field
- Predefined categories
- Custom categories (admin)

**Default Categories:**
- Leases
- Financial Statements
- Inspection Reports
- Environmental Reports
- Legal Documents
- Photos
- Title Documents
- Permits
- Miscellaneous

### Upload Modal
**Features:**
- Clean, simple interface
- Category selection
- File browser
- Drag and drop support
- Progress indicator
- Error handling
- Cancel option

## Due Diligence Data Table

### Table Columns

#### Title Column
- File name displayed
- Icon based on file type
- Sortable
- Clickable to view/download

#### Category Column
- File category
- Color-coded
- Filterable
- Sortable

#### Uploaded By Column
- User who uploaded
- User profile link
- Avatar/photo

#### Last Modified Column
- Date and time
- Formatted display
- Sortable
- Time ago display

#### Size Column
- File size in KB/MB
- Human-readable format
- Sortable

#### Actions Column
- Row action menu
- Multiple actions available

### File Actions

#### Download
- Download file to local device
- Original file name
- Full quality/resolution
- Access logging

#### Share
- Share file with others
- Email link
- Set expiration
- Track access

#### Public Link
- Generate public URL
- Set expiration date
- Password protection option
- Access tracking

#### View File Details
- File metadata
- Upload history
- Version history
- Access log
- File properties

#### Upload New Version
- Replace existing file
- Maintains file history
- Version numbering
- Change notes

#### Edit File Details
- Update file name
- Change category
- Update description
- Modify metadata

#### Delete
- Remove file
- Confirmation required
- Soft delete option
- Restore capability

## Property Photo Sidebar

### Photo Management
- **Upload Photos:**
  - Bulk upload
  - Drag and drop
  - Category assignment
  - Auto-thumbnail generation

- **Photo Organization:**
  - By room/area
  - By date
  - By photographer
  - Custom albums

- **Photo Display:**
  - Gallery view
  - Thumbnail grid
  - Slideshow mode
  - Full-screen view

### Photo Categories
- Exterior views
- Building exterior
- Landscaping
- Parking areas
- Common areas
- Interior units
- Kitchen
- Bathrooms
- Bedrooms
- Living areas
- Amenities
- Before/After

### Photo Actions
- View full size
- Download original
- Share photo
- Add caption
- Mark as featured
- Delete photo
- Edit photo details

## File Version Control

### Version Features
- Automatic version numbering
- Version history maintained
- Compare versions
- Restore previous version
- Download any version

### Version Information
- Version number
- Upload date/time
- Uploaded by
- Changes made
- File size
- Comments/notes

## File Security

### Access Control
- Role-based permissions
- File-level restrictions
- Category-level restrictions
- User-level permissions

### Security Features
- Encrypted storage
- Secure transmission
- Access logging
- Download tracking
- Share tracking
- Expiration dates

### Audit Trail
- All file actions logged
- User actions tracked
- Access history
- Modification history
- Deletion tracking

## Due Diligence Checklist

### Required Documents
**Pre-closing checklist:**
- [ ] Current rent roll
- [ ] Last 3 years operating statements
- [ ] Last 2 years tax returns
- [ ] All current leases
- [ ] Title report
- [ ] Property survey
- [ ] General inspection report
- [ ] Environmental Phase I
- [ ] Certificate of Occupancy
- [ ] Building permits
- [ ] Service contracts
- [ ] Management agreement

### Document Status Tracking
- **Not Requested:** Item not yet requested
- **Requested:** Request sent to owner
- **Pending:** Waiting for document
- **Received:** Document uploaded
- **Reviewed:** Document reviewed
- **Approved:** Document acceptable
- **Issue:** Problem identified
- **Waived:** Requirement waived

## Integration Points

### Proposal Integration
- Link files to proposal
- Include in proposal package
- Reference in proposal document
- Share with owner

### Pipeline Integration
- Due diligence stage tracking
- Document completion progress
- Stage advancement based on docs
- Deadline tracking

### Task Management
- Document request tasks
- Review tasks
- Follow-up tasks
- Deadline reminders

### Email Integration
- Email document requests
- Send files via email
- Notification on upload
- Share links via email

## Reporting

### Due Diligence Reports
- **Document Completeness:**
  - Missing documents
  - Document status
  - Completion percentage
  - Deadline status

- **Review Status:**
  - Documents pending review
  - Issues identified
  - Approval status
  - Action items

- **Timeline Reports:**
  - Upload timeline
  - Review timeline
  - Approval timeline
  - Time to close

## Best Practices

### Document Organization
1. **Consistent Naming:** Use standard file names
2. **Proper Categories:** Categorize accurately
3. **Complete Information:** Fill all metadata
4. **Timely Upload:** Upload promptly
5. **Regular Review:** Review document list regularly

### Document Requests
1. **Clear Requests:** Specific document requests
2. **Reasonable Deadlines:** Allow adequate time
3. **Follow Up:** Regular status checks
4. **Track Progress:** Monitor completion
5. **Communicate:** Keep owner informed

### Document Review
1. **Systematic Review:** Review all documents
2. **Document Issues:** Note all concerns
3. **Seek Clarification:** Ask questions
4. **Expert Review:** Use specialists
5. **Complete Checklist:** Ensure all items covered

## Mobile Features

### Mobile Upload
- Camera integration
- Photo upload from gallery
- Document scanning
- On-site uploads

### Mobile Access
- View documents on mobile
- Download for offline viewing
- Share from mobile
- Annotate documents

## Future Enhancements
- AI-powered document classification
- Automatic data extraction
- OCR for scanned documents
- Smart document checklist
- Automated document requests
- Document comparison tools
- Collaborative document review
- Digital signature integration
- Automated compliance checking
- Document expiration tracking
- Smart search across documents
- Document summarization
