require_relative 'booking'

class BookingManager
  attr_reader :bookings
  
  def initialize
    @bookings = []
  end
  
  def create_booking(user:, resource:)
    booking = Booking.new(user: user, resource: resource)
    @bookings << booking
    booking
  end
  
  def cancel_booking(booking)
    booking.cancel
  end
  
  def active_bookings
    @bookings.select { |b| b.status == BookingSystem::Statuses::ACTIVE }
  end
  
  def available_resources(resources)
    resources.select { |r| r.available? }
  end
end