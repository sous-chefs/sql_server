sql_server_install 'Install SQL' do
  sa_password 'Supersecurepassword123'
  accept_eula true
  # Only the disposable hosted runner cannot survive a reboot.
  sql_reboot false if ENV['SQL_SERVER_TEST_SKIP_REBOOT'] == 'true'
end

sql_server_configure 'SQLEXPRESS'
