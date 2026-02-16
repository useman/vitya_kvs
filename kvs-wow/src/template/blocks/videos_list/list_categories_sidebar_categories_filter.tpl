<div class="sidebar category_ids" id="sidebar">
    <div class="headline"> 
        <h4><a href="{{$lang.urls.categories_videos}}">{{$lang.search_filtering.search_options_categories}}</a></h4>
    </div>
    <ul class="list" data-url="/videos_list.php?category_ids="> 
		{{foreach item="item" from=$data}}
			{{if $item.title!=''}}
				{{if true}}
					<li>
						<a href="{{$lang.urls.videos_by_category|replace:"%DIR%":$item.dir|replace:"%ID%":$item.category_id}}">
							{{$item.title}}
							<span class="rating">({{$item.total_videos}})</span> 
						</a>
					</li>
				{{else}}
					{{assign var="checked" value="false"}}
					{{if $storage.list_videos_common_videos_list.category_info.category_id==$item.category_id}}
						{{assign var="checked" value="true"}}
					{{/if}}
					{{foreach item="item2" from=$storage.list_videos_common_videos_list.categories_info}}
						{{if $item2.category_id==$item.category_id}}
							{{assign var="checked" value="true"}}
						{{/if}}
					{{/foreach}}
					<li>
						<label class="checkbox-wrapper js-filter-categories">
							<input class="checkbox" data-value="{{$item.category_id}}" type="checkbox"{{if $checked=='true'}} checked{{/if}}>
							<span class="checkmark"></span>
						</label>
						<a href="{{$lang.urls.videos_by_category|replace:"%DIR%":$item.dir|replace:"%ID%":$item.category_id}}">
							{{$item.title}}
							<span class="rating">({{$item.total_videos}})</span> 
						</a>
					</li>
				{{/if}}
			{{/if}}
		{{/foreach}}
    </ul>
</div>