{{if $smarty.get.action=='confirm'}}
	<div class="headline">
		<h2>{{$lang.email_links.title_confirm_signup}}</h2>
	</div>
	<div class="box message">
		{{if $activated==1}}
			{{$lang.email_links.message_confirm_signup_successful|replace:"%1%":$lang.project_name}}
		{{else}}
			{{$lang.email_links.message_confirm_error}}
		{{/if}}
	</div>
{{elseif $smarty.get.action=='confirm_restore_pass'}}
	<div class="headline">
		<h2>{{$lang.email_links.title_confirm_reset_password}}</h2>
	</div>
	<div class="box message">
		{{if $activated==1}}
			{{$lang.email_links.message_confirm_reset_password_successful}}
		{{else}}
			{{$lang.email_links.message_confirm_error}}
		{{/if}}
	</div>
{{/if}}