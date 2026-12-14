# Fixture: Sinatra app with a state-changing route and no token
# defence anywhere in the file (issue #1074). It lives in its own
# fixture because ruby_vuln.rb names a token check for CSRF002,
# which would silence this app-level heuristic there. The route also
# builds SQL by interpolation, so the file trips the critical/high
# gate every vulnerable fixture is expected to trip.
require 'sinatra'

enable :sessions

get '/balance' do
  "balance for #{session[:user_id]}"
end

post '/transfer' do # CSRF001
  Account.find_by_sql("UPDATE accounts SET balance = #{params[:amount]}") # SQLI005
  redirect '/balance'
end
