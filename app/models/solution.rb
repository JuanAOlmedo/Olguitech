# frozen_string_literal: true

class Solution < ApplicationRecord
    include Getters
    extend FriendlyId

    friendly_id :title, use: :slugged

    enum :status, %i[published drafted trashed], default: :drafted

    has_rich_text :content
    has_rich_text :content2
    has_one_attached :image

    has_many :product_referenceables, as: :referenceable, dependent: :destroy
    has_many :products, through: :product_referenceables, as: :referenceable

    has_many :category_categorizables, as: :categorizable, dependent: :destroy
    has_many :categories, through: :category_categorizables, as: :categorizable

    # Expirar el caché de main cuando se actualiza alguna solución
    after_commit :expire_main_cache

    private

    def expire_main_cache
        Rails.cache.delete("#{model_name.cache_key}/main")
    end
end
