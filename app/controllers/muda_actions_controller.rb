class MudaActionsController < ApplicationController
  before_action :authenticate_user!

  def index
    @muda_actions = current_user.muda_actions.order(created_at: :desc)
  end

  def new
    @muda_action = MudaAction.new
  end

  def create
    @muda_action = current_user.muda_actions.new(muda_action_params)
    @muda_action.points = rand(1..10) # ランダムでムダポイント付与
    if @muda_action.save
      flash[:notice] = "ムダ行動を記録しました！#{@muda_action.points}ポイント獲得！"
      redirect_to muda_actions_path
    else
      render :new
    end
  end

  private

  def muda_action_params
    params.require(:muda_action).permit(:content)
  end
end
