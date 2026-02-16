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
						<label for="signup_username" class="field-label required">{{$lang.signup.field_username}}</label>
						<input type="text" name="username" id="signup_username" class="textfield" maxlength="100" placeholder="{{$lang.signup.field_username_hint}}"/>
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
						<label for="signup_email" class="field-label required">{{$lang.signup.field_email}}</label>
						<input type="text" name="email" id="signup_email" class="textfield" maxlength="100" placeholder="{{$lang.signup.field_email_hint}}"/>
						<div class="field-error down"></div>
					</div>
				</div>

				<div class="section-two">
					<strong class="section-title">{{$lang.signup.sub_title_premium}}</strong>

					<div class="row">
						<div class="button-group">
							<input type="hidden" name="payment_option" value="2"/>
							{{if $disable_free_access!=1}}
								<div class="toggle-button inversed {{if $smarty.post.payment_option==1}}active{{/if}}" data-action="choose">
									<input id="payment_option_1" type="radio" class="radio" name="payment_option" value="1" {{if $smarty.post.payment_option==1}}checked{{/if}}/>
									<label for="payment_option_1">{{$lang.memberzone.access_packages.free}}</label>
								</div>
							{{/if}}
							{{foreach item="item" from=$card_packages}}
								<div class="row">
									<div class="toggle-button inversed {{if $smarty.post.payment_option!=1 && $item.is_default==1}}active{{/if}}" data-action="choose">
										<input id="card_package_id_{{$item.package_id}}" type="radio" class="radio" name="card_package_id" value="{{$item.package_id}}" {{if $smarty.post.payment_option!=1 && $item.is_default==1}}checked{{/if}}/>
										<label for="card_package_id_{{$item.package_id}}">{{$lang.memberzone.access_packages[$item.external_id]|default:$item.title}}</label>
									</div>
								</div>
							{{/foreach}}
						</div>
					</div>
				</div>
			</div>

			<div class="bottom">
				{{if $disable_free_access==1 || $disable_captcha==1}}
					<input type="hidden" name="action" value="signup"/>
					<input type="hidden" name="email_link" value="{{$lang.urls.email_action}}"/>
					<input type="hidden" name="back_link" value="{{$lang.urls.payment_action}}"/>
					<input type="submit" class="submit" value="{{$lang.signup.btn_signup}}"/>
				{{else}}
					<label {{if $smarty.post.payment_option!=1}}class="hidden"{{/if}}>{{$lang.common_forms.field_captcha_hint}}</label>
					<div class="captcha-control {{if $smarty.post.payment_option!=1}}hidden{{/if}}">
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
						<input type="hidden" name="back_link" value="{{$lang.urls.payment_action}}"/>
						{{if $smarty.post.payment_option==1}}
							<input type="submit" class="submit" value="{{$lang.signup.btn_signup}}"/>
						{{/if}}
					</div>
					{{if $smarty.post.payment_option!=1}}
						<input type="submit" class="submit" value="{{$lang.signup.btn_signup}}"/>
					{{/if}}
				{{/if}}
			</div>
		</form>
	</div>
{{/if}}