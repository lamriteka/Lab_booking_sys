require_relative 'user'
require_relative 'resource'
require_relative 'booking'
require_relative 'booking_manager'
require_relative 'errors'
require_relative 'constants'

puts "=" * 60
puts "LAB BOOKING SYSTEM DEMONSTRATION"
puts "=" * 60

# 1. create at least two users
puts "\n1. CREATING USERS"
user1 = User.new(id: 1, name: "Alice", role: "student")
user2 = User.new(id: 2, name: "Bob", role: "assistant")
puts "   Created: #{user1.name} (#{user1.role})"
puts "   Created: #{user2.name} (#{user2.role})"

# 2. create at least two resources
puts "\n2. CREATING RESOURCES"
resource1 = Resource.new(id: 1, name: "Projector", category: "AV")
resource2 = Resource.new(id: 2, name: "Microscope", category: "Lab")
puts "   Created: #{resource1.name} (#{resource1.category})"
puts "   Created: #{resource2.name} (#{resource2.category})"

# 3. create one valid booking
puts "\n3. CREATING FIRST BOOKING"
manager = BookingManager.new
begin
  booking1 = manager.create_booking(user: user1, resource: resource1)
  puts "   ✓ SUCCESS: #{user1.name} booked #{resource1.name}"
  puts "   Booking ID: #{booking1.id}, Status: #{booking1.status}"
rescue => e
  puts "   ✗ Error: #{e.message}"
end

# 4. try to create a conflicting booking for the same resource
puts "\n4. ATTEMPTING CONFLICTING BOOKING"
begin
  booking2 = manager.create_booking(user: user2, resource: resource1)
  puts "   ✗ ERROR: This should have been blocked"
rescue ResourceUnavailableError => e
  puts "   ✓ CORRECTLY BLOCKED: #{e.message}"
end

# 5. show that the conflict is blocked
puts "\n5. VERIFYING RESOURCE STATUS"
puts "   #{resource1.name} available? #{resource1.available?}"
puts "   #{resource2.name} available? #{resource2.available?}"

# 6. cancel the first booking
puts "\n6. CANCELLING FIRST BOOKING"
manager.cancel_booking(booking1)
puts "   Booking #{booking1.id} status: #{booking1.status}"

# 7. show that the resource becomes available again
puts "\n7. VERIFYING RESOURCE AVAILABILITY AFTER CANCELLATION"
puts "   #{resource1.name} available? #{resource1.available?}"

puts "\n" + "=" * 60
puts "DEMONSTRATION COMPLETE"
puts "=" * 60

puts "\nFINAL SUMMARY:"
puts "- Total bookings created: #{manager.bookings.count}"
puts "- Active bookings: #{manager.active_bookings.count}"
puts "- Available resources: #{manager.available_resources([resource1, resource2]).count}"