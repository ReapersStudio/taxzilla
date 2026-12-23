enum EnquirySortByTypes {
  enquiryId(name: 'Enquiry Id', id: 'enquiryId'),
  enquiredOn(name: 'Enquired On', id: 'enquiredOn'),
  account(name: 'Account', id: 'account.name'),
  service(name: 'Service', id: 'service.name'),
  vertical(name: 'Vertical', id: 'service.vertical.name'),
  followup(name: 'Follow Up Date', id: 'followup'),
  createdAt(name: 'Recently Created', id: 'createdAt'),
  updatedAt(name: 'Recently Updated', id: 'updatedAt');

  const EnquirySortByTypes({
    required this.name,
    required this.id,
  });

  final String name;
  final String id;
}
