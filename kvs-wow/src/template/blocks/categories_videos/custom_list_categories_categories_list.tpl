{{if !$smarty.get.q}}
<div id="{{$block_uid}}">
	<div class="headline headline-categories">
		<h1>
			{{if $list_type=='groups'}}
				{{$group_info.title}}
			{{else}}
				{{$lang.categories.list_title_by_sorting[$sort_by]}}{{if $nav.page_now>1}}{{$lang.common_list.paginated_postfix|replace:"%1%":$nav.page_now}}{{/if}}
			{{/if}}
		</h1>
	</div>

	<div class="box">
		<div class="list-categories" id="{{$block_uid}}_items">
{{/if}}
			{{if count($data)>0}}
				{{assign var="ll" value=""}}
				{{assign var="new_holder" value="true"}}
				{{foreach name=data item="item" from=$data}}
					{{if $item.category_group_id>0}}
						{{assign var="letter" value=$item.title|mb_substr:0:1:"UTF-8"|mb_strtoupper:"UTF-8"}}
						{{if !in_array($letter,$lang.tags.alphabet_letters)}}
							{{assign var="letter" value="#"}}
						{{/if}}

						{{if $new_holder=='true'}}
							<div class="list-categories__row">
								<div class="list-categories__row--letter">{{$letter}}</div>
								<div class="list-categories__row--list">
							{{assign var="new_holder" value="false"}}
							{{assign var="ll" value=$letter}}
						{{/if}}

						{{if $letter!=$ll}}
							</div>
							</div>
							{{assign var="new_holder" value="true"}}
							<div class="list-categories__row">
								<div class="list-categories__row--letter">{{$letter}}</div>
								<div class="list-categories__row--list">
							{{assign var="new_holder" value="false"}}
							{{assign var="ll" value=$letter}}
						{{/if}}

						<a class="item" href="{{$lang.urls.videos_by_category|replace:"%DIR%":$item.dir|replace:"%ID%":$item.category_id}}" title="{{$item.title}}">
							{{if $item.category_group_id==$lang.shemale.category_group_id}}
								<svg class="icon icon-shemale"><use xlink:href="#icon-shemale"></use></svg>
							{{/if}}
							{{$item.title}}
						</a>

						{{if $smarty.foreach.data.last}}
							</div>
							</div>
						{{/if}}
					{{/if}}
				{{/foreach}}
			{{else}}
				<div class="empty-content">{{$lang.common_list.no_data}}</div>
			{{/if}}
{{if !$smarty.get.q}}
		</div>
	</div>
</div>
{{/if}}
