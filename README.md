# README

* Prerequisites necessary to get the application setup

1. Ruby version : `3.1.2`

2. System dependencies : Predefined Ruby and Rails Installation

3. Configuration : `bundle install`

4. Database creation : `rails db:create` ~> `rails db:migrate` _or_ `rails db:setup`

5. Database initialization : `rails db:init`

___ __________________ ______________ _____________________________ ________ ___

* STEPS to be performed before starting application

1. Add `database.yml` in config folder with postgres db configurations

2. Bundle the latest gemfile for installing dependencies

3. `rails db:seed` for data configuration

4. Then finally, `rails s` for starting a server

5. To assign  _Admin_ role to any regeistered user ,use this following command

   ```User.find_by(username: '_input_value_').add_role :admin```

   By default Role will be _Guest_ who cannot create/add Order or Delivery entries. Only Admin has that privilege.


...

_NOTE:_ If you've executed seeds, you can use this credentials for accessing the system as an admin_

_username_: "System admin", _password_: "Admin@123" 
