<div class="button-group">
	{{foreach item="item" from=$data}}
		<div class="item">
			<input id="model_{{$item.model_id}}" type="checkbox" class="checkbox" value="{{$item.model_id}}"/>
			<label for="model_{{$item.model_id}}">{{$item.title}}</label>
		</div>
	{{/foreach}}
</div>
<div class="filter">
	<input type="text" name="filter" placeholder="{{$lang.common_forms.field_filter_hint}}"/>
</div>