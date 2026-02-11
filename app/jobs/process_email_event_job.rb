class ProcessEmailEventJob < ApplicationJob
  queue_as :default

  retry_on StandardError, wait: :exponentially_longer, attempts: 5

  def perform(event_id)
    event = EmailEvent.find(event_id)

    # Simular fallo aleatorio
    raise "Random failure" if rand < 0.2

    event.update!(
      status: "processed",
      processed_at: Time.current
    )

    Rails.logger.info("Processed EmailEvent #{event.id}")
  rescue => e
    event.inc(retry_count: 1)
    event.update(error_message: e.message)
    raise e
  end
end
