{{if $smarty.get.action=='unblock'}}
	<div class="headline">
		<h2>{{$lang.email_links.title_confirm_unblock}}</h2>
	</div>
	<div class="box message">
		{{if $activated==1}}
			{{$lang.email_links.message_confirm_unblock_successful}}
		{{else}}
			{{$lang.email_links.message_confirm_error}}
		{{/if}}
	</div>
{{/if}}