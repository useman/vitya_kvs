{{if $async_submit_successful=='true'}}
	<div class="success">{{$lang.resend_confirmation.success_message}}</div>
{{else}}
	<strong class="popup-title">{{$lang.resend_confirmation.title}}</strong>
	<div class="popup-holder">
		<form action="{{$lang.urls.resend_confirmation}}" data-form="ajax" method="post">
			<div class="generic-error hidden"></div>
			<div>
				<div class="row">
					<label for="resend_confirmation_email" class="field-label required">{{$lang.resend_confirmation.field_email}}</label>
					<input type="text" name="email" id="resend_confirmation_email" class="textfield" placeholder="{{$lang.resend_confirmation.field_email_hint}}"/>
					<div class="field-error down"></div>
				</div>

				{{if $disable_captcha==1}}
					<div class="bottom">
						<input type="hidden" name="action" value="resend_confirmation"/>
						<input type="hidden" name="email_link" value="{{$lang.urls.email_action}}"/>
						<input type="submit" class="submit" value="{{$lang.resend_confirmation.btn_resend_confirmation}}"/>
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
									<label for="resend_confirmation_code" class="field-label required">{{$lang.common_forms.field_captcha}}</label>
									<input type="text" name="code" id="resend_confirmation_code" class="textfield" autocomplete="off"/>
									<div class="field-error up"></div>
								</div>
							{{/if}}
							<input type="hidden" name="action" value="resend_confirmation"/>
							<input type="hidden" name="email_link" value="{{$lang.urls.email_action}}"/>
							<input type="submit" class="submit" value="{{$lang.resend_confirmation.btn_resend_confirmation}}"/>
						</div>
					</div>
				{{/if}}
			</div>
		</form>
	</div>
{{/if}}