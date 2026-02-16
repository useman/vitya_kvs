{{if count($data)>0}}
	<div class="content"> 
		<div class="tags">
			<h3 class="tags__title">{{$lang.search.related_search_title_default}}</h3>
			{{foreach item="item" from=$data}}
				{{assign var="query" value=$item.query|replace:"-":"[dash]"|replace:"&":"%26"|replace:"?":"%3F"|replace:"/":"%2F"|replace:" ":"-"|replace:"[dash]":"--"}}
				<a class="tags__item" href="{{$lang.urls.search_query|replace:"%QUERY%":$query}}">
					{{$item.query}}
				</a>
			{{/foreach}}
		</div>
	</div>
{{/if}}