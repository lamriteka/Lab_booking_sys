require_relative 'constants'

class User
  attr_reader :id, :name, :role
  
  def initialize(id:, name:, role:)
    @id = id
    @name = name
    @role = role
  end
  
  def can_book?
    BookingSystem::Roles::ALLOWED_TO_BOOK.include?(@role)
  end
end