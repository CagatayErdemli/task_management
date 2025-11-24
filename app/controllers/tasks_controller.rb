class TasksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_task, only: [:show, :edit, :update, :destroy]

  def index
    @tasks = current_user.tasks.includes(:category).order(due_date: :asc)
  end

  def show
  end

  def new
    @task = current_user.tasks.build
    @categories = Category.all
  end

  def create
    @task = current_user.tasks.build(task_params)

    if @task.save
      redirect_to @task, notice: "Görev başarıyla oluşturuldu"
    else
      @categories = Category.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @categories = Category.all
  end

  def update
    if @task.update(task_params)
      redirect_to @task, notice: "Görev başarıyla güncellendi."
    else
      @categories = Category.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    redirect_to tasks_url, notice: "Görev başarıyla silindi"
  end

  private

  def set_task
    @task = current_user.tasks.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to tasks_url, alert: "Aradığınız görev bulunamadı veya yetkiniz yok"
  end

  def task_params
    params.require(:task).permit(:title, :description, :due_date, :category_id, :priority_level, :status)
  end
end
