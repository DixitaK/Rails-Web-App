class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  # use resourcify (roles)
  def owner
    User.with_role(:owner, self).map {|e|
      "#{e.username} / #{e.email}"
    }
  end
end
