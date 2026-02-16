{{if $smarty.request.action=='change_profile'}}
	{{if $async_submit_successful=='true'}}
		<div class="success" data-fancybox="refresh">
			{{$lang.edit_profile.success_message_changed_profile}}
		</div>
	{{else}}
		<strong class="popup-title">{{$lang.edit_profile.title_edit_profile}}</strong>
		<div class="popup-holder">
			<form action="{{$lang.urls.edit_profile}}" data-form="ajax" method="post">
				<div class="generic-error hidden"></div>
				<div>
					<div class="row">
						<label for="edit_profile_display_name" class="field-label required">{{$lang.edit_profile.field_display_name}}</label>
						<input type="text" name="display_name" id="edit_profile_display_name" class="textfield" value="{{$smarty.post.display_name}}" {{if $lang.memberzone.truncate_username_to>0}}maxlength="{{$lang.memberzone.truncate_username_to}}"{{/if}} placeholder="{{$lang.edit_profile.field_display_name_hint}}"/>
						<div class="field-error down"></div>
					</div>

					<div class="row">
						<label for="edit_profile_avatar" class="field-label {{if $require_avatar==1}}required{{/if}}">{{$lang.edit_profile.field_avatar|replace:"%1%":$avatar_size}}</label>
						<div class="file-control">
							<input type="text" class="textfield" placeholder="{{if $smarty.post.avatar==''}}{{$lang.common_forms.file_upload_btn_browse}}{{else}}{{$lang.common_forms.file_upload_btn_change}}{{/if}} {{$lang.edit_profile.field_avatar_hint|replace:"%1%":$avatar_size}}" readonly/>
							<div class="button">
								{{if $smarty.post.avatar==''}}
									{{$lang.common_forms.file_upload_btn_browse}}
								{{else}}
									{{$lang.common_forms.file_upload_btn_change}}
								{{/if}}
							</div>
							<input type="file" name="avatar" id="edit_profile_avatar" class="file"/>
							<div class="field-error down"></div>
						</div>
					</div>

					<div class="row">
						<label for="edit_profile_about_me" class="field-label">{{$lang.edit_profile.field_about_me}}</label>
						{{if $lang.enable_smileys=='true'}}
							<div class="smileys-support two-lines">
								{{include file="include_smileys_bar.tpl"}}
								<textarea name="about_me" id="edit_profile_about_me" class="textarea" rows="3" placeholder="{{$lang.edit_profile.field_about_me_hint}}">{{$smarty.post.about_me}}</textarea>
								<div class="field-error down"></div>
							</div>
						{{else}}
							<textarea name="about_me" id="edit_profile_about_me" class="textarea" rows="3" placeholder="{{$lang.edit_profile.field_about_me_hint}}">{{$smarty.post.about_me}}</textarea>
							<div class="field-error down"></div>
						{{/if}}
					</div>
				</div>

				<div class="bottom">
					<input type="hidden" name="action" value="change_profile"/>
					<input type="submit" class="submit" value="{{$lang.edit_profile.btn_change}}"/>
				</div>
			</form>
		</div>
	{{/if}}
{{/if}}

{{if $smarty.request.action=='change_pass'}}
	{{if $async_submit_successful=='true'}}
		<div class="success">
			{{$lang.edit_profile.success_message_changed_password}}
		</div>
	{{else}}
		<strong class="popup-title">{{$lang.edit_profile.title_edit_password}}</strong>
		<div class="popup-holder">
			<form action="{{$lang.urls.edit_password}}" data-form="ajax" method="post">
				<div class="generic-error hidden"></div>
				<div>
					<div class="row">
						<label for="edit_profile_old_pass" class="field-label required">{{$lang.edit_profile.field_old_password}}</label>
						<input type="password" name="old_pass" id="edit_profile_old_pass" class="textfield"/>
						<div class="field-error down"></div>
					</div>

					<div class="row">
						<label for="edit_profile_pass" class="field-label required">{{$lang.edit_profile.field_password}}</label>
						<input type="password" name="pass" id="edit_profile_pass" class="textfield" placeholder="{{$lang.edit_profile.field_password_hint}}"/>
						<div class="field-error down"></div>
					</div>

					<div class="row">
						<label for="edit_profile_pass2" class="field-label required">{{$lang.edit_profile.field_password2}}</label>
						<input type="password" name="pass2" id="edit_profile_pass2" class="textfield" placeholder="{{$lang.edit_profile.field_password2_hint}}"/>
						<div class="field-error down"></div>
					</div>

					<div class="bottom">
						<input type="hidden" name="action" value="change_pass"/>
						<input type="submit" class="submit" value="{{$lang.edit_profile.btn_change}}"/>
					</div>
				</div>
			</form>
		</div>
	{{/if}}
{{/if}}

{{if $smarty.request.action=='change_email'}}
	{{if $async_submit_successful=='true'}}
		<div class="success">
			{{if $send_email==1}}
				{{$lang.edit_profile.success_message_changed_email_confirm}}
			{{else}}
				{{$lang.edit_profile.success_message_changed_email}}
			{{/if}}
		</div>
	{{else}}
		<strong class="popup-title">{{$lang.edit_profile.title_edit_email}}</strong>
		<div class="popup-holder">
			<form action="{{$lang.urls.edit_email}}" data-form="ajax" method="post">
				<div class="generic-error hidden"></div>
				<div>
					<div class="row">
						<label for="edit_profile_old_email" class="field-label">{{$lang.edit_profile.field_old_email}}</label>
						<input type="text" id="edit_profile_old_email" class="textfield" value="{{$old_email}}" readonly/>
						<div class="field-error down"></div>
					</div>

					<div class="row">
						<label for="edit_profile_email" class="field-label required">{{$lang.edit_profile.field_email}}</label>
						<input type="text" name="email" id="edit_profile_email" class="textfield"/>
						<div class="field-error down"></div>
					</div>

					<div class="bottom">
						<input type="hidden" name="action" value="change_email"/>
						<input type="hidden" name="email_link" value="{{$lang.urls.email_action}}"/>
						<input type="submit" class="submit" value="{{$lang.edit_profile.btn_change}}"/>
					</div>
				</div>
			</form>
		</div>
	{{/if}}
{{/if}}