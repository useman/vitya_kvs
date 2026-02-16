{{*
	Developed by Kernel Team
	http://kernel-team.com
	Version: 1.0
*}}

{{if is_array($list_messages)}}
	<div class="message">
	{{foreach item=item from=$list_messages|smarty:nodefaults}}
		<p>{{$item}}</p>
	{{/foreach}}
	</div>
{{/if}}

<form action="{{$page_name}}" method="post">
	<div class="err_list {{if !is_array($smarty.post.errors)}}hidden{{/if}}">
		<div class="err_header">{{if is_array($smarty.post.errors)}}{{$lang.validation.common_header}}{{/if}}</div>
		<div class="err_content">
			{{if is_array($smarty.post.errors)}}
				<ul>
				{{foreach name=data_err item=item_err from=$smarty.post.errors|smarty:nodefaults}}
					<li>{{$item_err}}</li>
				{{/foreach}}
				</ul>
			{{/if}}
		</div>
	</div>
	<div>
		<input type="hidden" name="plugin_id" value="{{$smarty.request.plugin_id}}"/>
		<input type="hidden" name="action" value="change_complete"/>
	</div>
	<table class="de">
		<colgroup>
			<col width="5%"/>
			<col width="95%"/>
		</colgroup>
		<tr>
			<td class="de_header" colspan="2"><div><a href="{{$page_name}}">{{$lang.plugins.submenu_plugins_home}}</a> / {{$lang.plugins.kvs_news.title}} &nbsp;[<a id="doc_expander" class="de_expand" href="javascript:stub()">{{$lang.plugins.plugin_divider_description}}</a>]</div></td>
		</tr>
		<tr class="doc_expander hidden">
			<td class="de_control" colspan="2">
				{{$lang.plugins.kvs_news.long_desc}}
			</td>
		</tr>
		{{foreach item="item" from=$smarty.post.news|smarty:nodefaults}}
			<tr>
				<td class="de_label">{{$item.post_date|date_format:$smarty.session.userdata.short_date_format}}</td>
				<td class="de_control">
					{{assign var="news_short_text_key" value="short_text_`$smarty.session.userdata.lang`"}}
					{{assign var="url_language" value="en"}}
					{{if $smarty.session.userdata.lang=='russian'}}
						{{assign var="url_language" value="ru"}}
					{{/if}}
					<a href="https://www.kernel-video-sharing.com/{{$url_language}}/news/{{$item.news_id}}/" rel="external">{{$item.$news_short_text_key}}</a>
				</td>
			</tr>
		{{/foreach}}
		<tr>
			<td class="de_label">{{$lang.plugins.kvs_news.field_last_exec}}:</td>
			<td class="de_control">
				{{if $smarty.post.last_exec_date=='0000-00-00 00:00:00'}}
					{{$lang.plugins.kvs_news.field_last_exec_none}}
				{{else}}
					{{$smarty.post.last_exec_date|date_format:$smarty.session.userdata.full_date_format}}
					(<a href="{{$page_name}}?plugin_id=kvs_news&amp;action=get_log" rel="external">{{$smarty.post.duration|default:0}} {{$lang.plugins.kvs_news.field_last_exec_seconds}}</a>)
				{{/if}}
			</td>
		</tr>
	</table>
</form>