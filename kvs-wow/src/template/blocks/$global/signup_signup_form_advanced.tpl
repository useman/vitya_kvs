{{if $async_submit_successful=='true'}}
	<div class="success" {{if $smarty.session.user_id>0}}data-fancybox="refresh"{{/if}}>
		{{if $smarty.session.user_id>0}}
			{{if $smarty.session.status_id==3}}
				{{$lang.signup.success_message_premium_member|replace:"%1%":$lang.project_name}}
			{{else}}
				{{$lang.signup.success_message_active_member|replace:"%1%":$lang.project_name}}
			{{/if}}
		{{else}}
			{{$lang.signup.success_message_not_confirmed_member|replace:"%1%":$lang.project_name}}
		{{/if}}
	</div>
{{else}}
	<strong class="popup-title">{{$lang.signup.title}}</strong>
	<div class="popup-holder">
		<form action="{{$lang.urls.signup}}" data-form="ajax" method="post">
			<div class="generic-error hidden"></div>
			<div class="two-sections">
				<div class="section-one">
					<strong class="section-title">{{$lang.signup.sub_title_account}}</strong>

					<div class="row">
						<label for="signup_email" class="field-label required">{{$lang.signup.field_email}}</label>
						<input type="text" name="email" id="signup_email" class="textfield" maxlength="100" placeholder="{{$lang.signup.field_email_hint2}}"/>
						<input type="hidden" name="username" data-form-populate-from="email"/>
						<div class="field-error down"></div>
					</div>

					<div class="row">
						<label for="signup_pass" class="field-label required">{{$lang.signup.field_password}}</label>
						<input type="password" name="pass" id="signup_pass" class="textfield" placeholder="{{$lang.signup.field_password_hint}}"/>
						<div class="field-error down"></div>
					</div>

					<div class="row">
						<label for="signup_pass2" class="field-label required">{{$lang.signup.field_password2}}</label>
						<input type="password" name="pass2" id="signup_pass2" class="textfield" placeholder="{{$lang.signup.field_password2_hint}}"/>
						<div class="field-error down"></div>
					</div>

					<div class="row">
						<label for="signup_display_name" class="field-label required">{{$lang.signup.field_display_name}}</label>
						<input type="text" name="display_name" id="signup_display_name" class="textfield" {{if $lang.memberzone.truncate_username_to>0}}maxlength="{{$lang.memberzone.truncate_username_to}}"{{/if}} placeholder="{{$lang.signup.field_display_name_hint}}"/>
						<div class="field-error down"></div>
					</div>

					<div class="row">
						<label for="signup_avatar" class="field-label {{if $require_avatar==1}}required{{/if}}">{{$lang.signup.field_avatar|replace:"%1%":$avatar_size}}</label>
						<div class="file-control">
							<input type="text" class="textfield" placeholder="{{$lang.common_forms.file_upload_btn_browse}} {{$lang.signup.field_avatar_hint|replace:"%1%":$avatar_size}}" readonly/>
							<div class="button">{{$lang.common_forms.file_upload_btn_browse}}</div>
							<input type="file" name="avatar" id="signup_avatar" class="file"/>
							<div class="field-error down"></div>
						</div>
					</div>
				</div>
				<div class="section-two">
					<strong class="section-title">{{$lang.signup.sub_title_personal}}</strong>

					<div class="row">
						<label for="signup_country_id" class="field-label {{if $require_country==1}}required{{/if}}">{{$lang.signup.field_country}}</label>
						<select id="signup_country_id" name="country_id" class="selectbox">
							<option value="">{{$lang.common_forms.field_select_default}}</option>
							{{foreach from=$list_countries item="item" key="key"}}
								<option value="{{$key}}" {{if $smarty.post.country_id==$key}}selected{{/if}}>{{$item}}</option>
							{{/foreach}}
						</select>
						<div class="field-error down"></div>
					</div>

					<div class="row">
						<label for="signup_city" class="field-label {{if $require_city==1}}required{{/if}}">{{$lang.signup.field_city}}</label>
						<input type="text" name="city" id="signup_city" class="textfield" maxlength="100" placeholder="{{$lang.signup.field_city_hint}}"/>
						<div class="field-error down"></div>
					</div>

					<div class="row">
						<label for="signup_gender_id" class="field-label {{if $require_gender==1}}required{{/if}}">{{$lang.signup.field_gender}}</label>
						<select id="signup_gender_id" name="gender_id" class="selectbox">
							<option value="">{{$lang.common_forms.field_select_default}}</option>
							{{foreach item="item" key="key" from=$lang.signup.field_gender_values}}
								<option value="{{$key}}">{{$item}}</option>
							{{/foreach}}
						</select>
						<div class="field-error down"></div>
					</div>

					<div class="row">
						<label for="signup_relationship_status_id" class="field-label {{if $require_relationship_status==1}}required{{/if}}">{{$lang.signup.field_relationship_status}}</label>
						<select id="signup_relationship_status_id" name="relationship_status_id" class="selectbox">
							<option value="">{{$lang.common_forms.field_select_default}}</option>
							{{foreach item="item" key="key" from=$lang.signup.field_relationship_status_values}}
								<option value="{{$key}}">{{$item}}</option>
							{{/foreach}}
						</select>
						<div class="field-error down"></div>
					</div>

					<div class="row date">
						<label for="signup_birth_date" class="field-label {{if $require_birth_date==1}}required{{/if}}">{{$lang.signup.field_birth_date}}</label>
						<fieldset name="birth_date">
							<select id="signup_birth_date" name="birth_date_Day" class="selectbox">
								<option value="">{{$lang.common_forms.field_select_day}}</option>
								{{section name="days" start="0" loop="31"}}
									<option value="{{$smarty.section.days.iteration}}">{{$smarty.section.days.iteration}}</option>
								{{/section}}
							</select>
							<select name="birth_date_Month" class="selectbox">
								<option value="">{{$lang.common_forms.field_select_month}}</option>
								{{section name="months" start="0" loop="12"}}
									<option value="{{$smarty.section.months.iteration}}">{{$lang.common_forms.field_select_month_values[$smarty.section.months.iteration]}}</option>
								{{/section}}
							</select>
							<select name="birth_date_Year" class="selectbox">
								{{assign var="last_year" value=$smarty.now|date_format:"%Y"}}
								{{assign var="last_year" value=$last_year+$config.min_user_age+1}}
								<option value="">{{$lang.common_forms.field_select_year}}</option>
								{{section name="years" loop=$last_year max=100 step="-1"}}
									<option value="{{$smarty.section.years.index}}">{{$smarty.section.years.index}}</option>
								{{/section}}
							</select>
							<div class="field-error down"></div>
						</fieldset>
					</div>
				</div>
			</div>

			{{if $disable_captcha==1}}
				<div class="bottom">
					<input type="hidden" name="action" value="signup"/>
					<input type="hidden" name="email_link" value="{{$lang.urls.email_action}}"/>
					<input type="submit" class="submit" value="{{$lang.signup.btn_signup}}"/>
				</div>
			{{else}}
				<div class="bottom">
					<label>{{$lang.common_forms.field_captcha_hint}}</label>
					<div class="captcha-control">
						{{if $recaptcha_site_key!=''}}
							<div data-name="code">
								<div data-recaptcha-key="{{$recaptcha_site_key}}" data-recaptcha-theme="{{if $lang.theme.style=='metal'}}dark{{else}}light{{/if}}"></div>
								<div class="field-error down"></div>
							</div>
						{{else}}
							<div class="image">
								<img src="{{$lang.urls.captcha|replace:"%ID%":"signup"}}?rand={{$smarty.now}}" alt="{{$lang.common_forms.field_captcha_image}}"/>
								<label for="signup_code" class="field-label required">{{$lang.common_forms.field_captcha}}</label>
								<input type="text" name="code" id="signup_code" class="textfield" autocomplete="off"/>
								<div class="field-error up"></div>
							</div>
						{{/if}}
						<input type="hidden" name="action" value="signup"/>
						<input type="hidden" name="email_link" value="{{$lang.urls.email_action}}"/>
						<input type="submit" class="submit" value="{{$lang.signup.btn_signup}}"/>
					</div>
				</div>
			{{/if}}
		</form>
	</div>
{{/if}}