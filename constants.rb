module BookingSystem
  module Roles
    STUDENT = "student"
    ASSISTANT = "assistant"
    ADMIN = "admin"
    
    ALLOWED_TO_BOOK = [STUDENT, ASSISTANT]
  end
  
  module Statuses
    ACTIVE = "active"
    CANCELLED = "cancelled"
  end
end