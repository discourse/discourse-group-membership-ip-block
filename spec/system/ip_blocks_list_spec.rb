# frozen_string_literal: true

RSpec.describe "Group IP blocks list" do
  fab!(:admin)
  fab!(:group)

  let(:group_page) { PageObjects::Pages::Group.new }

  before do
    enable_current_plugin
    sign_in(admin)
  end

  it "saves the added IP block" do
    visit("/g/#{group.name}/manage/profile")

    list = PageObjects::Components::SelectKit.new(".ip-blocks-list .select-kit")
    list.expand
    list.search("198.51.100.0/24")
    list.press_enter_in_filter

    group_page.click_save
    expect(group_page).to have_saved
    expect(group.reload.custom_fields["ip_blocks_list"]).to eq("198.51.100.0/24")
  end
end
