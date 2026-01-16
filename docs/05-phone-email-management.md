# Phone & Email Management

## Overview
Comprehensive contact information management system for tracking and validating phone numbers and email addresses associated with property owners.

## Components

### 1. getOwnerPhones
**Location:** `force-app/main/default/lwc/getOwnerPhones/`

**Purpose:** Display and manage phone numbers for owners

### 2. getOwnerPhonesChild
**Location:** `force-app/main/default/lwc/getOwnerPhonesChild/`

**Purpose:** Child component for phone management

### 3. ownerPhoneList
**Location:** `force-app/main/default/lwc/ownerPhoneList/`

**Purpose:** List view of all owner phone numbers

### 4. getOwnweEmail
**Location:** `force-app/main/default/lwc/getOwnweEmail/`

**Purpose:** Display and manage email addresses for owners

## Phone Number Management

### Phone Number Fields
Each owner can have **up to 10 phone numbers**:
- Phone_1__c through Phone_10__c
- Phone_1_Status__c through Phone_10_Status__c
- Phone_1_Type__c through Phone_10_Type__c
- IsPrimary__c (Primary phone designation)

### Phone Status Options
- **Good:** Verified working number
- **Bad:** Disconnected, wrong number, or invalid
- **Unknown:** Not yet validated
- **New:** Newly researched number (for research module)

### Phone Type Options
- Mobile
- Home
- Work
- Fax
- Researched (from research activities)

### Data Table Columns
**Phone List Display:**
- Phone number (clickable to dial)
- Status (color-coded)
- Type (Mobile, Home, Work, etc.)

### Phone Actions
1. **Click to Call:** Phone numbers are clickable
2. **Update Status:** Change status after attempting call
3. **Set Primary:** Designate preferred contact number
4. **Add Note:** Add context about phone number
5. **Delete/Hide:** Remove invalid numbers

### Phone Status Indicators
- **Good (Green):** Ready to call
- **Bad (Red):** Do not use
- **Unknown (Gray):** Needs validation
- **New (Blue):** Recently added

### Primary Phone Management
- **Radio Button Selection:** Choose primary phone
- **Visual Indicator:** Highlighted primary number
- **Auto-Dial Integration:** Primary number used for quick dial
- **Show/Hide Options:** Display only good numbers option

## Email Management

### Email Fields
Each owner can have multiple email addresses:
- Email__c
- Email_Status__c
- Email_Type__c
- Notes__c (email-specific notes)

### Email Status Options
- **Verified:** Confirmed working email
- **Bounced:** Email bounced back
- **Invalid:** Incorrect format
- **Unknown:** Not yet validated

### Email Type Options
- **Personal:** Personal email address
- **Work:** Business email address
- **Other:** Alternative email

### Email Data Columns
- Email address
- Notes
- Type (Personal/Work/Other)
- Status

### Email Actions
1. **Click to Email:** Email addresses are clickable
2. **Verify Status:** Mark as verified after successful send
3. **Add Notes:** Context about email usage
4. **Mark as Preferred:** Set primary email

## Phone Research Integration

### Research Phone Numbers
**Purpose:** Find phone numbers for unreachable owners

**Process:**
1. Owner marked as "Unreachable"
2. Trigger research task
3. Research team finds new numbers
4. Numbers added with type "Researched"
5. Status set to "New"
6. Agent notified of new numbers

**Research Sources:**
- Skip tracing services
- Public records
- Property records
- Business databases
- Social media

### Research Tracking
- Origin field (where number was found)
- Research date
- Researcher name
- Confidence level
- Validation status

## Contact Validation

### Phone Validation
- **Format Checking:** US phone format (XXX) XXX-XXXX
- **Area Code Validation:** Valid area codes
- **Duplicate Detection:** Identify duplicate numbers
- **Type Detection:** Mobile vs landline

### Email Validation
- **Format Checking:** Valid email format
- **Domain Validation:** Valid domain
- **Duplicate Detection:** Identify duplicate emails
- **Deliverability Check:** MX record validation

## Contact Quality Scoring

### Phone Quality Score
Based on:
- Number of good phones
- Recent validation
- Call connection rate
- Primary phone set

**Score Levels:**
- **High (Green):** 3+ good numbers, recently validated
- **Medium (Yellow):** 1-2 good numbers
- **Low (Red):** No good numbers
- **Unknown (Gray):** Not yet validated

### Email Quality Score
Based on:
- Number of verified emails
- Recent validation
- Email open rate
- Bounce rate

## Integration Points

### Property Search
- Phone status affects search results
- Filter by phone availability
- "Phone Available" checkbox filter
- Display phone icon in results

### Owner Details
- Phone list in owner sidebar
- Quick dial from owner detail
- Update status during call
- Add new phone numbers

### Call Logging
- Auto-populate phone number used
- Update phone status after call
- Track which number was effective
- Mark bad numbers automatically

### Research Module
- Send to research queue
- Receive researched phones
- Validate new numbers
- Update statuses

## Phone Number Features

### Show Good Phones Only
**Purpose:** Display only validated working numbers

**Implementation:**
- Checkbox toggle
- Filters display to Good status only
- Reduces clutter
- Focuses on usable contacts

### Primary Phone Display
**Purpose:** Highlight the preferred contact number

**Features:**
- Visual emphasis (bold, color)
- Appears first in lists
- Used for auto-dial
- Shows in search results

## Best Practices

### Phone Number Management
1. **Validate Immediately:** Mark status after each call attempt
2. **Update Primary:** Set primary to best working number
3. **Remove Bad Numbers:** Clean up invalid numbers regularly
4. **Add Context:** Use notes for special instructions
5. **Research Proactively:** Request research when needed

### Email Management
1. **Verify Addresses:** Confirm email works after send
2. **Track Bounces:** Mark bounced emails immediately
3. **Update Records:** Keep email information current
4. **Use Notes:** Add context about email usage
5. **Respect Preferences:** Honor communication preferences

### Contact Quality
1. **Regular Audits:** Review contact quality monthly
2. **Clean Data:** Remove outdated information
3. **Validate New Info:** Test new numbers/emails
4. **Document Changes:** Note why status changed
5. **Team Communication:** Share findings with team

## Bulk Operations

### Bulk Phone Status Update
- Select multiple phone records
- Update status in batch
- Useful after calling campaigns
- Bulk research requests

### Bulk Email Validation
- Validate multiple emails
- Batch verification services
- Update statuses in bulk
- Generate validation reports

## Reporting

### Phone Metrics
- Total phone numbers
- Good vs bad ratio
- Validation rate
- Phone type distribution
- Primary phone designation rate

### Email Metrics
- Total email addresses
- Verification rate
- Bounce rate
- Email type distribution
- Open rates (if tracked)

### Contact Quality Reports
- Owners with no good phones
- Owners with no verified emails
- Owners needing research
- Most recent validations
- Validation trends

## Mobile Features

### Mobile Phone Management
- Tap to call
- Quick status update
- Voice notes for phone context
- Add phone on the go

### Mobile Email Management
- Tap to email
- Quick verification
- Email from mobile app
- Track mobile opens

## Technical Details

### Data Storage
- Up to 10 phones per owner
- Multiple emails per owner
- Status history tracking
- Validation timestamps

### Performance
- Lazy loading for large lists
- Efficient queries
- Cached validation results
- Optimized rendering

### Security
- Phone number encryption
- Email address protection
- Access controls
- Audit trail

## Future Enhancements
- AI-powered phone prediction
- Automatic number validation
- Real-time skip tracing integration
- SMS integration
- Call recording links
- Voicemail drop integration
- Email tracking (opens, clicks)
- Automatic bounce handling
- Phone number scoring algorithm
- Predictive best number to call
