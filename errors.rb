class BookingError < StandardError; end
class ResourceUnavailableError < BookingError; end
class UnauthorizedRoleError < BookingError; end
class InvalidBookingError < BookingError; end