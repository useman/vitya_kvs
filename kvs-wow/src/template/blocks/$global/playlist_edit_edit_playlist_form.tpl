{{if $async_submit_successful=='true'}}
	{{if $smarty.post.action=='change_complete'}}
		<div class="success" data-fancybox="refresh">
			{{$lang.edit_playlist.success_message|replace:"%1%":$async_object_data.title}}
		</div>
	{{else}}
		<div data-playlist-id="{{$async_object_data.playlist_id}}" data-playlist-title="{{$async_object_data.title}}">
			{{$lang.edit_playlist.success_message_create|replace:"%1%":$async_object_data.title}}
		</div>
	{{/if}}
{{else}}
	<strong class="popup-title">
		{{if $smarty.post.playlist_id>0}}
			{{$lang.edit_playlist.title_edit_playlist}}
		{{else}}
			{{$lang.edit_playlist.title_create_playlist}}
		{{/if}}
	</strong>
	<div class="popup-holder">
		<form {{if $smarty.post.playlist_id>0}}action="{{$lang.urls.memberzone_edit_playlist|replace:"%ID%":$smarty.post.playlist_id}}"{{else}}action="{{$lang.urls.memberzone_create_playlist}}"{{/if}} data-form="ajax" method="post">
			<div class="generic-error {{if $smarty.post.is_locked==0}}hidden{{/if}}">
				{{if $smarty.post.is_locked==1}}
					{{$lang.validation.common.playlist_locked}}
				{{/if}}
			</div>
			<div>
				<div class="row">
					<label for="edit_playlist_title" class="field-label required">{{$lang.edit_playlist.field_title}}</label>
					<input type="text" name="title" id="edit_playlist_title" class="textfield" value="{{$smarty.post.title}}" placeholder="{{$lang.edit_playlist.field_title_hint}}" {{if $lang.playlists.truncate_title_to>0}}maxlength="{{$lang.playlists.truncate_title_to}}"{{/if}} {{if $smarty.post.is_locked==1}}readonly{{/if}}/>
					<div class="field-error down"></div>
				</div>

				<div class="row">
					<label for="edit_playlist_description" class="field-label {{if $require_description==1}}required{{/if}}">{{$lang.edit_playlist.field_description}}</label>
					<textarea name="description" id="edit_playlist_description" class="textarea" rows="3" placeholder="{{$lang.edit_playlist.field_description_hint}}" {{if $smarty.post.is_locked==1}}readonly{{/if}}>{{$smarty.post.description}}</textarea>
					<div class="field-error down"></div>
				</div>

				{{if $max_categories==1}}
					<div class="row" data-name="category_ids">
						<label for="edit_playlist_categories" class="field-label {{if $require_categories==1}}required{{/if}}">{{$lang.edit_playlist.field_category}}</label>
						<select id="edit_playlist_categories" name="category_ids[]" class="selectbox" {{if $smarty.post.is_locked==1}}disabled{{/if}}>
							<option value="">{{$lang.common_forms.field_select_default}}</option>
							{{foreach item="item" from=$list_categories}}
								<option value="{{$item.category_id}}" {{if is_array($smarty.post.category_ids) && in_array($item.category_id,$smarty.post.category_ids)}}selected{{/if}}>{{$item.title}}</option>
							{{/foreach}}
						</select>
						<div class="field-error down"></div>
					</div>
				{{else}}
					{{assign var="category_ids" value=""}}
					{{assign var="category_text" value=""}}
					{{foreach item="category_id" from=$smarty.post.category_ids}}
						{{foreach item="item" from=$list_categories}}
							{{if $category_id==$item.category_id}}
								{{if $category_ids!=''}}
									{{assign var="category_ids" value="`$category_ids`, "}}
									{{assign var="category_text" value="`$category_text`, "}}
								{{/if}}
								{{assign var="category_ids" value="`$category_ids``$item.category_id`"}}
								{{assign var="category_text" value="`$category_text``$item.title`"}}
							{{/if}}
						{{/foreach}}
					{{/foreach}}
					<div class="row list-selector" {{if $smarty.post.is_locked==0}}data-name="category_ids" data-selector="{{$lang.urls.categories_selector}}" data-selected="{{$category_ids}}"{{/if}}>
						<label for="edit_playlist_categories" class="field-label {{if $require_categories==1}}required{{/if}}">{{$lang.edit_playlist.field_categories}}</label>
						<input type="text" id="edit_playlist_categories" class="textfield" value="{{$category_text}}" placeholder="{{$lang.edit_playlist.field_categories_hint|replace:"%1%":$max_categories}}" readonly/>
						<div class="field-error down"></div>
						{{foreach item="item" from=$smarty.post.category_ids}}
							<input type="hidden" name="category_ids[]" value="{{$item}}"/>
						{{/foreach}}
					</div>
				{{/if}}

				<div class="row">
					<label for="edit_playlist_tags" class="field-label {{if $require_tags==1}}required{{/if}}">{{$lang.edit_playlist.field_tags}}</label>
					<input type="text" name="tags" id="edit_playlist_tags" class="textfield" value="{{$smarty.post.tags}}" placeholder="{{$lang.edit_playlist.field_tags_hint}}" {{if $smarty.post.is_locked==1}}readonly{{/if}}/>
					<div class="field-error down"></div>
				</div>

				{{if $lang.enable_playlists=='true'}}
					<div class="row">
						<div class="button-group">
							<label for="edit_playlist_is_private" class="field-label">{{$lang.edit_playlist.field_is_private}}</label>
							<div class="row">
								<input type="radio" id="edit_playlist_is_private_0" name="is_private" value="0" class="radio" {{if $smarty.post.is_private==0}}checked{{/if}} {{if $smarty.post.is_locked==1}}disabled{{/if}}>
								<label for="edit_playlist_is_private_0">{{$lang.edit_playlist.field_is_private_values.0}}</label>
								<input type="radio" id="edit_playlist_is_private_1" name="is_private" value="1" class="radio" {{if $smarty.post.is_private==1}}checked{{/if}} {{if $smarty.post.is_locked==1}}disabled{{/if}}>
								<label for="edit_playlist_is_private_1">{{$lang.edit_playlist.field_is_private_values.1}}</label>
							</div>
						</div>
						<div class="field-error down"></div>
					</div>
				{{/if}}

				<div class="bottom">
					{{if $lang.enable_playlists!='true'}}
						<input type="hidden" name="is_private" value="1"/>
					{{/if}}
					{{if $smarty.post.playlist_id>0}}
						<input type="hidden" name="action" value="change_complete"/>
						<input type="submit" class="submit" value="{{$lang.edit_playlist.btn_edit_playlist}}" {{if $smarty.post.is_locked==1}}disabled{{/if}}/>
					{{else}}
						<input type="hidden" name="action" value="add_new_complete"/>
						<input type="submit" class="submit" value="{{$lang.edit_playlist.btn_create_playlist}}"/>
					{{/if}}
				</div>
			</div>
		</form>
	</div>
{{/if}}