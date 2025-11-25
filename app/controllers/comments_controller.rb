class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_task
  before_action :set_comment, only: [:destroy]
  before_action :authorize_user!, only: [:destroy]

  def create
    @comment = @task.comments.build(comment_params)
    @comment.user = current_user
    
    if @comment.save
      redirect_to @task, notice: 'Yorum başarıyla eklendi.'
    else
      @comments = @task.comments.includes(:user)
      render 'tasks/show', status: :unprocessable_entity
    end
  end

  def destroy
    @comment.destroy
    redirect_to @task, notice: 'Yorum başarıyla silindi.'
  end

  private

  def set_task
    @task = Task.find(params[:task_id])
  end

  def set_comment
    @comment = @task.comments.find(params[:id])
  end

  def authorize_user!
    unless @comment.user == current_user
      redirect_to @task, alert: 'Bu yorumu silemezsiniz.'
    end
  end

  def comment_params
    params.require(:comment).permit(:content)
  end
end