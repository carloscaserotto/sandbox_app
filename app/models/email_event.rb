class EmailEvent
  include Mongoid::Document
  include Mongoid::Timestamps

  field :provider, type: String
  field :event_type, type: String
  field :status, type: String

  field :idempotency_key, type: String
  field :payload, type: Hash

  field :processed_at, type: Time
  field :retry_count, type: Integer, default: 0
  field :error_message, type: String

  # 🔥 Indexes importantes
  index({ idempotency_key: 1 }, { unique: true })
  index({ status: 1 })
  index({ processed_at: 1 })
  index({ created_at: 1 })

  
  validates :provider, :event_type, :idempotency_key, presence: true
end
