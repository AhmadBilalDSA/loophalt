# Fixture: safe Sinatra shapes (issue #1074) — the authenticity-token
# middleware covers the state-changing route, and the route named
# only in a comment or a string is inert.
require 'sinatra'

enable :sessions
use Rack::Protection::AuthenticityToken

get '/balance' do
  "balance"
end

post '/transfer' do
  transfer(session[:user_id], params[:amount])
  redirect '/balance'
end

# post '/legacy-transfer' do -- commented out, not a route
note = "post '/also-not-a-route' do"
