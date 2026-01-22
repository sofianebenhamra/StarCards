require "test_helper"

class CharactersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @person = people(:one)
  end

  test "should get index" do
    get root_url
    assert_response :success
  end

  test "should get show" do
    get character_show_url(@person)
    assert_response :success
  end
end
