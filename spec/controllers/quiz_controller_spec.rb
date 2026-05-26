require 'rails_helper'

RSpec.describe "Quiz", type: :request do
  describe 'GET /quiz/' do
    let(:question) { Question.create!(body: '2 x 2 = ?', level: 2) }

    before do
      Answer.create!(question:, body: '4', correct: true)
      Answer.create!(question:, body: '3', correct: false)
      Answer.create!(question:, body: '2', correct: false)
      Answer.create!(question:, body: '1', correct: false)
    end
    
    it "renders index view with question and answers" do
      get('/quiz/')
      
      expect(response).to have_http_status(:ok)
      expect(response.body).to include('2 x 2 = ?')
      expect(response.body).to include('value="1"')
      expect(response.body).to include('value="2"')
      expect(response.body).to include('value="3"')
      expect(response.body).to include('value="4"')
     end
  end
end