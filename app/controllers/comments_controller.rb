class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post
  before_action :set_comment, only: [:destroy]
  before_action :authorize_user!, only: [:destroy]

  def create
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to @post, notice: "Comment posted successfully."
    else
      redirect_to @post, alert: "Comment can't be blank."
    end
  end

  def destroy
    @comment.destroy
    redirect_to @post, notice: "Comment deleted."
  end

  private

  def comment_params
    params.require(:comment).permit(:body)
  end

  def set_post
    @post = Post.find_by!(slug: params[:post_slug])
  end

  def set_comment
    @comment = @post.comments.find(params[:id])
  end

  def authorize_user!
    redirect_to @post, alert: "Not authorized" unless @comment.user == current_user
  end
end
