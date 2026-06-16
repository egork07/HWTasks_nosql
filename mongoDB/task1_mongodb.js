use("hotel_booking_db");

db.hotels.drop();
db.bookings.drop();

// Hotels
db.hotels.insertMany([
  {
    hotel_id: 1,
    hotel_name: "Redisson",
    rooms: [
      {
        room_id: 1,
        room_size: 30,
        room_capacity: 1,
        facilities: ["WiFi", "TV"]
      },
      {
        room_id: 2,
        room_size: 50,
        room_capacity: 3,
        facilities: ["TV"]
      },
      {
        room_id: 3,
        room_size: 45,
        room_capacity: 2,
        facilities: ["Minibar", "WiFi"]
      }
    ]
  },
  {
    hotel_id: 2,
    hotel_name: "Park Inn",
    rooms: [
      {
        room_id: 4,
        room_size: 70,
        room_capacity: 4,
        facilities: ["TV", "WiFi", "Minibar"]
      },
      {
        room_id: 5,
        room_size: 40,
        room_capacity: 1,
        facilities: ["TV"]
      }
    ]
  }
]);

// Bookings
db.bookings.insertMany([
  {
    booking_id: 1,
    hotel_name: "Redisson",
    room: {
      room_id: 1,
      room_size: 30,
      room_capacity: 1,
      facilities: ["WiFi", "TV"]
    },
    primary_guest: {
      guest_id: 5,
      guest_name: "Lucas",
      birthday: new Date("2000-06-01")
    },
    additional_guests: [],
    start_date: new Date("2024-01-01"),
    end_date: new Date("2024-01-07"),
    notes: null
  },
  {
    booking_id: 2,
    hotel_name: "Park Inn",
    room: {
      room_id: 4,
      room_size: 70,
      room_capacity: 4,
      facilities: ["TV", "WiFi", "Minibar"]
    },
    primary_guest: {
      guest_id: 1,
      guest_name: "Hamilton",
      birthday: new Date("1980-01-01")
    },
    additional_guests: [
      { guest_id: 2, guest_name: "Gery", birthday: new Date("2005-03-02") },
      { guest_id: 4, guest_name: "Alisa", birthday: new Date("2010-03-08") },
      { guest_id: 3, guest_name: "Enrika", birthday: new Date("1985-10-10") }
    ],
    start_date: new Date("2024-02-20"),
    end_date: new Date("2024-02-29"),
    notes: "with a cat"
  },
  {
    booking_id: 3,
    hotel_name: "Redisson",
    room: {
      room_id: 3,
      room_size: 45,
      room_capacity: 2,
      facilities: ["Minibar", "WiFi"]
    },
    primary_guest: {
      guest_id: 3,
      guest_name: "Enrika",
      birthday: new Date("1985-10-10")
    },
    additional_guests: [
      { guest_id: 5, guest_name: "Lucas", birthday: new Date("2000-06-01") }
    ],
    start_date: new Date("2024-05-01"),
    end_date: new Date("2024-05-05"),
    notes: "additional pillow"
  }
]);

print("Data inserted");

// 1. Find all Lucas bookings
print("\nLucas bookings:");

const lucas = db.bookings.find({
  $or: [
    { "primary_guest.guest_name": "Lucas" },
    { "additional_guests.guest_name": "Lucas" }
  ]
}).toArray();

printjson(lucas);

// 2. Delete Enrika reservation

const deleted = db.bookings.deleteOne({
  "primary_guest.guest_name": "Enrika"
});

db.bookings.updateMany(
  { "additional_guests.guest_name": "Enrika" },
  {
    $pull: {
      additional_guests: {
        guest_name: "Enrika"
      }
    }
  }
);

print(`Deleted bookings: ${deleted.deletedCount}`);

// 3. Add note for Lucas

db.bookings.updateOne(
  { "primary_guest.guest_name": "Lucas" },
  {
    $set: {
      notes: "will arrive at the hotel after 10 pm"
    }
  }
);

printjson(
  db.bookings.findOne(
    { "primary_guest.guest_name": "Lucas" },
    { notes: 1, _id: 0 }
  )
);

// 4. Replace TV with Flat-screen TV

db.hotels.updateOne(
  { hotel_name: "Redisson" },
  {
    $set: {
      "rooms.$[room].facilities.$[facility]": "Flat-screen TV"
    }
  },
  {
    arrayFilters: [
      { "room.facilities": "TV" },
      { facility: "TV" }
    ]
  }
);

db.bookings.updateMany(
  {
    hotel_name: "Redisson",
    "room.facilities": "TV"
  },
  {
    $set: {
      "room.facilities.$": "Flat-screen TV"
    }
  }
);

// 5. Count bookings per hotel
const stats = db.bookings.aggregate([
  {
    $group: {
      _id: "$hotel_name",
      total_bookings: { $sum: 1 }
    }
  },
  {
    $sort: {
      total_bookings: -1
    }
  }
]).toArray();

printjson(stats);