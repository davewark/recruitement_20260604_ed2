class QuizController < ApplicationController
  def show
    @question = Question.all.sample
    @answers = @question.answers.shuffle
  end

  def answer
    redirect_to(action: :show)
  end
end
