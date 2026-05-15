/// Predefined reasons for account deletion.
enum DeletionReason {
  anotherAccount('I have another account'),
  noLongerInterested("I'm no longer interested in using the app"),
  doesNotMeetNeeds("The app doesn't meet my needs"),
  privacyConcerns('I have privacy concerns'),
  tooManyNotifications('I receive too many notifications'),
  difficultToUse('The app is difficult to use'),
  foundBetterAlternative('I found a better alternative'),
  temporaryAccount('This was a temporary account'),
  technicalIssues("I'm experiencing technical issues"),
  other('Other'),
  ;

  const DeletionReason(this.label);

  final String label;
}
