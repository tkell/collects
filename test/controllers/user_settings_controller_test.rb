require "test_helper"

class UserSettingsControllerTest < ActionDispatch::IntegrationTest
  test "update fails without authentication" do
    patch user_settings_url, params: { user_settings: { dark_mode: true } }
    assert_response :unauthorized
    
    body = JSON.parse(response.body)
    assert body.key?("error")
    assert_equal "Unauthorized", body["error"]
  end
  
  test "update dark mode to true succeeds" do
    user = users(:one)
    
    post login_url, params: { email: user.email, password: "password123" }
    assert_response :success
    
    old_dark_mode = user.user_settings.dark_mode
    
    patch user_settings_url, params: { user_settings: { dark_mode: true } }
    
    assert_response :ok
    body = JSON.parse(response.body)
    assert_equal "User settings updated successfully", body["message"]
    
    user.reload
    assert user.user_settings.dark_mode == true, "Dark mode should be enabled"
  end
  
  test "update dark mode to false succeeds" do
    user = users(:one)
    
    post login_url, params: { email: user.email, password: "password123" }
    assert_response :success
    
    old_dark_mode = user.user_settings.dark_mode
    
    patch user_settings_url, params: { user_settings: { dark_mode: false } }
    
    assert_response :ok
    body = JSON.parse(response.body)
    assert_equal "User settings updated successfully", body["message"]
    
    user.reload
    assert user.user_settings.dark_mode == false, "Dark mode should be disabled"
  end
end
