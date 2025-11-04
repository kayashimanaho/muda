require "test_helper"

class MudaActionsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get muda_actions_index_url
    assert_response :success
  end

  test "should get new" do
    get muda_actions_new_url
    assert_response :success
  end

  test "should get create" do
    get muda_actions_create_url
    assert_response :success
  end
end
