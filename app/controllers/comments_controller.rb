class CommentsController < ApplicationController

    def comments_params
        params.require(:comment).permit(:content, :user_id)
    end

    def create
        @post = Post.find(params[:post_id])

        @post.comments.create(comments_params.merge(user: current_user))
        redirect_to post_path(@post)
    end
end
