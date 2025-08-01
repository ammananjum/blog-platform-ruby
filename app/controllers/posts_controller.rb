class PostsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_post, only: [:show, :edit, :update, :destroy]
  before_action :authorize_user!, only: [:edit, :update, :destroy]

  def index
    @posts = Post.where(status: "published")

    if params[:query].present?
      query = params[:query].downcase
      @posts = @posts.where("LOWER(title) LIKE ? OR LOWER(body) LIKE ?", "%#{query}%", "%#{query}%")
    end

    if params[:start_date].present? && params[:end_date].present?
      @posts = @posts.where(created_at: params[:start_date]..params[:end_date])
    end

    if params[:own_posts].present? && user_signed_in?
      @posts = @posts.where(user: current_user)
    end

    @posts = @posts.order(created_at: :desc)
  end

  def show
  end

  def new
    @post = current_user.posts.build
  end

  def create
    @post = current_user.posts.build(post_params)
    @post.slug = @post.title.parameterize

    if @post.save
      redirect_to @post, notice: "Post created successfully."
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      @post.update(slug: @post.title.parameterize)
      redirect_to @post, notice: "Post updated successfully."
    else
      render :edit
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, notice: "Post deleted successfully."
  end

  private
def set_post
  @post = Post.find_by!(slug: params[:slug])
end


  def authorize_user!
    redirect_to posts_path, alert: "Not authorized." unless @post.user == current_user
  end

  def post_params
    params.require(:post).permit(:title, :body, :status)
  end
end
