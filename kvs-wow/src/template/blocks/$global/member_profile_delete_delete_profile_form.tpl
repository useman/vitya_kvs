{{if $async_submit_successful=='true'}}
	<div class="success">
		{{$lang.delete_profile.success_message_submitted_request}}
	</div>
{{else}}
	<strong class="popup-title">{{$lang.delete_profile.title}}</strong>
	<div class="popup-holder">
		<form action="{{$lang.urls.delete_profile}}" data-form="ajax" method="post">
			<div class="generic-error hidden"></div>
			<div>
				<div class="row">
					<label for="delete_profile_reason" class="field-label {{if $require_reason==1}}required{{/if}}">{{$lang.delete_profile.field_reason}}</label>
					<textarea name="reason" id="delete_profile_reason" class="textarea" rows="4" placeholder="{{$lang.delete_profile.field_reason_hint}}"></textarea>
					<div class="field-error down"></div>
				</div>

				<div class="bottom">
					<input type="hidden" name="action" value="delete_profile"/>
					<input type="hidden" name="confirm_delete" value="1"/>
					<input type="submit" class="submit" value="{{$lang.delete_profile.btn_request}}"/>
				</div>
			</div>
		</form>
	</div>
{{/if}}