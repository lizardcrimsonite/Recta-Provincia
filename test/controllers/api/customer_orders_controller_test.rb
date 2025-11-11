require "test_helper"

class Api::CustomerOrdersControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get api_customer_orders_index_url
    assert_response :success
  end

  test "should get show" do
    get api_customer_orders_show_url
    assert_response :success
  end

  test "should get create" do
    get api_customer_orders_create_url
    assert_response :success
  end

  test "should get update" do
    get api_customer_orders_update_url
    assert_response :success
  end

  test "should get destroy" do
    get api_customer_orders_destroy_url
    assert_response :success
  end
end
