{{*
	Developed by Kernel Team
	http://kernel-team.com
	Version: 1.0
*}}

<div id="left_menu">
	<h1>{{$lang.main_menu.plugins}}</h1>
	<ul>
		<li>
			{{if $smarty.request.plugin_id==''}}
				<span>{{$lang.plugins.submenu_plugins_home}}</span>
			{{else}}
				<a href="plugins.php">{{$lang.plugins.submenu_plugins_home}}</a>
			{{/if}}
		</li>
		{{foreach item=item from=$plugins|smarty:nodefaults}}
			<li>
				{{assign var="badge_id" value="plugins_`$item.id`"}}
				{{if $item.id==$smarty.request.plugin_id}}
					<span>{{$item.title}}{{if $smarty.session.admin_notifications.badges.$badge_id.count>0}} <em title="{{$smarty.session.admin_notifications.badges.$badge_id.title}}">{{$smarty.session.admin_notifications.badges.$badge_id.count}}</em>{{/if}}</span>
				{{else}}
					<a href="plugins.php?plugin_id={{$item.id}}">{{$item.title}}{{if $smarty.session.admin_notifications.badges.$badge_id.count>0}} <em title="{{$smarty.session.admin_notifications.badges.$badge_id.title}}">{{$smarty.session.admin_notifications.badges.$badge_id.count}}</em>{{/if}}</a>
				{{/if}}
			</li>
		{{/foreach}}
	</ul>
</div>