class TasksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_task, only: [:show, :edit, :update, :destroy]
  before_action :authorize_user!, only: [:show, :edit, :update, :destroy]

  def index
    @tasks = current_user.tasks.includes(:category)
    
    
    @tasks = @tasks.by_category(params[:category_id]) if params[:category_id].present?
    @tasks = @tasks.by_status(params[:status]) if params[:status].present?
    @tasks = @tasks.where(priority_level: params[:priority_level]) if params[:priority_level].present?
    
    
    @tasks = @tasks.ordered_by_due_date
    
    @categories = Category.ordered
  end

  def show
    @comment = Comment.new
    @comments = @task.comments.includes(:user)
  end

  def new
    @task = current_user.tasks.build
    @categories = Category.ordered
  end

  def edit
    @categories = Category.ordered
  end

  def create
    @task = current_user.tasks.build(task_params)
    
    if @task.save
      redirect_to @task, notice: 'Task başarıyla oluşturuldu.'
    else
      @categories = Category.ordered
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @task.update(task_params)
      redirect_to @task, notice: 'Task başarıyla güncellendi.'
    else
      @categories = Category.ordered
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    redirect_to tasks_path, notice: 'Task başarıyla silindi.', status: :see_other
  end

  private

  def set_task
    @task = Task.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to tasks_path, alert: 'Task bulunamadı.'
  end

  def authorize_user!
    unless @task.user == current_user
      redirect_to tasks_path, alert: 'Bu task\'a erişim yetkiniz yok.'
    end
  end

  def task_params
    params.require(:task).permit(:title, :description, :due_date, :category_id, :priority_level, :status)
  end
end