# Project Overview & Architecture

## Project Information

### Project Name
**Boogie Real Estate CRM**

### Purpose
Comprehensive Customer Relationship Management (CRM) system for real estate property acquisition, focusing on multi-family and commercial properties. The system streamlines the entire process from initial owner contact through property acquisition and closing.

### Target Users
- **Real Estate Agents:** Property sourcing and owner outreach
- **Senior Directors:** Deal oversight and meeting management
- **Research Team:** Owner contact information research
- **Transaction Coordinators:** Pipeline and documentation management
- **Management:** Analytics and performance monitoring

## Technology Stack

### Platform
**Salesforce Lightning Platform**
- Salesforce Lightning Experience
- Lightning Web Components (LWC)
- Apex Backend
- Visualforce Pages (for specific features)

### Frontend Technologies
- **LWC (Lightning Web Components)**
- **JavaScript ES6+**
- **HTML5**
- **CSS3/SLDS (Salesforce Lightning Design System)**

### External Libraries
- **Leaflet.js:** Interactive mapping
- **Moment.js:** Date manipulation
- **jQuery:** DOM manipulation (legacy components)
- **Calendly:** Meeting scheduling integration

### Backend Technologies
- **Apex:** Server-side logic
- **Apex Continuations:** Async callouts
- **SOQL:** Database queries
- **Database.com:** Data storage

## Architecture

### Component Architecture

#### Presentation Layer (LWC Components)
**Search & Filter:**
- searchPropertyFilter
- deletesearch
- leadSortRecord
- bucketbar

**Owner Management:**
- ownerDetails
- propertyOwnerManager
- mergeOwners
- ownerDetailsSubtab

**Communication:**
- logACall family of components
- getNotes
- getLetters
- sendLetter

**Pipeline:**
- pipelinePropertyComp
- firstMeetingDetail
- createPipeLineMeeting

**Proposal:**
- proposalSideBar
- updateProposal
- rescheduleProposal
- manageProposalCoAgents

**Files & Documents:**
- dueDiligence
- fileUpload
- propertyPhotoSideBar

**Mapping:**
- leafletMap
- leafletExample

**Research:**
- unreachableResearch
- getDeletedRecords

**UI Components:**
- datePicker
- spinner
- paginator
- Various utilities

#### Service Layer (Apex Controllers)
- MasterPropertySearchPageController
- PropertyOwnerController
- ProposalClass
- CancelMeeting
- ResearchPage
- MergeRecords
- pipelineProperty

#### Data Layer
**Custom Objects:**
- Property__c
- Note__c
- Log_A_Call__c
- Letter__c
- Research__c

**Standard Objects:**
- Account (Property Owners)
- Opportunity (Pipeline)
- Event (Meetings)
- Task (Follow-ups)
- ContentVersion (Files)

### Data Flow

#### Search Flow
1. User applies filters in searchPropertyFilter
2. Component calls getSearchProperties Apex method
3. Apex queries database with filters
4. Results returned to component
5. Component displays in data table
6. Map markers created for visual display

#### Owner Detail Flow
1. User clicks sidebar icon in search results
2. Event fired with property/owner IDs
3. ownerDetails component receives event
4. Component loads owner data via Apex
5. Display owner information, DISC profile, phones
6. User can navigate next/previous

#### Call Logging Flow
1. User selects call outcome
2. Form appears based on outcome
3. User fills required fields
4. Apex creates Log_A_Call__c record
5. Updates owner/property status
6. Creates follow-up task if needed
7. Refreshes search results

#### Pipeline Flow
1. Meaningful discussion logged
2. Opportunity created automatically
3. First meeting scheduled
4. Meeting confirmed
5. Proposal prepared
6. Proposal presented
7. Negotiation
8. Under contract
9. Closed

### Communication Patterns

#### Parent-Child Communication
- `@api` properties for data passing
- Custom events for child-to-parent
- Public methods for parent-to-child

#### Sibling Communication
- one_pubsub for pub-sub pattern
- Custom events bubbled to parent
- Shared data via parent component

#### Global Communication
- Lightning Message Service (LMS)
- Platform events
- Apex triggers

### State Management

#### Component State
- `@track` for reactive properties
- `@api` for public properties
- Private properties for internal state

#### Application State
- **localStorage:** Persistent user preferences
  - Map show/hide state
  - Detail panel state
  - Email panel state
  - Speed mode state

- **Session State:** Current user context
  - User profile
  - Community settings
  - Permissions

#### Data State
- Server-side: Salesforce database
- Client-side: Component variables
- Cached: Filter options, picklists

## Feature Modules

### Module 1: Property Search & Filtering
**Components:** searchPropertyFilter, bucketbar, deletesearch
**Purpose:** Find and filter properties based on multiple criteria

### Module 2: Owner Management
**Components:** ownerDetails, propertyOwnerManager, mergeOwners
**Purpose:** Manage property owner information and relationships

### Module 3: Communication Tracking
**Components:** logACall family, getNotes, getLetters
**Purpose:** Track all communication with owners

### Module 4: Pipeline Management
**Components:** pipelinePropertyComp, firstMeetingDetail, createPipeLineMeeting
**Purpose:** Manage sales pipeline from contact to close

### Module 5: Proposal Management
**Components:** proposalSideBar, updateProposal, rescheduleProposal
**Purpose:** Create and manage property acquisition proposals

### Module 6: Document Management
**Components:** dueDiligence, fileUpload
**Purpose:** Manage due diligence documents and files

### Module 7: Mapping & Visualization
**Components:** leafletMap
**Purpose:** Visual property location and geographic analysis

### Module 8: Research & Data Quality
**Components:** unreachableResearch, getDeletedRecords
**Purpose:** Research unreachable owners and maintain data quality

## Integration Points

### External Integrations
- **Calendly:** Meeting scheduling
- **Skip Trace Services:** Owner research
- **Email Service:** Email campaigns
- **Mail Service:** Direct mail campaigns
- **OpenStreetMap:** Mapping tiles

### Internal Integrations
- **Salesforce Reports:** Analytics
- **Salesforce Dashboards:** KPIs
- **Chatter:** Team collaboration
- **Salesforce Files:** Document storage
- **Salesforce Calendar:** Meeting sync

## Security Architecture

### User Profiles
- **System Administrator:** Full access
- **Agent Profile:** Standard agent access
- **Partner Community User:** Limited external access
- **Research Team:** Research-specific access

### Permission Sets
- Partner_Community_Permission_Set
- Community_User_Permission_Set

### Data Security
- Object-level security (OLS)
- Field-level security (FLS)
- Record-level security (sharing rules)
- Encryption for sensitive fields

### Access Control
- Profile-based access
- Permission set assignments
- Sharing rules
- Manual sharing

## Performance Considerations

### Client-Side Performance
- Lazy loading components
- Virtual scrolling for large lists
- Debouncing search inputs
- Caching filter options
- Minimizing re-renders

### Server-Side Performance
- Efficient SOQL queries
- Query optimization (indexes)
- Bulk operations
- Apex Continuations for async calls
- Governor limit management

### Network Performance
- Minimize API calls
- Batch operations
- Compression
- CDN for static resources

## Development Standards

### Naming Conventions
- **Components:** camelCase (ownerDetails)
- **Methods:** camelCase (handleClick)
- **Variables:** camelCase (propertyId)
- **Constants:** UPPER_SNAKE_CASE (MAX_RESULTS)
- **CSS Classes:** kebab-case (owner-detail)

### Code Organization
- One component per feature
- Shared utilities in util component
- Consistent file structure
- Clear separation of concerns

### Documentation
- Component-level documentation
- Method documentation
- Complex logic comments
- API documentation

### Testing
- Unit tests for components
- Integration tests
- Apex test classes (75%+ coverage)
- Manual testing procedures

## Deployment Architecture

### Environments
- **Development:** Individual sandboxes
- **Integration:** Shared sandbox
- **UAT:** User acceptance testing
- **Production:** Live environment

### Deployment Process
1. Development in sandbox
2. Unit testing
3. Code review
4. Deploy to integration
5. Integration testing
6. Deploy to UAT
7. User acceptance testing
8. Deploy to production
9. Production verification

### Version Control
- Git for source control
- Feature branches
- Pull requests for review
- Semantic versioning

## Monitoring & Analytics

### Application Monitoring
- Error logging
- Performance metrics
- User activity tracking
- Feature usage analytics

### Business Metrics
- Properties searched
- Owners contacted
- Calls logged
- Meetings scheduled
- Proposals created
- Deals closed

## Future Architecture Considerations

### Scalability
- Component optimization
- Database optimization
- Caching strategies
- Load balancing

### Extensibility
- Plugin architecture
- API exposure
- Webhook support
- Integration framework

### Modernization
- Progressive Web App (PWA)
- Mobile-first design
- Offline capabilities
- Real-time updates

## Documentation Resources

### Technical Documentation
- [Property Search & Management](01-property-search-management.md)
- [Owner/Contact Management](02-owner-contact-management.md)
- [Communication & Activity Tracking](03-communication-activity-tracking.md)
- [Notes Management](04-notes-management.md)
- [Phone & Email Management](05-phone-email-management.md)
- [Letter/Mail Campaign Management](06-letter-mail-campaign-management.md)
- [Pipeline & Meeting Management](07-pipeline-meeting-management.md)
- [Proposal Management](08-proposal-management.md)
- [Due Diligence & File Management](09-due-diligence-file-management.md)
- [Mapping & Visualization](10-mapping-visualization.md)
- [Research & Data Management](11-research-data-management.md)
- [UI Components & Utilities](12-ui-components-utilities.md)

### Getting Started
1. Review architecture overview
2. Understand data model
3. Review component documentation
4. Set up development environment
5. Run sample scenarios
6. Build and test features

## Support & Maintenance

### Support Channels
- Internal help desk
- Developer documentation
- User training materials
- Video tutorials

### Maintenance Schedule
- Weekly updates
- Monthly releases
- Quarterly major features
- Annual reviews

## Change Log

### Version 1.0 (Initial Release)
- Core search functionality
- Owner management
- Basic pipeline
- Call logging

### Future Versions
- Enhanced mapping
- AI-powered features
- Mobile app
- Advanced analytics
