<div class="button-group">
	{{foreach item="item_group" from=$data}}
		{{if count($item_group.categories)>0}}
			<div class="group-title">{{$item_group.title}}</div>
			{{foreach item="item" from=$item_group.categories}}
				<div class="item">
					<input id="category_{{$item.category_id}}" type="checkbox" class="checkbox" value="{{$item.category_id}}"/>
					<label for="category_{{$item.category_id}}">{{$item.title}}</label>
				</div>
			{{/foreach}}
		{{/if}}
	{{/foreach}}
</div>
<div class="filter">
	<input type="text" name="filter" placeholder="{{$lang.common_forms.field_filter_hint}}"/>
</div>