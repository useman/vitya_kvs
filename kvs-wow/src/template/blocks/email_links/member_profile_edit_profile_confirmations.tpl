{{if $smarty.get.action=='confirm_email'}}
	<div class="headline">
		<h2>{{$lang.email_links.title_confirm_change_email}}</h2>
	</div>
	<div class="box message">
		{{if $activated==1}}
			{{$lang.email_links.message_confirm_email_change_successful}}
		{{else}}
			{{$lang.email_links.message_confirm_error}}
		{{/if}}
	</div>
{{/if}}