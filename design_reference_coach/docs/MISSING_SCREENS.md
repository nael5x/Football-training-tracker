# Missing or Incomplete Coach Designs

The cleaned pack contains 26 approved English dark-mode master screens. The following items are not fully represented in the Stitch export and must not be invented silently during implementation:

1. `coach_create_program` contains only the exported **Step 1** visual. The approved product flow requires five steps:
   - Program information
   - Participant selection
   - Content selection
   - Scheduling
   - Review and publish
   Steps 2–5 need approved visual designs or must be implemented later using the same design system after explicit approval.
2. Arabic RTL validation screens are not included in this ZIP.
3. Turkish validation screens are not included in this ZIP.
4. A dedicated main `coach_profile` screen for the bottom-navigation Profile destination is not included. `coach_profile_setup` is onboarding, not the final profile screen.
5. Empty, offline, loading, and general error states are not exported as dedicated screens.
6. The design shows placeholders for temporary AI-review clips and voice notes only. No permanent video storage or real media functionality is approved here.
