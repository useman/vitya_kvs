<div class="list-comments {{if count($data)==0}}hidden{{/if}}">
	<div id="{{$block_uid}}">
		<div class="margin-fix" id="{{$block_uid}}_items">
			{{foreach item="item" from=$data}}
				{{assign var="comment_rating" value=$item.likes-$item.dislikes}}
				<div class="item {{if $comment_rating<0}}dim-comment{{/if}}" data-comment-id="{{$item.comment_id}}">
					<div class="image">
						{{if $item.status_id==4}}
							<span class="no-thumb">{{$lang.memberzone.no_avatar}}</span>
						{{else}}
							{{if $lang.enable_profiles=='true'}}
								<a href="{{$lang.urls.memberzone_profile|replace:"%ID%":$item.user_id|replace:"%LOGIN%":$item.username}}" title="{{$item.display_name}}">
									{{if $item.avatar_url!=''}}
										<img src="{{$item.avatar_url}}" alt="{{$item.display_name}}"/>
									{{else}}
										<span class="no-thumb {{if $item.gender_id==1}}male{{elseif $item.gender_id==2}}female{{elseif $item.gender_id==3}}couple{{elseif $item.gender_id==4}}trans{{/if}}">{{$lang.memberzone.no_avatar}}</span>
									{{/if}}
								</a>
							{{else}}
								{{if $item.avatar_url!=''}}
									<img src="{{$item.avatar_url}}" alt="{{$item.display_name}}"/>
								{{else}}
									<span class="no-thumb {{if $item.gender_id==1}}male{{elseif $item.gender_id==2}}female{{elseif $item.gender_id==3}}couple{{elseif $item.gender_id==4}}trans{{/if}}">{{$lang.memberzone.no_avatar}}</span>
								{{/if}}
							{{/if}}
						{{/if}}
					</div>

					<div class="text">
						<span class="comment-options">
							<span class="comment-rating {{if $comment_rating>0}}positive{{elseif $comment_rating<0}}negative{{/if}}">{{$comment_rating}}</span>
							<a class="comment-like" href="#like">+1</a>
							<a class="comment-dislike" href="#dislike">-1</a>
							{{if $allow_editing==1 && $smarty.session.user_id==$item.user_id}}
								<a class="comment-edit" href="#comment_edit">{{$lang.comments.action_edit}}</a>
							{{/if}}
						</span>
						<span class="comment-info">
							{{if $item.status_id==4 || $lang.enable_profiles!='true'}}
								<span class="username">{{$item.display_name|default:$lang.comments.label_anonymous_user}}</span>
							{{else}}
								<a class="username" href="{{$lang.urls.memberzone_profile|replace:"%ID%":$item.user_id|replace:"%LOGIN%":$item.username}}">{{$item.display_name}}</a>
							{{/if}}
							{{$item.added_date|date_format:$lang.global.date_format}}
						</span>
						<p class="comment-text">
							{{if $item.comment!=''}}
								&laquo;<span class="original-text">{{if $lang.enable_smileys=='true'}}{{$item.comment|bbcode|replace:"\n":"<br>"}}{{else}}{{$item.comment|replace:"\n":"<br>"}}{{/if}}</span>&raquo;
							{{else}}
								{{$lang.comments.label_comment_deleted}}
							{{/if}}
						</p>
					</div>
				</div>
			{{/foreach}}
		</div>

		{{assign var="pagination_use_load_more" value="true"}}
		{{assign var="pagination_no_links" value="more"}}
		{{include file="include_pagination_block_common.tpl"}}
	</div>
</div>