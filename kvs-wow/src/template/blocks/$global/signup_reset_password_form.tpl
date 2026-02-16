{{if $async_submit_successful=='true'}}
	<div class="success">{{$lang.reset_password.success_message}}</div>
{{else}}
	<strong class="popup-title">{{$lang.reset_password.title}}</strong>
	<div class="popup-holder">
		<form action="{{$lang.urls.reset_password}}" data-form="ajax" method="post">
			<div class="generic-error hidden"></div>
			<div>
				<div class="row">
					<label for="reset_password_email" class="field-label required">{{$lang.reset_password.field_email}}</label>
					<input type="text" name="email" id="reset_password_email" class="textfield" placeholder="{{$lang.reset_password.field_email_hint}}"/>
					<div class="field-error down"></div>
				</div>

				{{if $disable_captcha==1}}
					<div class="bottom">
						<input type="hidden" name="action" value="restore_password"/>
						<input type="hidden" name="email_link" value="{{$lang.urls.email_action}}"/>
						<input type="submit" class="submit" value="{{$lang.reset_password.btn_reset_password}}"/>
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
									<label for="reset_password_code" class="field-label required">{{$lang.common_forms.field_captcha}}</label>
									<input type="text" name="code" id="reset_password_code" class="textfield" autocomplete="off"/>
									<div class="field-error up"></div>
								</div>
							{{/if}}
							<input type="hidden" name="action" value="restore_password"/>
							<input type="hidden" name="email_link" value="{{$lang.urls.email_action}}"/>
							<input type="submit" class="submit" value="{{$lang.reset_password.btn_reset_password}}"/>
						</div>
					</div>
				{{/if}}
			</div>
		</form>
	</div>
{{/if}}