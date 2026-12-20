/* eslint-disable ember/no-classic-components, ember/require-tagless-components */
import Component from "@ember/component";
import { action, set } from "@ember/object";
import { classNames, tagName } from "@ember-decorators/component";
import ValueList from "discourse/admin/components/value-list";
import { i18n } from "discourse-i18n";

@tagName("div")
@classNames("group-edit-outlet", "field-container")
export default class FieldContainer extends Component {
  @action
  updateIpBlocks(values) {
    set(this.group.custom_fields, "ip_blocks_list", values.join("\n"));
  }

  <template>
    <div class="control-group ip-blocks-list">
      <label class="control-label" for="ip_blocks_list">
        {{i18n "admin.groups.ip_blocks_list.label"}}
      </label>
      <ValueList
        @values={{this.group.custom_fields.ip_blocks_list}}
        @name="ip_blocks_list"
        @onChange={{this.updateIpBlocks}}
        class="input-xxlarge"
      />
      <div class="desc">{{i18n "admin.groups.ip_blocks_list.description"}}</div>
    </div>
  </template>
}
