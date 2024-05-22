module Users
  class QuestionsController < ApplicationController
    before_action :set_question, only: %i[show]

    def index
      tags = Tag.joins(:tag_key, :tag_value)
          .where(tag_key: { key: 'year' }, tag_value: { value: params[:year]})
          .or(Tag.joins(:tag_key, :tag_value).where(tag_key: { key: 'exam' }, tag_value: { value: params[:exam] }))

      @questions = Question.joins(:tags).where(tags: { id: tags.ids })

    #   tags = Tag.joins(:tag_key, :tag_value)
    #       .where(tag_key: { key: 'year' }, tag_value: { value: params[:year] })
    #       .or(Tag.joins(:tag_key, :tag_value).where(tag_key: { key: 'exam' }, tag_value: { value: params[:exam] }))

    #  @questions = Question.joins(:rich_text_content)
    #               .joins(:tags).where(tags: { id: tags.ids })
    #               .distinct
    #   # @questions = Question.joins(:rich_text_content)
    #   # .left_joins(tags: [:tag_key, :tag_value])
    #   # .distinct

    #   if params[:query].present?
    #   query_param = "%#{params[:query]}%"
    #   @questions = @questions.where("action_text_rich_texts.body LIKE :query OR questions.title LIKE :query", query: query_param)
    #   end

      # if params[:year].present? && params[:exam].present?
      #   tags = Tag.joins(:tag_key, :tag_value)
      #   .where(tag_key: { key: 'year' }, tag_value: { value: params[:year] })
      #   .and(Tag.joins(:tag_key, :tag_value).where(tag_key: { key: 'exam' }, tag_value: { value: params[:exam]}))
      #   @questions = Question.joins(:tags).where(tags: { id: tags.ids })
      # end

      # if params[:year].present?
      # @questions = @questions.where(tags: { tag_keys: { key: 'year' }, tag_values: { value: params[:year] } })
      # end

      # if params[:exam].present?
      # @questions = @questions.where(tags: { tag_keys: { key: 'exam' }, tag_values: { value: params[:exam] } })
      # end

      @exam_tag_values = TagValue.joins(:tags)
      .joins("INNER JOIN tag_keys ON tags.tag_key_id = tag_keys.id")
      .where(tag_keys: { key: 'exam' })
      .distinct

      @year_tag_values = TagValue.joins(:tags)
      .joins("INNER JOIN tag_keys ON tags.tag_key_id = tag_keys.id")
      .where(tag_keys: { key: 'year' })
      .distinct
    end

    def show
      @question
    end

    private

    def set_question
      @question = Question.find(params[:id])
    end
  end
end
