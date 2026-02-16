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

{{if in_array('users|manage_awards',$smarty.session.permissions)}}
	{{assign var="can_invoke_additional" value=1}}
	{{assign var="can_invoke_batch" value=1}}
{{else}}
	{{assign var="can_invoke_additional" value=0}}
	{{assign var="can_invoke_batch" value=0}}
{{/if}}

<div class="dg_wrapper">
	<form action="{{$page_name}}" method="get" class="form_dgf">
		<div class="dgf">
			<table>
				<tr>
					<td class="dgf_label">{{$lang.common.dg_filter_show_on_page}}:</td>
					<td class="dgf_control"><input type="text" name="num_on_page" size="3" value="{{$smarty.session.save.$page_name.num_on_page}}"/></td>
					<td class="dgf_label">{{$lang.stats.users_awards_filter_group_by}}:</td>
					<td class="dgf_control">
						<select name="se_group_by" class="dgf_switcher">
							<option value="user" {{if $smarty.session.save.$page_name.se_group_by=='user'}}selected="selected"{{/if}}>{{$lang.stats.users_awards_filter_group_by_user}}</option>
							<option value="log" {{if $smarty.session.save.$page_name.se_group_by=='log'}}selected="selected"{{/if}}>{{$lang.stats.users_awards_filter_group_by_full}}</option>
						</select>
					</td>
					<td class="dgf_control">
						<input type="submit" value="{{$lang.common.dg_filter_btn_submit}}"/>
						<input type="submit" name="reset_filter" value="{{$lang.common.dg_filter_btn_reset}}" {{if $table_filtered==0}}disabled="disabled"{{/if}}/>
					</td>
					<td class="dgf_advanced_link">
						<a href="javascript:stub()" class="dgf_filters {{if $table_filtered==1}}dgf_selected{{/if}}">{{$lang.common.dg_filter_filters}}</a>
						<a href="javascript:stub()" class="dgf_columns">{{$lang.common.dg_filter_columns}}</a>
					</td>
				</tr>
			</table>
		</div>
		<div class="dgf dgf_advanced_filters {{if $table_filtered==0}}hidden{{/if}}">
			<table class="dgf_filter">
				<tr>
					<td class="dgf_label {{if $smarty.session.save.$page_name.se_user!=''}}dgf_selected{{/if}}">{{$lang.stats.users_awards_field_user}}:</td>
					<td class="dgf_control">
						<div class="insight">
							<div class="js_params">
								<span class="js_param">url=async/insight_users.php</span>
							</div>
							<input type="text" name="se_user" size="20" value="{{$smarty.session.save.$page_name.se_user}}"/>
						</div>
					</td>
				</tr>
			</table>
			<table class="dgf_filter">
				<tr>
					<td class="dgf_label {{if $smarty.session.save.$page_name.se_award_type!=''}}dgf_selected{{/if}}">{{$lang.stats.users_awards_field_award_type}}:</td>
					<td class="dgf_control">
						<select name="se_award_type">
							<option value="">{{$lang.common.dg_filter_option_all}}</option>
							<option value="1" {{if $smarty.session.save.$page_name.se_award_type==1}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_signup}}</option>
							<option value="15" {{if $smarty.session.save.$page_name.se_award_type==15}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_login}}</option>
							<option value="2" {{if $smarty.session.save.$page_name.se_award_type==2}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_avatar}}</option>
							<option value="16" {{if $smarty.session.save.$page_name.se_award_type==16}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_cover}}</option>
							<option value="3" {{if $smarty.session.save.$page_name.se_award_type==3}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_comment}}</option>
							<option value="4" {{if $smarty.session.save.$page_name.se_award_type==4}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_video_upload}}</option>
							<option value="5" {{if $smarty.session.save.$page_name.se_award_type==5}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_album_upload}}</option>
							<option value="9" {{if $smarty.session.save.$page_name.se_award_type==9}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_post_upload}}</option>
							<option value="6" {{if $smarty.session.save.$page_name.se_award_type==6}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_video_sale}}</option>
							<option value="7" {{if $smarty.session.save.$page_name.se_award_type==7}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_album_sale}}</option>
							<option value="13" {{if $smarty.session.save.$page_name.se_award_type==13}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_profile_sale}}</option>
							<option value="14" {{if $smarty.session.save.$page_name.se_award_type==14}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_dvd_sale}}</option>
							<option value="8" {{if $smarty.session.save.$page_name.se_award_type==8}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_referral}}</option>
							<option value="10" {{if $smarty.session.save.$page_name.se_award_type==10}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_donate}}</option>
							<option value="11" {{if $smarty.session.save.$page_name.se_award_type==11}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_video_views}}</option>
							<option value="12" {{if $smarty.session.save.$page_name.se_award_type==12}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_album_views}}</option>
							<option value="17" {{if $smarty.session.save.$page_name.se_award_type==17}}selected="selected"{{/if}}>{{$lang.stats.users_awards_field_award_type_embed_views}}</option>
						</select>
					</td>
				</tr>
			</table>
			<table class="dgf_filter">
				<tr>
					<td class="dgf_label {{if $smarty.session.save.$page_name.se_payout!=''}}dgf_selected{{/if}}">{{$lang.stats.users_awards_filter_payout}}:</td>
					<td class="dgf_control">
						<select name="se_payout">
							<option value="">{{$lang.common.dg_filter_option_all}}</option>
							<option value="1" {{if $smarty.session.save.$page_name.se_payout==1}}selected="selected"{{/if}}>{{$lang.stats.users_awards_filter_payout_done}}</option>
							<option value="2" {{if $smarty.session.save.$page_name.se_payout==2}}selected="selected"{{/if}}>{{$lang.stats.users_awards_filter_payout_not_done}}</option>
						</select>
					</td>
				</tr>
			</table>
			<table class="dgf_filter">
				<tr>
					<td class="dgf_label {{if $smarty.session.save.$page_name.se_period_id>0}}dgf_selected{{/if}}">{{$lang.stats.common_period}}:</td>
					<td class="dgf_control">
						<div class="de_vis_sw_select">
							<select id="se_period_id" name="se_period_id" class="dgf_date_period">
								<option value="">{{$lang.common.dg_filter_option_all}}</option>
								<option value="1" {{if $smarty.session.save.$page_name.se_period_id==1}}selected="selected"{{/if}}>{{$lang.stats.common_period_days7}}</option>
								<option value="2" {{if $smarty.session.save.$page_name.se_period_id==2}}selected="selected"{{/if}}>{{$lang.stats.common_period_days30}}</option>
								<option value="3" {{if $smarty.session.save.$page_name.se_period_id==3}}selected="selected"{{/if}}>{{$lang.stats.common_period_current_month}}</option>
								<option value="4" {{if $smarty.session.save.$page_name.se_period_id==4}}selected="selected"{{/if}}>{{$lang.stats.common_period_prev_month}}</option>
								<option value="5" {{if $smarty.session.save.$page_name.se_period_id==5}}selected="selected"{{/if}}>{{$lang.stats.common_period_custom}}</option>
							</select>
						</div>
					</td>
				</tr>
			</table>
			<table class="dgf_filter se_period_id_5">
				<tr>
					<td class="dgf_label {{if $smarty.session.save.$page_name.se_date_from>0}}dgf_selected{{/if}}">{{$lang.stats.common_date_from}}:</td>
					{{if $smarty.session.save.$page_name.se_date_from!=''}}{{assign var="temp" value=$smarty.session.save.$page_name.se_date_from}}{{else}}{{assign var="temp" value='00-00-000'}}{{/if}}
					<td class="dgf_control">{{html_select_date prefix='se_date_from_' start_year='+0' end_year='2006' reverse_years="1" field_order=DMY time=$temp}}</td>
				</tr>
			</table>
			<table class="dgf_filter se_period_id_5">
				<tr>
					<td class="dgf_label {{if $smarty.session.save.$page_name.se_date_to>0}}dgf_selected{{/if}}">{{$lang.stats.common_date_to}}:</td>
					{{if $smarty.session.save.$page_name.se_date_to!=''}}{{assign var="temp" value=$smarty.session.save.$page_name.se_date_to}}{{else}}{{assign var="temp" value='00-00-000'}}{{/if}}
					<td class="dgf_control">{{html_select_date prefix='se_date_to_' start_year='+0' end_year='2006' reverse_years="1" field_order=DMY time=$temp}}</td>
				</tr>
			</table>
		</div>
		<div class="dgf dgf_advanced_columns hidden">
			{{assign var="table_columns_display_mode" value="selector"}}
			{{include file="table_columns_inc.tpl"}}
		</div>
	</form>
	<form action="{{$page_name}}" method="post" class="form_dg">
		<div class="dg">
			<table>
				<colgroup>
					<col width="1%"/>
					{{assign var="table_columns_display_mode" value="sizes"}}
					{{include file="table_columns_inc.tpl"}}
					{{if $smarty.session.save.$page_name.se_group_by=='log'}}
						<col width="1%"/>
					{{/if}}
				</colgroup>
				<tr class="dg_header">
					<td class="dg_selector"><input type="checkbox" name="row_select[]" value="0" {{if $smarty.session.save.$page_name.se_group_by!='log'}}disabled="disabled"{{/if}}/></td>
					{{assign var="table_columns_display_mode" value="header"}}
					{{include file="table_columns_inc.tpl"}}
					{{if $smarty.session.save.$page_name.se_group_by=='log'}}
						<td>{{$lang.common.dg_actions}}</td>
					{{/if}}
				</tr>
				{{foreach name=data item=item from=$data|smarty:nodefaults}}
					<tr class="dg_data{{if $smarty.foreach.data.iteration % 2==0}} dg_even{{/if}}">
						<td class="dg_selector"><input type="checkbox" name="row_select[]" value="{{$item.$table_key_name}}" {{if $smarty.session.save.$page_name.se_group_by!='log' || $item.payout_id!=0 || $item.tokens_granted==0}}disabled="disabled"{{/if}}/></td>
						{{assign var="table_columns_display_mode" value="data"}}
						{{include file="table_columns_inc.tpl"}}
						{{if $smarty.session.save.$page_name.se_group_by=='log'}}
							<td>
								{{if $can_invoke_additional==1 && $item.payout_id==0 && $item.tokens_granted>0}}
									<a href="javascript:stub()" class="additional" title="{{$lang.common.dg_actions_additional}}">
										<span class="js_params">
											<span class="js_param">id={{$item.$table_key_name}}</span>
											<span class="js_param">tokens={{$item.tokens_granted}}</span>
											<span class="js_param">user={{$item.user|default:$item.user_id}}</span>
										</span>
									</a>
								{{/if}}
							</td>
						{{/if}}
					</tr>
				{{/foreach}}
				{{foreach name=data item=item from=$total|smarty:nodefaults}}
					<tr class="dg_total">
						<td class="dg_selector"></td>
						{{assign var="table_columns_display_mode" value="summary"}}
						{{assign var="table_columns_summary_field_name" value=$table_summary_field_name}}
						{{include file="table_columns_inc.tpl"}}
						{{if $smarty.session.save.$page_name.se_group_by=='log'}}
							<td></td>
						{{/if}}
					</tr>
				{{/foreach}}
		   </table>
			{{if $can_invoke_additional==1}}
				<ul class="dg_additional_menu_template">
					{{if in_array('users|manage_awards',$smarty.session.permissions)}}
						<li class="js_params">
							<span class="js_param">href=?batch_action=revert&amp;row_select[]=${id}</span>
							<span class="js_param">title={{$lang.stats.users_awards_action_revert}}</span>
							<span class="js_param">confirm={{$lang.stats.users_awards_action_revert_confirm|replace:"%1%":'${tokens}'|replace:"%2%":'${user}'}}</span>
						</li>
					{{/if}}
				</ul>
			{{/if}}
		</div>
		<div class="dgb">
			<table>
				<tr>
					{{if $smarty.session.save.$page_name.se_group_by=='log'}}
						{{if $can_invoke_batch==1}}
							<td class="dgb_label">{{$lang.common.dg_batch_actions}}:</td>
							<td class="dgb_control">
								<select name="batch_action">
									<option value="0">{{$lang.common.dg_batch_actions_select}}</option>
									<option value="revert">{{$lang.stats.users_awards_batch_action_revert}}</option>
								</select>
							</td>
							<td class="dgb_control">
								<input type="submit" value="{{$lang.common.dg_batch_actions_btn_execute}}" disabled="disabled"/>
							</td>
						{{/if}}
					{{/if}}
					<td class="dgb_list_stats">{{$lang.common.dg_list_stats|replace:"%1%":$total_num}}</td>
				</tr>
			</table>
			<ul class="dgb_actions_configuration">
				<li class="js_params">
					<span class="js_param">value=revert</span>
					<span class="js_param">confirm={{$lang.stats.users_awards_batch_action_revert_confirm|replace:"%1%":'${count}'}}</span>
				</li>
			</ul>
		</div>
	</form>
</div>
{{include file="navigation.tpl"}}