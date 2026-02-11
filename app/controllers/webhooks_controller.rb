class WebhooksController < ApplicationController
    skip_before_action :verify_authenticity_token
  
    def email_event
      idempotency_key = params[:idempotency_key]
  
      # 🔒 Idempotency check
      event = EmailEvent.find_or_initialize_by(idempotency_key: idempotency_key)
  
      if event.persisted?
        render json: { message: "Already processed" }, status: :ok
        return
      end
  
      # Aseguramos que payload sea un hash seguro
      safe_payload = params.to_unsafe_h.slice("email", "other_keys_if_needed")
  
      event.assign_attributes(
        provider: params[:provider],
        event_type: params[:event_type],
        payload: safe_payload,
        status: "received"
      )
  
      event.save!
  
      # Si no querés que falle aún si el job no existe, comentá esta línea por ahora:
      ProcessEmailEventJob.perform_later(event.id.to_s) if defined?(ProcessEmailEventJob)
  
      render json: { message: "Accepted" }, status: :accepted
    rescue => e
      Rails.logger.error("Webhook failure: #{e.message}")
      render json: { error: e.message }, status: :internal_server_error
    end
  end
  