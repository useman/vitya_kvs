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
			<div>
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

				{{if count($access_codes)>0}}
					<div class="row">
						<label for="signup_access_code" class="field-label {{if $require_access_code=='1'}}required{{/if}}">{{$lang.signup.field_access_code}}</label>
						<input type="text" name="access_code" id="signup_access_code" class="textfield" placeholder="{{$lang.signup.field_access_code_hint}}"/>
						<div class="field-error down"></div>
					</div>
				{{/if}}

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
			</div>
		</form>
	</div>
{{/if}}