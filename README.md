# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version : `3.1.2`

* System dependencies : Predefined Ruby and Rails Installation

* Configuration : `bundle install`

* Database creation : `rails db:create` ~> `rails db:migrate` | `rails db:setup`

* Database initialization : `rails db:init`

* Steps before running application

1. Add `database.yml` in config folder with postgres db configurations
2. Bundle the latest gemfile for installing dependencies
3. `rails db:seed` for data configuration

4. Then finally, `rails s` for starting a server

5. To assign  _Admin_ role to any regeistered user ,use this command
User.find_by(username:'_saved_input_').add_role :admin
By default Role will be _Guest_ who cannot create/add Order or Delivery entries. Only Admin user has that privilege.

If you ran seeds, you can use these credentials : 
_username_: **System ADMIN**, _password_: **Admin@123** for accessing the system as admin.

* ...
