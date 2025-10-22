class UsersController < ApplicationController
  def index
    @users = User.all
  end

  def new
    @user = User.new
  end
  
  def create
    @user = User.new(uid: params[:user][:uid], 
    password: params[:user][:password],
    password_confirmation: params[:user][:password_confirmation])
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




  def edit
    @user = User.find_by(uid: session[:login_uid])
  end

  def update
    @user = User.find_by(uid: session[:login_uid])
    if @user.update(user_params)
      redirect_to profile_path, notice: "プロフィールを更新しました"
    else
      render :edit
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :bio)
  end



end
