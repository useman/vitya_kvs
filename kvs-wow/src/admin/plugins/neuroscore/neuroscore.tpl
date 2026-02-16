{{*
	Developed by Kernel Team
	http://kernel-team.com
	Version: 1.0
*}}

{{if is_array($list_messages)}}
	<div class="message">
		{{foreach item=item from=$list_messages|smarty:nodefaults}}
			<p>{{$item}}</p>
		{{/foreach}}
	</div>
{{/if}}

<form action="{{$page_name}}" method="post">
	<div class="err_list {{if !is_array($smarty.post.errors)}}hidden{{/if}}">
		<div class="err_header">{{if is_array($smarty.post.errors)}}{{$lang.validation.common_header}}{{/if}}</div>
		<div class="err_content">
			{{if is_array($smarty.post.errors)}}
				<ul>
					{{foreach name=data_err item=item_err from=$smarty.post.errors|smarty:nodefaults}}
						<li>{{$item_err}}</li>
					{{/foreach}}
				</ul>
			{{/if}}
		</div>
	</div>
	<div>
		<input type="hidden" name="action" value="save"/>
		<input type="hidden" name="plugin_id" value="{{$smarty.request.plugin_id}}"/>
	</div>
	<table class="de">
		<colgroup>
			<col width="5%"/>
			<col width="95%"/>
		</colgroup>
		<tr>
			<td class="de_header" colspan="2"><div><a href="{{$page_name}}">{{$lang.plugins.submenu_plugins_home}}</a> / {{$lang.plugins.neuroscore.title}} &nbsp;[<a id="doc_expander" class="de_expand" href="javascript:stub()">{{$lang.plugins.plugin_divider_description}}</a>]</div></td>
		</tr>
		<tr class="doc_expander hidden">
			<td class="de_control" colspan="2">
				{{$lang.plugins.neuroscore.long_desc}}
			</td>
		</tr>
		<tr>
			<td class="de_separator" colspan="2"><div>{{$lang.plugins.neuroscore.divider_general}}</div></td>
		</tr>
		<tr>
			<td class="de_label de_required">{{$lang.plugins.neuroscore.field_api_key}} (*):</td>
			<td class="de_control">
				<input type="text" name="api_key" class="fixed_300" value="{{$smarty.post.api_key}}"/>
				{{if $smarty.session.userdata.is_expert_mode==0}}
					<br/><span class="de_hint">{{$lang.plugins.neuroscore.field_api_key_hint}}</span>
				{{/if}}
			</td>
		</tr>
		<tr>
			<td class="de_label">{{$lang.plugins.neuroscore.field_balance}}:</td>
			<td class="de_control">
				${{$smarty.post.balance_usd|default:'0.00'}}
			</td>
		</tr>
		<tr>
			<td class="de_label">{{$lang.plugins.neuroscore.field_on_empty_balance}}:</td>
			<td class="de_control">
				<select name="on_empty_balance">
					<option value="0" {{if $smarty.post.on_empty_balance==0}}selected="selected"{{/if}}>{{$lang.plugins.neuroscore.field_on_empty_balance_schedule}}</option>
					<option value="1" {{if $smarty.post.on_empty_balance==1}}selected="selected"{{/if}}>{{$lang.plugins.neuroscore.field_on_empty_balance_ignore}}</option>
				</select>
				{{if $smarty.session.userdata.is_expert_mode==0}}
					<br/><span class="de_hint">{{$lang.plugins.neuroscore.field_on_empty_balance_hint}}</span>
				{{/if}}
			</td>
		</tr>
		<tr>
			<td class="de_label">{{$lang.plugins.neuroscore.field_enable_debug}}:</td>
			<td class="de_control">
				<div class="de_lv_pair"><input type="checkbox" name="is_debug_enabled" value="1" {{if $smarty.post.is_debug_enabled==1}}checked="checked"{{/if}}/><label>{{$lang.plugins.neuroscore.field_enable_debug_enabled}}</label></div>
				{{if $smarty.post.is_debug_enabled==1}}
					(<a href="{{$page_name}}?plugin_id=neuroscore&amp;action=get_debug_log" rel="external">{{$lang.plugins.neuroscore.field_enable_debug_log}}</a>)
				{{/if}}
				{{if $smarty.session.userdata.is_expert_mode==0}}
					<br/><span class="de_hint">{{$lang.plugins.neuroscore.field_enable_debug_hint}}</span>
				{{/if}}
			</td>
		</tr>
		<tr>
			<td class="de_separator" colspan="2"><div>{{$lang.plugins.neuroscore.divider_score}}</div></td>
		</tr>
		<tr>
			<td class="de_simple_text" colspan="2">
				{{if $smarty.session.userdata.is_expert_mode==0}}
					<span class="de_hint">{{$lang.plugins.neuroscore.divider_score_hint}}</span>
				{{/if}}
			</td>
		</tr>
		<tr>
			<td class="de_label">{{$lang.plugins.neuroscore.field_score_enable}}:</td>
			<td class="de_control">
				<div class="de_lv_pair de_vis_sw_checkbox"><input type="checkbox" id="score_is_enabled" name="score_is_enabled" value="1" {{if $smarty.post.score_is_enabled==1}}checked="checked"{{/if}}/><label>{{$lang.plugins.neuroscore.field_score_enable_enabled}}</label></div>
				{{if $smarty.session.userdata.is_expert_mode==0}}
					<br/><span class="de_hint">{{$lang.plugins.neuroscore.field_score_enable_hint}}</span>
				{{/if}}
			</td>
		</tr>
		<tr class="score_is_enabled_on">
			<td class="de_label">{{$lang.plugins.neuroscore.field_score_screenshot_type}}:</td>
			<td class="de_control">
				<select name="score_screenshot_type">
					<option value="0" {{if $smarty.post.score_screenshot_type==0}}selected="selected"{{/if}}>{{$lang.plugins.neuroscore.field_score_screenshot_type_all}}</option>
					<option value="1" {{if $smarty.post.score_screenshot_type==1}}selected="selected"{{/if}}>{{$lang.plugins.neuroscore.field_score_screenshot_type_auto}}</option>
				</select>
				{{if $smarty.session.userdata.is_expert_mode==0}}
					<br/><span class="de_hint">{{$lang.plugins.neuroscore.field_score_screenshot_type_hint}}</span>
				{{/if}}
			</td>
		</tr>
		<tr class="score_is_enabled_on">
			<td class="de_label">{{$lang.plugins.neuroscore.field_score_screenshot_max_count}}:</td>
			<td class="de_control">
				<input type="text" name="score_screenshot_max_count" class="fixed_100" value="{{if $smarty.post.score_screenshot_max_count>0}}{{$smarty.post.score_screenshot_max_count}}{{/if}}"/>
				{{if $smarty.session.userdata.is_expert_mode==0}}
					<br/><span class="de_hint">{{$lang.plugins.neuroscore.field_score_screenshot_max_count_hint}}</span>
				{{/if}}
			</td>
		</tr>
		<tr class="score_is_enabled_on">
			<td class="de_label">
				<div class="de_required score_screenshot_retain_option_1">{{$lang.plugins.neuroscore.field_score_screenshot_retain}} (*):</div>
				<div class="score_screenshot_retain_option_0">{{$lang.plugins.neuroscore.field_score_screenshot_retain}}:</div>
			</td>
			<td class="de_control">
				<div class="de_vis_sw_select">
					<select id="score_screenshot_retain_option" name="score_screenshot_retain_option">
						<option value="0" {{if $smarty.post.score_screenshot_retain_count==0}}selected="selected"{{/if}}>{{$lang.plugins.neuroscore.field_score_screenshot_retain_all}}</option>
						<option value="1" {{if $smarty.post.score_screenshot_retain_count>0}}selected="selected"{{/if}}>{{$lang.plugins.neuroscore.field_score_screenshot_retain_count}}</option>
					</select>
					<span class="score_screenshot_retain_option_1">
						&nbsp;&nbsp;
						<input type="text" name="score_screenshot_retain_count" class="fixed_100" value="{{if $smarty.post.score_screenshot_retain_count>0}}{{$smarty.post.score_screenshot_retain_count}}{{/if}}"/>
					</span>
					{{if $smarty.session.userdata.is_expert_mode==0}}
						<br/>
						<span class="de_hint score_screenshot_retain_option_0">{{$lang.plugins.neuroscore.field_score_screenshot_retain_all_hint}}</span>
						<span class="de_hint score_screenshot_retain_option_1">{{$lang.plugins.neuroscore.field_score_screenshot_retain_count_hint}}</span>
					{{/if}}
				</div>
			</td>
		</tr>
		<tr class="score_is_enabled_on">
			<td class="de_label de_required">{{$lang.plugins.neuroscore.field_apply_to}} (*):</td>
			<td class="de_control">
				<table class="control_group">
					{{assign var="values" value="admins,site,import,feeds,grabbers,ftp,manual"}}
					{{foreach from=","|explode:$values item="item"}}
						<tr>
							<td>
								<div class="de_lv_pair de_vis_sw_checkbox"><input type="checkbox" id="score_apply_to_{{$item}}" name="score_apply_to[]" value="{{$item}}" {{if in_array($item, $smarty.post.score_apply_to)}}checked="checked"{{/if}}/><label>{{$lang.plugins.neuroscore.field_apply_to_list.$item}}</label></div>
								{{if $smarty.session.userdata.is_expert_mode==0}}
									{{assign var="item_hint" value="`$item`_hint"}}
									{{if $lang.plugins.neuroscore.field_apply_to_list.$item_hint}}
										<br/><span class="de_hint">{{$lang.plugins.neuroscore.field_apply_to_list.$item_hint}}</span>
									{{/if}}
								{{/if}}
							</td>
						</tr>
						{{if $item=='feeds'}}
							<tr class="score_apply_to_{{$item}}_on">
								<td class="de_dependent">
									<div class="de_vis_sw_select">
										<select id="score_apply_to_feeds_type" name="score_apply_to_feeds_type">
											<option value="0" {{if count($smarty.post.score_apply_to_feeds)==0}}selected="selected"{{/if}}>{{$lang.plugins.neuroscore.field_apply_to_feeds_all}}</option>
											<option value="1" {{if count($smarty.post.score_apply_to_feeds)>0}}selected="selected"{{/if}}>{{$lang.plugins.neuroscore.field_apply_to_feeds_selected}}</option>
										</select>
									</div>
								</td>
							</tr>
							{{foreach from=$smarty.post.feeds|smarty:nodefaults item="feed"}}
								<tr class="score_apply_to_{{$item}}_on score_apply_to_feeds_type_1">
									<td class="de_dependent">
										<div class="de_lv_pair"><input type="checkbox" name="score_apply_to_feeds[]" value="{{$feed.feed_id}}" {{if in_array($feed.feed_id, $smarty.post.score_apply_to_feeds)}}checked="checked"{{/if}}/><label>{{$lang.plugins.neuroscore.field_apply_to_feeds_feed|replace:"%1%":$feed.title}}</label></div>
									</td>
								</tr>
							{{/foreach}}
						{{/if}}
					{{/foreach}}
				</table>
			</td>
		</tr>
		<tr>
			<td class="de_action_group" colspan="2">
				<input type="submit" name="save_default" value="{{$lang.plugins.neuroscore.btn_save}}"/>
			</td>
		</tr>
	</table>
</form>