<div class="headline">
	<h1>{{$lang.tags.list_title}}</h1>

	{{if $lang.enable_albums=='true'}}
		<div class="sort">
			<span class="icon type-video"></span>
			<strong>{{$lang.tags.list_switch_videos}}</strong>
			<ul>
				<li><a href="{{$lang.urls.tags_albums}}">{{$lang.tags.list_switch_albums}}</a></li>
			</ul>
		</div>
	{{/if}}
</div>
<div class="box">
	<div class="list-tags">
		<div class="margin-fix">
			{{if count($data)>0}}
				{{assign var="columns_count" value=5}}
				{{assign var="heading_proportion" value=3}}

				{{assign var="ll" value=""}}
				{{assign var="ls" value=$lang.tags.alphabet_letters}}
				{{assign var="c1" value=$data|@count}}
				{{assign var="c2" value=$ls|@count}}
				{{assign var="hp" value=$heading_proportion}}
				{{assign var="cnt" value=$c1+$c2*$hp+$columns_count*$hp}}
				{{assign var="step" value=$cnt/$columns_count}}
				{{assign var="step" value=$step|floor}}
				{{assign var="ncnt" value=$step}}
				{{assign var="ccnt" value=1}}
				{{assign var="slst" value="true"}}
				{{foreach item="item" from=$data}}
					{{assign var="letter" value=$item.tag|mb_substr:0:1:"UTF-8"|mb_strtoupper:"UTF-8"}}
					{{if !in_array($letter,$lang.tags.alphabet_letters)}}
						{{assign var="letter" value="#"}}
					{{/if}}

					{{if $slst=='true'}}
						<ul class="item">
						{{if $letter==$ll}}
							<li><strong class="title">{{$letter}}</strong></li>
							{{assign var="ccnt" value=$ccnt+$hp}}
						{{/if}}
						{{assign var="slst" value="false"}}
					{{/if}}

					{{if $letter!=$ll}}
						{{assign var="ccnt" value=$ccnt+$hp}}
						{{if $ccnt>=$ncnt}}
							</ul>
							{{assign var="ccnt" value=$ncnt+$hp+1}}
							{{assign var="ncnt" value=$ncnt+$step}}
							<ul class="item">
						{{/if}}
						{{assign var="ll" value=$letter}}
						<li><strong class="title">{{$letter}}</strong></li>
					{{/if}}

					<li>
						<a href="{{$lang.urls.videos_by_tag|replace:"%DIR%":$item.tag_dir|replace:"%ID%":$item.tag_id}}">{{$item.tag}}</a>
					</li>
					{{assign var="ccnt" value=$ccnt+1}}
					{{if $ccnt>$ncnt}}
						</ul>
						{{assign var="ncnt" value=$ncnt+$step}}
						{{assign var="slst" value="true"}}
					{{/if}}
				{{/foreach}}
			{{else}}
				<div class="empty-content">{{$lang.common_list.no_data}}</div>
			{{/if}}
		</div>
	</div>
</div>