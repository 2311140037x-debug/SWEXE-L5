class UsersController < ApplicationController
  def index
    @users = User.all
  end

  def new
    @user = User.new
  end
  
  def create
    @user = User.new(uid: params[:user][:uid], password: params[:user][:pass])
    if @user.save
      redirect_to root_path, notice: "ユーザー登録が完了しました"
    else
      render :new
    end
  end

  
  def destroy
    User.find(params[:id]).destroy
    redirect_to users_path
  end

end
