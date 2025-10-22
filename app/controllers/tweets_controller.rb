class TweetsController < ApplicationController
  def index
    @tweets = Tweet.all
  end

  def new
    @tweet = Tweet.new
  end
  
  def create
    if current_user
      @tweet = Tweet.new(message: params[:tweet][:message], user: current_user)
      if @tweet.save
        redirect_to tweets_path, notice: 'ツイートを投稿しました'
      else
        render :new
      end
    else
      redirect_to top_login_path, alert: 'ログインしてください'

    end
    
    
  end
  
  def destroy
    tweet = Tweet.find(params[:id])
    tweet.destroy
    redirect_to tweets_path, notice: 'ツイートを削除しました'
  end
end
