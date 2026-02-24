class TasksController < ApplicationController
  before_action :require_login

  def index
    @tasks = current_user.tasks
  end

  def create
    @task = current_user.tasks.new
    @task["description"] = params["description"]
    @task.save
    redirect_to "/tasks"
  end

  def destroy
    @task = current_user.tasks.find_by({ "id" => params["id"] })
    if @task != nil
      @task.destroy
    end
    redirect_to "/tasks"
  end
end