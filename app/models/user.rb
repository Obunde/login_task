class User < ApplicationRecord
  has_secure_password

  # Username presence
  validates :username, presence: true

  # Email format and uniqueness
  VALID_EMAIL_REGEX = /\A[^@\s]+@[^@\s]+\z/
  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: VALID_EMAIL_REGEX }

  # Age must be a positive number
  validates :age, numericality: { only_integer: true, greater_than: 0 }

  # Password constraints
  validates :password, length: { minimum: 8 }, allow_nil: true
  validate :password_complexity

  private

  def password_complexity
    return if password.blank?

    if password.match?(/\A\d+\z/)
      errors.add :password, "cannot contain only numbers"
    end

    if personal_info_in_password?
      errors.add :password, "cannot be similar to your personal information"
    end

    if common_password?
      errors.add :password, "is too common"
    end
  end

  def personal_info_in_password?
    password.include?(username.to_s) || password.include?(email.to_s)
  end

  def common_password?
    %w[password 123456 qwerty 111111 abc123].include?(password.downcase)
  end
end