class UsersController < ApplicationController
  before_action :require_login, only: [:show, :edit, :update, :destroy]

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.date_joined = Time.current

    if @user.save
      session[:user_id] = @user.id
      redirect_to tasks_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @user = current_user
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])
    if @user.update(user_params)
      redirect_to user_path(@user), notice: "Account updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end


  def update_password
    @user = User.find(params[:id])
    if @user.update(user_params)
      redirect_to @user, notice: "Password updated successfully."
    else
      render :edit_password
    end
  end

  def edit_password
    @user = User.find(params[:id])
  end



  def destroy
    current_user.destroy
    reset_session
    redirect_to login_path
  end

  def unsubscribe
    @user = current_user
  end

  def withdraw
    @user = current_user
    @user.destroy
    reset_session
    redirect_to login_path, notice: "Your account has been deleted successfully."
  end


  private

  def user_params
    params.require(:user).permit(:username, :email, :age, :password, :password_confirmation)
  end
end
