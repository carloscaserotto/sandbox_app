class PageView < ApplicationRecord
  validates :url, presence: true

  # 🔥 Turbo Streams: notifica automáticamente después de crear
  after_create_commit do
    broadcast_append_to "page_views", target: "page_views_list"
  end
end
