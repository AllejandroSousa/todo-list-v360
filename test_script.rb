require './config/environment'
app = ActionDispatch::Integration::Session.new(Rails.application)
user = User.first || FactoryBot.create(:user)
app.post '/users/sign_in', params: { user: { email: user.email, password: user.password } }
app.post '/tasks', params: { task: { content: "Hello" } }, headers: { 'Accept' => 'text/vnd.turbo-stream.html' }
puts "Status: #{app.response.status}"
puts app.response.body
