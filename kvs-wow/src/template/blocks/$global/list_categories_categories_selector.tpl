<div class="button-group">
	{{foreach item="item" from=$data}}
		<div class="item">
			<input id="category_{{$item.category_id}}" type="checkbox" class="checkbox" value="{{$item.category_id}}"/>
			<label for="category_{{$item.category_id}}">{{$item.title}}</label>
		</div>
	{{/foreach}}
</div>
<div class="filter">
	<input type="text" name="filter" placeholder="{{$lang.common_forms.field_filter_hint}}"/>
</div>