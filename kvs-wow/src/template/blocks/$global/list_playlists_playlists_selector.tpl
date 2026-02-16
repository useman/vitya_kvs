<strong class="popup-title">{{$lang.select_playlist.title}}</strong>
<div class="popup-holder">
	<form data-create-playlist-url="{{$lang.urls.memberzone_create_playlist}}">
		<div class="generic-error hidden"></div>

		<div class="button-group">
			<div class="toggle-button inversed active" data-action="choose">
				<input id="playlist_id_0" type="radio" class="radio" name="playlist_id" value="0" checked/>
				<label for="playlist_id_0">{{$lang.select_playlist.label_new_playlist}}</label>
			</div>
			{{foreach item="item" from=$data}}
				<div class="row">
					<div class="toggle-button inversed" data-action="choose">
						<input id="playlist_id_{{$item.playlist_id}}" type="radio" class="radio" name="playlist_id" value="{{$item.playlist_id}}"/>
						<label for="playlist_id_{{$item.playlist_id}}">
							{{$item.title}}
							-
							{{if $item.is_private==1}}{{$lang.select_playlist.label_private}}{{else}}{{$lang.select_playlist.label_public}}{{/if}}
							-
							{{$lang.select_playlist.label_videos|count_format:"%1%":$item.total_videos}}
						</label>
					</div>
				</div>
			{{/foreach}}
		</div>

		<div>
			<div class="bottom">
				<input type="submit" class="submit" value="{{$lang.select_playlist.btn_select}}"/>
			</div>
		</div>
	</form>
</div>