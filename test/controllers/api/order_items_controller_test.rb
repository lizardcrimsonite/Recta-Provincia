require "test_helper"

class Api::OrderItemsControllerTest < ActionDispatch::IntegrationTest
  test "should get create" do
    get api_order_items_create_url
    assert_response :success
  end

  test "should get update" do
    get api_order_items_update_url
    assert_response :success
  end

  test "should get destroy" do
    get api_order_items_destroy_url
    assert_response :success
  end
end
