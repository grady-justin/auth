class SessionsController < ApplicationController
  def new
    # render login form in sessions/new.html.erb
  end

  def create
    @user = User.find_by({"email" => params["email"]})
    if @user != nil
      if BCrypt::Password.new(@user["password"]) == params["password"]
        cookies["zebra"] ="giraffe"
        session["user_id"] = @user["id"]
        flash["notice"] = "Welcome"
        redirect_to "/companies"
      else 
        flash["notice"] = "Nooooo"
        redirect_to "/login"
      end  # <-- closes inner if/else
    else   # <-- belongs to outer if (@user != nil)
      flash["notice"] = "Nooooo"
      redirect_to "/login"
    end    # <-- closes outer if/else
  end

  def destroy
    # logout the user
    session["user_id"] = nil
    flash["notice"] = "Goodbye."
    redirect_to "/login"
  end
end