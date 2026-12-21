sql_server_install 'Install SQL' do
  sa_password 'Supersecurepassword123'
  accept_eula true
  # Only the disposable hosted runner cannot survive a reboot.
  if ENV['SQL_SERVER_TEST_SKIP_REBOOT'] == 'true'
    sql_reboot false
    sysadmins [ENV.fetch('USERNAME')]
  end
end

sql_server_configure 'SQLEXPRESS'
