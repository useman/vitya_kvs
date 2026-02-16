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
	<div class="err_list hidden">
		<div class="err_header"></div>
		<div class="err_content"></div>
	</div>
	<div>
		<input type="hidden" name="action" value="approve"/>
	</div>
	<table class="de">
		<tr>
			<td class="de_header"><div>{{$lang.settings.file_changes_header}}</div></td>
		</tr>
		{{if $smarty.session.userdata.is_expert_mode==0}}
			<tr>
				<td class="de_control"><span class="de_hint">{{$lang.settings.file_changes_header_hint}}</span></td>
			</tr>
		{{/if}}
		<tr>
			<td class="de_table_control">
				<table class="de_edit_grid">
					<colgroup>
						<col width="1%"/>
						<col/>
						<col/>
						<col/>
					</colgroup>
					<tr class="eg_header">
						<td class="eg_selector"><div><input type="checkbox" checked="checked"/></div></td>
						<td>{{$lang.settings.file_changes_col_path}}</td>
						<td>{{$lang.settings.file_changes_col_description}}</td>
						<td>{{$lang.settings.file_changes_col_modified_date}}</td>
					</tr>
					{{if count($data)>0}}
						{{foreach item=item from=$data|smarty:nodefaults}}
							<tr class="eg_data fixed_height_30">
								<td class="eg_selector"><input type="checkbox" name="approve[]" value="{{$item.change_id}}" checked="checked"/></td>
								<td><a rel="external" href="project_pages_history.php?action=change&amp;item_id={{$item.change_id}}">{{$item.path}}</a></td>
								<td>{{$item.description}}</td>
								<td>{{$item.added_date|date_format:$smarty.session.userdata.full_date_format}}</td>
							</tr>
						{{/foreach}}
					{{else}}
						<tr class="eg_data fixed_height_30">
							<td colspan="3">{{$lang.settings.file_changes_no_changes}}</td>
						</tr>
					{{/if}}
				</table>
			</td>
		</tr>
		{{if count($data)>0}}
			<tr>
				<td class="de_action_group" colspan="4">
					<input type="submit" value="{{$lang.settings.file_changes_btn_approve}}"/>
				</td>
			</tr>
		{{/if}}
	</table>
</form>