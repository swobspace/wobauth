require 'rails_helper'

module Wobauth
  RSpec.describe "Wobauth models", type: :model do
    {
      Authority  => "wobauth_authorities",
      Group      => "wobauth_groups",
      Membership => "wobauth_memberships",
      Role       => "wobauth_roles",
      User       => "wobauth_users",
    }.each do |model, table_name|
      describe model do
        it { expect(model.superclass).to eq(::ApplicationRecord) }
        it { expect(model.table_name).to eq(table_name) }
      end
    end
  end
end
