final Map<String, dynamic> activeLeavesData = {
  "mappings": [
    {
      "id": 59710,
      "name": "Muralikrishna Bhadrakali",
      "location": "Chhatrapati Shivaji Maharaj Vastu Sangrahalaya, Mumbai, Maharashtra",
      "startDate": "2025-04-20",
      "endDate": "2025-04-25",
      "atmsMapped": 45,
      "temporaryExecutives": 4,
      "mapData": mappedAtmsData,
      "city": "Mumbai",
      "area": "Andheri",
    },
    {
      "id": 59722,
      "name": "Ramesh Yadav",
      "location": "Chhatrapati Shivaji Maharaj Vastu Sangrahalaya, Mumbai, Maharashtra",
      "startDate": "2025-04-20",
      "endDate": "2025-04-25",
      "atmsMapped": 100,
      "temporaryExecutives": 4,
      "mapData": mappedAtmsData,
      "city": "Mumbai",
      "area": "Andheri",
    }
  ]
};
final Map<String, dynamic> filterValuesData = {
  "leaveDateRangeFilters": [
    {"id": 1, "name": "All", "count": 50},
    {"id": 2, "name": "Today", "count": 50},
    {"id": 3, "name": "This Week", "count": 50},
  ],
  "cityFilters": [
    {"id": 4, "name": "All Cities", "count": 120},
    {"id": 56, "name": "Mumbai", "count": 20},
    {"id": 6, "name": "Thane", "count": 10}
  ],
  "areaFilters": [
    {"id": 4, "name": "All Areas", "count": 120},
    {"id": 56, "name": "Andheri", "count": 20},
    {"id": 6, "name": "Vashi", "count": 10}
  ]
};

final Map<String, dynamic> mappedAtmsData = {
  "managerName": "Muralikrishna Bhadrakali",
  "location": "Chhatrapati Shivaji Maharaj Vastu Sangrahalaya, Mumbai, Maharashtra",
  "dateRange": {"startDate": "2025-04-20", "endDate": "2025-04-25"},
  "totalAtmsAssigned": 45,
  "totalAtms": 100,
  "temporaryExecutives": [
    {
      "name": "Rahul Verma",
      "mappedCount": 15,
      "ceCodes": [
        "A1A0C0014",
        "A1A0C0015",
        "A1A0C0016",
        "A1A0C0018",
        "A1A0C0019",
        "A1A0C0020",
        "A1A0C0021",
        "A1A0C0022",
        "A1A0C0023",
        "A1A0C0024",
        "A1A0C0025",
        "A1A0C0026",
        "A1A0C0027",
        "A1A0C0028",
        "A1A0C0029"
      ]
    },
    {
      "name": "Ankur Mehta",
      "mappedCount": 10,
      "ceCodes": ["A1A0C0001", "A1A0C0002", "A1A0C0003", "A1A0C0004", "A1A0C0005", "A1A0C0006", "A1A0C0007", "A1A0C0008", "A1A0C0009", "A1A0C0010"]
    },
    {
      "name": "Suresh Kumar",
      "mappedCount": 10,
      "ceCodes": ["A1A0C0011", "A1A0C0012", "A1A0C0013", "A1A0C0030", "A1A0C0031", "A1A0C0032", "A1A0C0033", "A1A0C0034", "A1A0C0035", "A1A0C0036"]
    },
    {
      "name": "Nikhil Joshi",
      "mappedCount": 10,
      "ceCodes": ["A1A0C0037", "A1A0C0038", "A1A0C0039", "A1A0C0040", "A1A0C0041", "A1A0C0042", "A1A0C0043", "A1A0C0044", "A1A0C0045", "A1A0C0024"]
    }
  ]
};
final Map<String, dynamic> upcommingLeavesData = {
  "mappings": [
    {
      "employeeId": "597710",
      "name": "Rahul Gaikwad",
      "location": "Chhatrapati Shivaji Maharaj Vastu Sangrahalaya, Mumbai, Maharashtra",
      "leavePeriod": {"from": "2025-04-26", "to": "2025-04-30", "days": 5},
      "atmMapping": {"mapped": 0, "total": 100, "percentage": 0},
      "action": "Initiate Mapping",
      "executives": 5,
      "city": "Thane",
      "area": "Vashi",
      "mapData": {
        "managerName": "Muralikrishna Bhadrakali",
        "location": "Chhatrapati Shivaji Maharaj Vastu Sangrahalaya, Mumbai, Maharashtra",
        "dateRange": {"startDate": "2025-04-20", "endDate": "2025-04-25"},
        "totalAtmsAssigned": 0,
        "totalAtms": 100,
        "temporaryExecutives": []
      }
    },
    {
      "employeeId": "597710",
      "name": "Ravi Patel",
      "location": "Chhatrapati Shivaji Maharaj Vastu Sangrahalaya, Mumbai, Maharashtra",
      "leavePeriod": {"from": "2025-04-26", "to": "2025-04-30", "days": 5},
      "atmMapping": {"mapped": 40, "total": 100, "percentage": 40},
      "action": "Continue Mapping",
      "executives": 5,
      "city": "Mumbai",
      "area": "Andheri",
      "mapData": {
        "managerName": "Muralikrishna Bhadrakali",
        "location": "Chhatrapati Shivaji Maharaj Vastu Sangrahalaya, Mumbai, Maharashtra",
        "dateRange": {"startDate": "2025-04-20", "endDate": "2025-04-25"},
        "totalAtmsAssigned": 45,
        "totalAtms": 100,
        "temporaryExecutives": [
          {
            "name": "Rahul Verma",
            "mappedCount": 15,
            "ceCodes": [
              "A1A0C0014",
              "A1A0C0015",
              "A1A0C0016",
              "A1A0C0018",
              "A1A0C0019",
              "A1A0C0020",
              "A1A0C0021",
              "A1A0C0022",
              "A1A0C0023",
              "A1A0C0024",
              "A1A0C0025",
              "A1A0C0026",
              "A1A0C0027",
              "A1A0C0028",
              "A1A0C0029"
            ]
          },
          {
            "name": "Ankur Mehta",
            "mappedCount": 10,
            "ceCodes": [
              "A1A0C0001",
              "A1A0C0002",
              "A1A0C0003",
              "A1A0C0004",
              "A1A0C0005",
              "A1A0C0006",
              "A1A0C0007",
              "A1A0C0008",
              "A1A0C0009",
              "A1A0C0010"
            ]
          },
          {
            "name": "Suresh Kumar",
            "mappedCount": 10,
            "ceCodes": [
              "A1A0C0011",
              "A1A0C0012",
              "A1A0C0013",
              "A1A0C0030",
              "A1A0C0031",
              "A1A0C0032",
              "A1A0C0033",
              "A1A0C0034",
              "A1A0C0035",
              "A1A0C0036"
            ]
          },
          {
            "name": "Nikhil Joshi",
            "mappedCount": 10,
            "ceCodes": [
              "A1A0C0037",
              "A1A0C0038",
              "A1A0C0039",
              "A1A0C0040",
              "A1A0C0041",
              "A1A0C0042",
              "A1A0C0043",
              "A1A0C0044",
              "A1A0C0045",
              "A1A0C0024"
            ]
          }
        ]
      },
    },
    {
      "employeeId": "597710",
      "name": "Sachin Desai",
      "location": "Chhatrapati Shivaji Maharaj Vastu Sangrahalaya, Mumbai, Maharashtra",
      "leavePeriod": {"from": "2025-04-25", "to": "2025-04-30", "days": 6},
      "atmMapping": {"mapped": 100, "total": 100, "percentage": 100},
      "status": "Active in <48hrs",
      "action": "Modify",
      "executives": 5,
      "city": "Thane",
      "area": "Vashi",
      "mapData": {
        "managerName": "Muralikrishna Bhadrakali",
        "location": "Chhatrapati Shivaji Maharaj Vastu Sangrahalaya, Mumbai, Maharashtra",
        "dateRange": {"startDate": "2025-04-20", "endDate": "2025-04-25"},
        "totalAtmsAssigned": 14,
        "totalAtms": 30,
        "temporaryExecutives": [
          {
            "name": "Rahul Verma",
            "mappedCount": 2,
            "ceCodes": [
              "A1A0C0014",
              "A1A0C0015",
            ]
          },
          {
            "name": "Ankur Mehta",
            "mappedCount": 3,
            "ceCodes": ["A1A0C0001", "A1A0C0002", "A1A0C0003"]
          },
          {
            "name": "Suresh Kumar",
            "mappedCount": 6,
            "ceCodes": [
              "A1A0C0011",
              "A1A0C0012",
              "A1A0C0013",
              "A1A0C0030",
              "A1A0C0031",
              "A1A0C0032",
            ]
          },
          {
            "name": "Nikhil Joshi",
            "mappedCount": 3,
            "ceCodes": [
              "A1A0C0037",
              "A1A0C0038",
              "A1A0C0039",
            ]
          }
        ]
      }
    }
  ]
};
