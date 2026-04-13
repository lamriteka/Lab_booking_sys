require_relative 'constants'
require_relative 'errors'

class Booking
  attr_reader :id, :user, :resource, :status, :created_at
  
  @@next_id = 1
  
  def initialize(user:, resource:)
    @id = @@next_id
    @@next_id += 1
    @user = user
    @resource = resource
    @status = BookingSystem::Statuses::ACTIVE
    @created_at = Time.now
    
    if !user.can_book?
      raise UnauthorizedRoleError, "#{user.role} cannot create bookings"
    end
    
    if !resource.available?
      raise ResourceUnavailableError, "#{resource.name} is already booked"
    end
    
    resource.assign_booking(self)
  end
  
  def cancel
    @status = BookingSystem::Statuses::CANCELLED
    @resource.clear_booking
  end
end