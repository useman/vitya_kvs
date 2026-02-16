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
				<div class="two-sections">
					<div class="section-one">
						<strong class="section-title">{{$lang.edit_profile.sub_title_display}}</strong>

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
							<label for="edit_profile_country_id" class="field-label {{if $require_country==1}}required{{/if}}">{{$lang.edit_profile.field_country}}</label>
							<select id="edit_profile_country_id" name="country_id" class="selectbox">
								<option value="">{{$lang.common_forms.field_select_default}}</option>
								{{foreach from=$list_countries item="item" key="key"}}
									<option value="{{$key}}" {{if $smarty.post.country_id==$key}}selected{{/if}}>{{$item}}</option>
								{{/foreach}}
							</select>
							<div class="field-error down"></div>
						</div>

						<div class="row">
							<label for="edit_profile_city" class="field-label {{if $require_city==1}}required{{/if}}">{{$lang.edit_profile.field_city}}</label>
							<input type="text" name="city" id="edit_profile_city" class="textfield" value="{{$smarty.post.city}}" maxlength="100" placeholder="{{$lang.edit_profile.field_city_hint}}"/>
							<div class="field-error down"></div>
						</div>
					</div>

					<div class="section-two">
						<strong class="section-title">{{$lang.edit_profile.sub_title_more}}</strong>

						<div class="row">
							<label for="edit_profile_gender_id" class="field-label {{if $require_gender==1}}required{{/if}}">{{$lang.edit_profile.field_gender}}</label>
							<select id="edit_profile_gender_id" name="gender_id" class="selectbox">
								<option value="">{{$lang.common_forms.field_select_default}}</option>
								{{foreach item="item" key="key" from=$lang.edit_profile.field_gender_values}}
									<option value="{{$key}}" {{if $smarty.post.gender_id==$key}}selected{{/if}}>{{$item}}</option>
								{{/foreach}}
							</select>
							<div class="field-error down"></div>
						</div>

						<div class="row">
							<label for="edit_profile_relationship_status_id" class="field-label {{if $require_relationship_status==1}}required{{/if}}">{{$lang.edit_profile.field_relationship_status}}</label>
							<select id="edit_profile_relationship_status_id" name="relationship_status_id" class="selectbox">
								<option value="">{{$lang.common_forms.field_select_default}}</option>
								{{foreach item="item" key="key" from=$lang.edit_profile.field_relationship_status_values}}
									<option value="{{$key}}" {{if $smarty.post.relationship_status_id==$key}}selected{{/if}}>{{$item}}</option>
								{{/foreach}}
							</select>
							<div class="field-error down"></div>
						</div>

						<div class="row">
							<label for="edit_profile_orientation_id" class="field-label {{if $require_orientation==1}}required{{/if}}">{{$lang.edit_profile.field_orientation}}</label>
							<select id="edit_profile_orientation_id" name="orientation_id" class="selectbox">
								<option value="">{{$lang.common_forms.field_select_default}}</option>
								{{foreach item="item" key="key" from=$lang.edit_profile.field_orientation_values}}
									<option value="{{$key}}" {{if $smarty.post.orientation_id==$key}}selected{{/if}}>{{$item}}</option>
								{{/foreach}}
							</select>
							<div class="field-error down"></div>
						</div>

						<div class="row date">
							<label for="edit_profile_birth_date" class="field-label {{if $require_birth_date==1}}required{{/if}}">{{$lang.edit_profile.field_birth_date}}</label>
							<fieldset name="birth_date">
								{{if $smarty.post.birth_date!='0000-00-00'}}
									{{assign var="birth_date_Day" value=$smarty.post.birth_date|date_format:"%e"|intval}}
									{{assign var="birth_date_Month" value=$smarty.post.birth_date|date_format:"%m"|intval}}
									{{assign var="birth_date_Year" value=$smarty.post.birth_date|date_format:"%Y"|intval}}
								{{/if}}
								<select id="edit_profile_birth_date" name="birth_date_Day" class="selectbox">
									<option value="">{{$lang.common_forms.field_select_day}}</option>
									{{section name="days" start="0" loop="31"}}
										<option value="{{$smarty.section.days.iteration}}" {{if $smarty.section.days.iteration==$birth_date_Day}}selected{{/if}}>{{$smarty.section.days.iteration}}</option>
									{{/section}}
								</select>
								<select name="birth_date_Month" class="selectbox">
									<option value="">{{$lang.common_forms.field_select_month}}</option>
									{{section name="months" start="0" loop="12"}}
										<option value="{{$smarty.section.months.iteration}}" {{if $smarty.section.months.iteration==$birth_date_Month}}selected{{/if}}>{{$lang.common_forms.field_select_month_values[$smarty.section.months.iteration]}}</option>
									{{/section}}
								</select>
								<select name="birth_date_Year" class="selectbox">
									{{assign var="last_year" value=$smarty.now|date_format:"%Y"}}
									{{assign var="last_year" value=$last_year+$config.min_user_age+1}}
									<option value="">{{$lang.common_forms.field_select_year}}</option>
									{{section name="years" loop=$last_year max=100 step="-1"}}
										<option value="{{$smarty.section.years.index}}" {{if $smarty.section.years.index==$birth_date_Year}}selected{{/if}}>{{$smarty.section.years.index}}</option>
									{{/section}}
								</select>
								<div class="field-error down"></div>
							</fieldset>
						</div>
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