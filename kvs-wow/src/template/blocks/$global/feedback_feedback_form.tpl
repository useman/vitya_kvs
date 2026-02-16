{{if $async_submit_successful=='true'}}
	<div class="success">{{$lang.feedback.success_message}}</div>
{{else}}
	<strong class="popup-title">{{$lang.feedback.title}}</strong>
	<div class="popup-holder">
		<form action="{{$lang.urls.feedback}}" data-form="ajax" method="post">
			<div class="generic-error hidden"></div>
			<div>
				<div class="row">
					<label for="support_message" class="field-label required">{{$lang.feedback.field_message}}</label>
					<textarea name="message" id="support_message" class="textarea" rows="3" placeholder="{{$lang.feedback.field_message_hint}}"></textarea>
					<div class="field-error down"></div>
				</div>

				<div class="row">
					<label for="support_email" class="field-label {{if $require_email=='1'}}required{{/if}}">{{$lang.feedback.field_email}}</label>
					<input type="text" name="email" id="support_email" class="textfield" placeholder="{{if $require_email=='1'}}{{$lang.feedback.field_email_hint_required}}{{else}}{{$lang.feedback.field_email_hint_optional}}{{/if}}"/>
					<div class="field-error down"></div>
				</div>

				{{if $use_custom1=='1'}}
					<div class="row">
						<label for="support_custom1" class="field-label required">{{$lang.feedback.field_custom1}}</label>
						<input type="text" name="custom1" id="support_custom1" class="textfield" placeholder="{{$lang.feedback.field_custom1_hint}}"/>
						<div class="field-error down"></div>
					</div>
				{{/if}}
				{{if $use_custom2=='1'}}
					<div class="row">
						<label for="support_custom2" class="field-label required">{{$lang.feedback.field_custom2}}</label>
						<input type="text" name="custom2" id="support_custom2" class="textfield" placeholder="{{$lang.feedback.field_custom2_hint}}"/>
						<div class="field-error down"></div>
					</div>
				{{/if}}
				{{if $use_custom3=='1'}}
					<div class="row">
						<label for="support_custom3" class="field-label required">{{$lang.feedback.field_custom3}}</label>
						<input type="text" name="custom3" id="support_custom3" class="textfield" placeholder="{{$lang.feedback.field_custom3_hint}}"/>
						<div class="field-error down"></div>
					</div>
				{{/if}}
				{{if $use_custom4=='1'}}
					<div class="row">
						<label for="support_custom4" class="field-label required">{{$lang.feedback.field_custom4}}</label>
						<input type="text" name="custom4" id="support_custom4" class="textfield" placeholder="{{$lang.feedback.field_custom4_hint}}"/>
						<div class="field-error down"></div>
					</div>
				{{/if}}
				{{if $use_custom5=='1'}}
					<div class="row">
						<label for="support_custom5" class="field-label required">{{$lang.feedback.field_custom5}}</label>
						<input type="text" name="custom5" id="support_custom5" class="textfield" placeholder="{{$lang.feedback.field_custom5_hint}}"/>
						<div class="field-error down"></div>
					</div>
				{{/if}}

				<div class="bottom">
					{{if $use_captcha=='1'}}
						<label>{{$lang.common_forms.field_captcha_hint}}</label>
						<div class="captcha-control">
							{{if $recaptcha_site_key!=''}}
								<div data-name="code">
									<div data-recaptcha-key="{{$recaptcha_site_key}}" data-recaptcha-theme="{{if $lang.theme.style=='metal'}}dark{{else}}light{{/if}}"></div>
									<div class="field-error down"></div>
								</div>
							{{else}}
								<div class="image">
									<img src="{{$lang.urls.captcha|replace:"%ID%":"feedback"}}?rand={{$smarty.now}}" alt="{{$lang.common_forms.field_captcha_image}}"/>
									<label for="support_code" class="field-label required">{{$lang.common_forms.field_captcha}}</label>
									<input type="text" name="code" id="support_code" class="textfield" autocomplete="off"/>
									<div class="field-error up"></div>
								</div>
							{{/if}}
							<input type="hidden" name="action" value="send"/>
							<input type="submit" class="submit" value="{{$lang.feedback.btn_send}}"/>
						</div>
					{{else}}
						<input type="hidden" name="action" value="send"/>
						<input type="submit" class="submit" value="{{$lang.feedback.btn_send}}"/>
					{{/if}}
				</div>
			</div>
		</form>
	</div>
{{/if}}