# Letter/Mail Campaign Management

## Overview
Comprehensive system for managing direct mail campaigns to property owners, including letter creation, tracking, and delivery monitoring.

## Components

### 1. getLetters
**Location:** `force-app/main/default/lwc/getLetters/`

**Purpose:** Display letter history for property-owner combinations

### 2. sendLetter
**Location:** `force-app/main/default/lwc/sendLetter/`

**Purpose:** Send letters to property owners

### 3. letterhead
**Location:** `force-app/main/default/lwc/letterhead/`

**Purpose:** Letter template header component

### 4. letterhtml
**Location:** `force-app/main/default/lwc/letterhtml/`

**Purpose:** HTML rendering for letter content

## Letter History Features

### Letter Data Table
**Columns Displayed:**
- Property Name
- Senior Director Name
- Send Date
- Status (Sent/Not Sent)

### Letter Tracking
- **Send Status:**
  - Sent: Letter has been mailed
  - Pending: Letter queued for sending
  - Draft: Letter created but not sent
  - Failed: Send attempt failed

- **Tracking Information:**
  - Date letter was created
  - Date letter was sent
  - Director assigned
  - Property association
  - Owner association

## Letter Templates

### Available Templates
1. **Introduction Letter:** Initial contact with owner
2. **Follow-up Letter:** After previous contact
3. **Market Update Letter:** Property market information
4. **Offer Letter:** Formal offer to purchase
5. **Thank You Letter:** After meeting or interaction
6. **Holiday Letter:** Seasonal greetings
7. **Anniversary Letter:** Property ownership milestones

### Template Components

#### Letterhead
**Elements:**
- Company logo
- Company name and branding
- Contact information
- Director signature block
- Professional design

**Customization:**
- Director-specific letterhead
- Property-specific addressing
- Variable field merging

#### Letter Body
**Elements:**
- Personalized greeting
- Body paragraphs
- Call to action
- Closing
- Signature

**Merge Fields:**
- {Owner_Name}
- {Property_Address}
- {Property_Units}
- {Property_Value}
- {Director_Name}
- {Director_Phone}
- {Director_Email}
- {Current_Date}

## Letter Creation Process

### 1. Select Template
- Browse available templates
- Preview template
- Choose appropriate template for situation

### 2. Customize Content
- Edit letter body
- Adjust tone and messaging
- Add personalized details
- Include specific property information

### 3. Select Recipients
- Choose property-owner combination
- Select from owner list
- Multiple owners option
- Bulk send capability

### 4. Assign Director
- Select senior director
- Director signature applied
- Director contact info included
- Director letterhead used

### 5. Review & Send
- Preview final letter
- Check merge fields
- Verify recipient address
- Schedule send date
- Submit for sending

## Letter HTML Rendering

### Features
- **Professional Formatting:**
  - Consistent fonts and sizing
  - Proper spacing and margins
  - Print-optimized layout
  - Mobile-responsive (for preview)

- **Rich Content:**
  - Formatted text
  - Images (company logo, director photo)
  - Tables (for financial information)
  - Bullet points and lists

- **Branding:**
  - Company colors
  - Logo placement
  - Consistent styling
  - Professional appearance

## Sending Methods

### Direct Mail Service Integration
- **Print and Mail Service:**
  - Automatic printing
  - Professional envelope
  - First-class postage
  - Delivery tracking

- **Batch Processing:**
  - Queue multiple letters
  - Scheduled send dates
  - Bulk discounts
  - Processing status tracking

### Manual Send Option
- Generate PDF
- Download for local printing
- Self-mail option
- Mark as sent manually

## Campaign Management

### Campaign Features
- **Create Campaigns:**
  - Name and description
  - Target audience
  - Letter template
  - Send schedule

- **Campaign Tracking:**
  - Total letters sent
  - Delivery status
  - Response rate
  - ROI tracking

- **Campaign Analytics:**
  - Open rate (with tracking)
  - Response rate
  - Meeting conversion
  - Deal conversion

## Letter Status Tracking

### Status Types
- **Draft:** Letter created, not sent
- **Queued:** Scheduled for sending
- **Processing:** Being prepared for mail
- **Sent:** Successfully mailed
- **Delivered:** Confirmed delivery
- **Returned:** Undeliverable
- **Failed:** Send error

### Status Updates
- Automatic status updates from mail service
- Manual status updates
- Delivery confirmation
- Return notifications

## Integration Points

### Property Records
- Letter history visible on property
- Send letter from property page
- Link letters to property timeline

### Owner Records
- Letter history visible on owner
- Send letter from owner page
- Track letters per owner

### Call Logging
- Log letter follow-up calls
- Link call to letter sent
- Track letter response

### Pipeline
- Letters trigger follow-up tasks
- Response moves stage
- Track letter effectiveness

## Recipient Management

### Address Validation
- Verify mailing address
- Format standardization
- USPS validation
- International address support

### Duplicate Prevention
- Check recent letters sent
- Prevent duplicate mailings
- Configurable time threshold
- Override option for important letters

## Response Tracking

### Response Methods
- **Call Response:**
  - Owner calls after receiving letter
  - Link call to letter
  - Track response rate

- **Email Response:**
  - Owner emails after letter
  - Link email to letter
  - Track response rate

- **Meeting Request:**
  - Owner requests meeting
  - Schedule meeting
  - Track conversion

### Response Rates
- Calculate response rate by template
- Track by director
- Track by property type
- Identify most effective templates

## Best Practices

### Letter Strategy
1. **Timing:** Send letters after initial call attempts
2. **Follow-up:** Call 7-10 days after send date
3. **Personalization:** Customize for owner situation
4. **Consistency:** Use consistent messaging
5. **Quality:** Professional appearance is critical

### Content Guidelines
1. **Clear Purpose:** State reason for contact
2. **Value Proposition:** Explain benefits
3. **Call to Action:** Tell owner what to do next
4. **Professional Tone:** Maintain professionalism
5. **Brevity:** Keep letters concise

### Campaign Management
1. **Test Templates:** A/B test letter variations
2. **Track Results:** Monitor all metrics
3. **Optimize:** Adjust based on results
4. **Segment:** Target specific owner groups
5. **Follow-up:** Always follow up on letters

## Reporting

### Letter Reports
- Letters sent by date range
- Letters by director
- Letters by property
- Letters by template
- Letter response rates

### Campaign Reports
- Campaign performance summary
- Template effectiveness
- Director performance
- ROI by campaign
- Response time analysis

## Compliance

### Legal Requirements
- **CAN-SPAM Compliance:**
  - Include physical address
  - Honor opt-out requests
  - Accurate sender information

- **Privacy:**
  - Secure handling of addresses
  - Data protection
  - Owner preferences

- **Disclosure:**
  - Required disclosures
  - State-specific requirements
  - Professional licensing

## Cost Management

### Cost Tracking
- **Per-Letter Costs:**
  - Printing cost
  - Postage
  - Envelope
  - Processing fee

- **Campaign Costs:**
  - Total campaign spend
  - Cost per response
  - Cost per meeting
  - Cost per deal

### Budget Management
- Set campaign budgets
- Track spend vs budget
- Cost alerts
- ROI calculations

## Future Enhancements
- AI-powered letter content suggestions
- Predictive send timing
- Automated follow-up scheduling
- QR code integration
- Handwritten letter option
- Video letter (URL to video)
- Personalized landing pages
- Advanced tracking (delivery photos)
- Integration with more mail services
- Multi-touch campaign automation
