<strong class="popup-title">{{$lang.login.title}}</strong>
<div class="popup-holder">
	<form action="{{$lang.urls.login}}" data-form="ajax" method="post">
		<div class="generic-error {{if $smarty.get.error!='only_for_members'}}hidden{{/if}}">
			{{if $smarty.get.error=='only_for_members'}}
				{{$lang.login.error_message_only_for_members}}
			{{/if}}
		</div>
		<div>
			<div class="row">
				<label for="login_username" class="field-label required">{{$lang.login.field_username}}</label>
				<input type="text" name="username" id="login_username" class="textfield" placeholder="{{$lang.login.field_username_hint}}"/>
				<div class="field-error down"></div>
			</div>

			<div class="row">
				<label for="login_pass" class="field-label required">{{$lang.login.field_password}}</label>
				<input type="password" name="pass" id="login_pass" class="textfield"/>
				<div class="field-error down"></div>
			</div>

			{{if $enable_remember_me==1}}
				<div class="row">
					<input type="checkbox" name="remember_me" id="login_remember_me" class="checkbox" value="1"/>
					<label for="login_remember_me">{{$lang.login.field_remember_me}}</label>
				</div>
			{{/if}}

			{{if $use_captcha==1}}
				<div class="row">
					<label>{{$lang.common_forms.field_captcha_hint}}</label>
					<div class="captcha-control">
						{{if $recaptcha_site_key!=''}}
							<div data-name="code">
								<div data-recaptcha-key="{{$recaptcha_site_key}}" data-recaptcha-theme="{{if $lang.theme.style=='metal'}}dark{{else}}light{{/if}}"></div>
								<div class="field-error down"></div>
							</div>
						{{else}}
							<div class="image">
								<img src="{{$lang.urls.captcha|replace:"%ID%":"logon"}}?rand={{$smarty.now}}" alt="{{$lang.common_forms.field_captcha_image}}"/>
								<label for="login_code" class="field-label required">{{$lang.common_forms.field_captcha}}</label>
								<input type="text" name="code" id="login_code" class="textfield" autocomplete="off"/>
								<div class="field-error up"></div>
							</div>
						{{/if}}
					</div>
				</div>
			{{/if}}

			<div class="bottom">
				<input type="hidden" name="action" value="login"/>
				<input type="hidden" name="email_link" value="{{$lang.urls.email_action}}"/>
				<input type="submit" class="submit" value="{{$lang.login.btn_log_in}}"/>
				<div class="links">
					<p><a data-href="{{$lang.urls.signup}}" data-fancybox="ajax">{{$lang.login.link_join_now}}</a></p>
					<p>
						<a data-href="{{$lang.urls.reset_password}}" data-fancybox="ajax">{{$lang.login.link_reset_password}}</a> /
						<a data-href="{{$lang.urls.resend_confirmation}}" data-fancybox="ajax">{{$lang.login.link_resend_confirmation}}</a>
					</p>
				</div>
			</div>
		</div>
	</form>
</div>