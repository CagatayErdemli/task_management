class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_task
  before_action :set_comment, only: [ :destroy ]
  def create
    @comment=@task.comments.build(comment_params)
    @comment.user=current_user

    if @comment.save
      redirect_to @task, notice: "Yorum başarıyla eklendi"
    else
      redirect_to @task, alert: "Yorum eklenirken hata oluştu."
    end
  end

  def destroy
    if @comment.user== current_user
      @comment.destroy
      redirect_to @task, notice: "Yorum silindi."
    else
      redirect_to @task, alert: "Bu yorumu silme yetkiniz yok."
    end
  end


  private

  def set_task
    @task=current_user.tasks.find(params[:task_id])
  rescue ActiveRecord::RecordNotFound
    redirect_to tasks_path, alert: "Görev bulunamadı veya yetkiniz yok "
  end

  def set_comment
    @comment=@task.comments.find(params[:id])
  rescue ActiveRecord::RecordNotFound 
    redirect_to @task, alert:"Yorum bulunamadı."
  end

  def comment_params
    params.require(:comment).permit(:content)
  end
end
