{{if $data.content_source_as_string!=''}}
	{{assign var="title1" value="`$data.content_source_as_string` - "}}
{{/if}}
{{if count($data.models)>0}}
	{{assign var="title2" value=""}}
	{{foreach item="item" from=$data.models name="data2"}}
		{{if !$smarty.foreach.data.last}}
			{{assign var="title2" value="`$title2``$item.title`, "}}
		{{else}}
			{{assign var="title2" value="`$title2``$item.title` - "}}
		{{/if}}
	{{/foreach}}
{{/if}}
{{assign var="title" value="`$title1``$title2``$data.title`"}}

{{if count($data.tags)>0 && false}}
	<div class="tags-related tags-related--player">
		{{foreach item="item" from=$data.tags}}
			<a class="tags__item" {{if $lang.enable_tags=='true'}}href="{{$lang.urls.videos_by_tag|replace:"%DIR%":$item.tag_dir|replace:"%ID%":$item.tag_id}}"{{/if}}>{{$item.tag}}</a>
		{{/foreach}}
	</div>
{{/if}}
{{assign var="skip_time" value="30"}}

{{if $lang.enable_spots=='true'}}
	{{insert name="getAdv" place_id="player_popup"}}
{{/if}}

<div class="headline video-headline head-desc">
    <h1>{{$title}}</h1>
</div>

<div class="block-video %theatre_video%">
	{{if $lang.enable_spots=='true'}}
		<div class="sponsor top_player_sponsor">
			{{insert name="getAdv" place_id="spot_view_page_top_default"}}
<!--DO_NOT_REMOVE_AD_PLACE_ABOVEPLAYER-->
			<div class="text">
				<span>{{$lang.advertisement.text_after_player}}</span>
			</div>
		</div>
	{{/if}}
	<div class="video-holder">
		<div class="player">

			<div class="player-holder">
				<div class="player-wrap">
					<div class="player-wrap__wrap" data-time="0" style="padding-bottom: %padding%;">

							<button class="jw-reset jw-related-toggle-button js-related-toggle-button">
								<svg style="width:24px;height:24px" viewBox="0 0 24 24">
									<path fill="currentColor" d="M4,6H2V20A2,2 0 0,0 4,22H18V20H4V6M20,2H8A2,2 0 0,0 6,4V16A2,2 0 0,0 8,18H20A2,2 0 0,0 22,16V4A2,2 0 0,0 20,2M12,14.5V5.5L18,10L12,14.5Z"></path>
								</svg>
							</button>

						<video id='video-{{$smarty.now}}' class='video-js' playsinline controls preload='none' poster='https://img{{$lang.content_server[$data.server_group_id]}}.{{$config.project_name}}/{{$data.video_id|get_dir_by_id}}/{{$data.video_id}}/medium@2x/1.jpg' data-setup='{}'>
							{{assign var="480m" value="_480m.mp4"}}
							{{assign var="720m" value="_720m.mp4"}}
							{{assign var="1080m" value="_1080m.mp4"}}
							{{assign var="2160m" value="_2160m.mp4"}}
							{{assign var="selected" value="false"}}
							{{if $data.formats[$2160m].file_url!=''}}
								<source src='{{$data.formats[$2160m].file_url}}' type='video/mp4' label="2160p">
								{{assign var="selected" value="true"}}
							{{/if}}
							{{if $data.formats[$1080m].file_url!=''}}
								<source src='{{$data.formats[$1080m].file_url}}' type='video/mp4' label="1080p">
								{{assign var="selected" value="true"}}
							{{/if}}
							{{if $data.formats[$720m].file_url!=''}}
								<source src='{{$data.formats[$720m].file_url}}' type='video/mp4' label="720p" selected="true">
								{{assign var="selected" value="true"}}
							{{/if}}
							{{if $data.formats[$480m].file_url!=''}}
								<source src='{{$data.formats[$480m].file_url}}' type='video/mp4' label="480p">
								{{assign var="selected" value="true"}}
							{{/if}}

							{{* {{if $flashvars.video_url}}<source src='{{$flashvars.video_url}}' type='video/mp4' label="{{if $flashvars.video_url_text=='4k'}}2160p{{else}}{{$flashvars.video_url_text}}{{/if}}" selected="true">{{/if}}
							{{if $flashvars.video_alt_url3}}<source src='{{$flashvars.video_alt_url3}}' type='video/mp4' label="{{if $flashvars.video_alt_url3_text=='4k'}}2160p{{else}}{{$flashvars.video_alt_url3_text}}{{/if}}">{{/if}}
							{{if $flashvars.video_alt_url2}}<source src='{{$flashvars.video_alt_url2}}' type='video/mp4' label="{{if $flashvars.video_alt_url2_text=='4k'}}2160p{{else}}{{$flashvars.video_alt_url2_text}}{{/if}}">{{/if}}
							{{if $flashvars.video_alt_url}}<source src='{{$flashvars.video_alt_url}}' type='video/mp4' label="{{if $flashvars.video_alt_url_text=='4k'}}2160p{{else}}{{$flashvars.video_alt_url_text}}{{/if}}" {{if !$flashvars.video_url}}selected="true"{{/if}}>{{/if}} *}}
							{{* {{if $flashvars.video_url}}<source src='https://vcdn18.porngo.com/videos/1448000/1448052/1448052_720m.mp4' type='video/mp4' label="{{$flashvars.video_url_text}}" selected="true">{{/if}} *}}
							<p class='vjs-no-js'>
								To view this video please enable JavaScript, and consider upgrading to a web browser that
								<a href='https://videojs.com/html5-video-support/' target='_blank'>supports HTML5 video</a>
							</p>
						</video>

						{{assign var="4k" value="false"}}
						{{foreach item=item3 from=$data.categories}}
							{{if $item3.category_id==41}}
								{{assign var="4k" value="true"}}
							{{/if}}
						{{/foreach}}

						<script>
							function readCookieDelit(name) {
								var name_cook = name + "=";
								var spl = document.cookie.split(';');
								for(var i=0; i<spl.length; i++) {
									var c = spl[i];
									while (c.charAt(0)==' ') c = c.substring(1, c.length);
									if(c.indexOf(name_cook) == 0) return c.substring(name_cook.length, c.length);
								}
								return null;
							}


							const qualities = {};
							var metaCountry = document.querySelector('#user-country');

							function startPlayer() {
								var kt_rt_videoQuality = readCookieDelit('kt_rt_videoQuality_{{$data.video_id}}');
								var kt_rt_videoTime = readCookieDelit('kt_rt_videoTime_{{$data.video_id}}');

								localStorage.setItem('videoTimeCorrect', 'false');
								if (kt_rt_videoQuality!==null) {
									var videoElement = document.getElementById('video-{{$smarty.now}}');
									var sourceElements = videoElement.querySelectorAll('source');
									sourceElements.forEach(function(source) {
										source.removeAttribute('selected');
										if (source.getAttribute('label') === kt_rt_videoQuality) {
											source.setAttribute('selected', 'true');
										}
									});
								}



								window.onload = function(e){
									if(metaCountry && metaCountry.content === 'IN') {
										const videoSources = document.querySelectorAll('video source');
										// qualities.parent = videoSources.parentElement;

										document.querySelectorAll('video source').forEach(el => {
											let label = el.getAttribute('label');
											qualities[label] = {el: el, selected: el.getAttribute('selected') ? true : false};
										});

										if(qualities.hasOwnProperty('480p')) {

											Object.values(qualities).map(el => {
												el.el.removeAttribute('selected');
											});

											let element = qualities['480p'];
											let autoQualty = element.el.cloneNode();
											autoQualty.src = autoQualty.src + '?v=auto';
											autoQualty.setAttribute('label', 'auto (480p)');
											autoQualty.setAttribute('selected', 'true');
											element.el.parentElement.appendChild(autoQualty);
											qualities.auto = {el: autoQualty, selected: true};
										}

										videojs.getPlayer("video-{{$smarty.now}}") && videojs.getPlayer("video-{{$smarty.now}}").src(Object.values(qualities).map((el) => {
											return {
												src: el.el.src,
												label: el.el.getAttribute('label'),
												type: 'video/mp4',
												selected: el.el.getAttribute('selected')
											};
										}));

										console.log('Add quality');
									}


									console.log('onload');
									function QualitySelectorLabel() {
										$('.vjs-menu-item').each(function() {
											var text = $(this).find('.vjs-menu-item-text').text();
											$(this).addClass('q_' + text);
											var main_label = 'normal';
											if ($(this).hasClass('vjs-selected') && $(this).hasClass('q_2160p')) {
												var main_label = 'q_2160p';
											} else if ($(this).hasClass('vjs-selected') && ($(this).hasClass('q_1080p') || $(this).hasClass('q_720p'))) {
												var main_label = 'q_HD';
											}
											$('.vjs-quality-selector .vjs-menu-button').addClass(main_label);
											if ($(this).hasClass('vjs-selected')) {
												var date = new Date(new Date().getTime() + 60 * 60 * 1000);
												document.cookie = "kt_rt_videoQuality_{{$data.video_id}}="+text+"; path=/; expires=" + date.toUTCString();
											}
										});
									}

									const player = videojs("video-{{$smarty.now}}", {
										controlBar: {
											volumePanel: {
												vertical: true,
												inline: false
											}
										}
									}, function() {
										var timeout;
										timeout = setInterval(function () {
											$('.vjs-duration-display').html('{{$data.duration_array.text}}');
											setTimeout(function() {
												clearInterval(timeout2);
											}, 2500);
										}, 1);
										{{if $4k=="true"}}
											var $html = '<div class="k4 js-4k-quality"><span class="icon"><svg class="icon icon-4k"><use xlink:href="#icon-4k"></use></svg></span></div>';
											$('.vjs-control-bar').append($html);
										{{/if}}
										{{if $config.device!='desktop'}}
											var $control_player = '<div class="control_player"><a href="#" class="skip js-rewind" data-rewid="left"><svg class="icon spinner-left"><use xlink:href="#icon-spinner-left"></use></svg><span class="time">{{$skip_time}}</span></a><a href="#" class="skip js-paused1" data-rewid="left"><svg class="icon spinner-left"><use xlink:href="#icon-spinner-left"></use></svg><span class="time">{{$skip_time}}</span></a><a href="#" class="skip js-rewind" data-rewid="right"><svg class="icon spinner-right"><use xlink:href="#icon-spinner-right"></use></svg><span class="time">{{$skip_time}}</span></a></div>';
											$('.video-js').append($control_player);
										{{else}}
											var $html1 = '<div class="theatre js-theatre"><span class="icon"><svg version="1.1" xmlns="http://www.w3.org/2000/svg" width="39" height="32" viewBox="0 0 39 32"><path d="M37.644 1.155c-0.825-0.825-1.65-1.155-2.804-1.155h-30.68c-1.155 0-1.979 0.33-2.804 1.155s-1.155 1.65-1.155 2.804v24.082c0 1.155 0.33 1.979 1.155 2.804s1.649 1.155 2.804 1.155h30.68c0.99 0 1.979-0.33 2.804-1.155s1.155-1.649 1.155-2.804v-24.082c0-1.155-0.33-1.979-1.155-2.804zM25.108 28.701h-21.608v-16.825h21.608c0 0 0 16.825 0 16.825zM35.5 28.701h-7.258v-17.485c0-0.66-0.33-1.32-0.825-1.979-0.495-0.495-1.155-0.825-1.979-0.825h-21.938v-5.113h32c0 0 0 25.402 0 25.402z"></path></svg></span></div>';
											$('.vjs-control-bar').append($html1);
										{{/if}}

										var $Quality = '<svg class="icon icon-4k"><use xlink:href="#icon-4k"></use></svg><svg class="icon icon-hd"><use xlink:href="#icon-hd"></use></svg>';
										$('.vjs-quality-selector .vjs-menu-button').append($Quality);

										setTimeout(function () {
											QualitySelectorLabel();
											var sourceElement = $('source[selected="true"]');
											var labelValue = sourceElement.attr('label');
											if(metaCountry.content === 'IN') {
												labelValue = 'auto';
											}
											$('body').find('.vjs-menu-content .q_' + labelValue).addClass('vjs-selected');
											$('body').find('.vjs-menu-content .q_' + labelValue).click();
										}, 10);
									});

									function formatTime(seconds) {
										const minutes = Math.floor(seconds / 60);
										const remainingSeconds = Math.floor(seconds % 60);
										const formattedMinutes = String(minutes).padStart(2, '');
										const formattedSeconds = String(remainingSeconds).padStart(2, '0');
										return `${formattedMinutes}:${formattedSeconds}`;
									}

									var interval;
									interval = setInterval(function () {
										if (!$('body').hasClass('no-touch')) {
											if (!$('.video-js').hasClass('vjs-scrubbing')) {
												$('.vjs-thumbnail-holder').css('left','-1000px');
											}
										}
									}, 1000);

									player.on('keydown', function (event) {
										if (event.which === 37) {
											player.currentTime(player.currentTime() - {{$skip_time}});
											var formattedTime = formatTime(player.currentTime() - {{$skip_time}});
											$('.vjs-current-time-display').html(formattedTime)
										} else if (event.which === 39) {
											player.currentTime(player.currentTime() + {{$skip_time}});
											var formattedTime = formatTime(player.currentTime() - {{$skip_time}});
											$('.vjs-current-time-display').html(formattedTime)
										}
									});
									player.controlBar.addChild('QualitySelector');
									player.options().inactivityTimeout = 5000;
									var date = new Date(new Date().getTime() + 60 * 60 * 1000);

									player.on('timeupdate', function() {
										var currentTime = player.currentTime();
										if (currentTime>0) {
											if (kt_rt_videoTime!==null && localStorage.getItem('videoTimeCorrect')!='true') {
												localStorage.setItem('videoTimeCorrect', 'true');
												player.currentTime(+kt_rt_videoTime);
											}
										}
										currentTime = Math.round(currentTime);
										$('.player-wrap__wrap').attr('data-time',currentTime)
										if (currentTime>0) {
											document.cookie = "kt_rt_videoTime_{{$data.video_id}}="+currentTime+"; path=/; expires=" + date.toUTCString();
											$('body').find('.vjs-tech').attr('poster','');
										}
									});

									player.persistvolume({
										namespace: "Virality-Is-Reality"
									});

									var date1 = new Date(new Date().getTime() + 5 * 60 * 1000);
									player.on('play', function() {
										var kt_rt_popunder_player1 = readCookieDelit('kt_rt_popunder_player');
										if (kt_rt_popunder_player1!='false') {
											console.log(kt_rt_popunder_player1);
											document.cookie = "kt_rt_popunder_player=true; path=/; expires=" + date1.toUTCString();
										}
										$('.player-wrap__wrap').addClass('play');
									});

									function initShowBaner() {
										var kt_rt_popunder_player = readCookieDelit('kt_rt_popunder_player');
										if (kt_rt_popunder_player=='true') {
											$('.player-wrap__wrap').append('<div class="open_block js-open-block"></div>');
											interval = setInterval(function () {
												if ($('.asg-vjs-overlay').length > 0) {
													$('.asg-vjs-overlay').addClass('hidden_vast');
													setTimeout(function () {
														clearInterval(interval);
													}, 1000);
												}
											}, 10);

											if ($('.asg-vjs-overlay').length == 0) {
												setTimeout(function () {
													$('.js-open-block').remove();
												}, 1500);
											}
										}

										$('body').on('click', '.js-open-block', function(){
											if ($('.asg-vjs-overlay').length > 0) {
												$('.asg-vjs-overlay').removeClass('hidden_vast');
												var date = new Date(new Date().getTime() + 5 * 60 * 1000);
												document.cookie = "kt_rt_popunder_player=false; path=/; expires=" + date.toUTCString();
												if ($('#download-modal').hasClass('open')) {
													$('.open_block').hide();
													$('#download-modal').removeClass('open');
													$('.asg-container').click()
												} else {
													$('#download-modal').addClass('open');
												}
											} else {
												$('.js-open-block').remove();
												player.play();
											}
											return false;
										});
									}
									initShowBaner();
									$('.close_play').html('{{$lang.btn.close_play}}  >>');

									{{assign var="dir_by_id" value=$data.video_id|get_dir_by_id}}
									var url = "https://img{{$lang.content_server[$data.server_group_id]}}.{{$config.project_name}}/{{$data.video_id|get_dir_by_id}}/{{$data.video_id}}/player/";
									{{strip}}
									player.thumbnails({
										0: {
											src: 'https://img{{$lang.content_server[$data.server_group_id]}}.{{$config.project_name}}/{{$data.video_id|get_dir_by_id}}/{{$data.video_id}}/player/1.jpg'
										},
										{{assign var="interval" value="`$data.duration/100`"}}
										{{assign var="interval" value=$interval|intval}}
										{{section start=1 loop=101 name=pages}}
											{{assign var="index" value=$smarty.section.pages.index}}
											{{assign var="time" value=$index*$interval}}
											{{* {{assign var="time" value=$time|round}} *}}
											{{assign var="url" value="https://img`$lang.content_server[$data.server_group_id]`.`$config.project_name`/`$dir_by_id`/`$data.video_id`/player/`$smarty.section.pages.index`.jpg"}}
											{{if $time>0}}{{$time}}{{else}}0{{/if}}: {
												src: '{{$url}}'
											}{{if $smarty.section.pages.index!=101}},{{/if}}
										{{/section}}
									});
									{{/strip}}


									$(window).on('popstate', function (e) {
										videojs('video-{{$smarty.now}}').dispose();
									});

									var timeout1;
									var timeout2;

									$(document).on('click', '.js-paused1', function () {
										player.pause();
										return false;
									})

									$(document).on('click', '.js-rewind', function () {
										clearTimeout(timeout1);
										clearTimeout(timeout2);
										var $time = {{$skip_time}};
										var $time_player = +$('.player-wrap__wrap').attr('data-time');
										var $this = $(this);
										var $second = +$this.find('.time').text();
										var $rewid = $this.attr('data-rewid');
										if ($this.hasClass('active')) {
											$second = $this.find('.time').text();
											$second = +$second + $time;
										}
										$('body').find('.js-rewind .time').html($time);
										$this.find('.time').html($second);
										$this.addClass('active');
										if ($rewid=='left') {
											$time_player = $time_player - $time;
											$('.player-wrap__wrap').attr('data-time', $time_player)
											player.currentTime($time_player);
										} else {
											$time_player = $time_player + $time;
											$('.player-wrap__wrap').attr('data-time', $time_player)
											player.currentTime($time_player);
										}

										timeout1 = setTimeout(function () {
											$this.find('.time').html($time);
										}, 700);

										timeout2 = setTimeout(function () {
											$('.js-paused').css('opacity', '1');
										}, 500);

										return false;
									})
									$(document).on('click', '.control_player', function () {
										if ($('.video-js').hasClass('vjs-user-active')) {
										console.log(2)
											$('.video-js').addClass('vjs-user-inactive');
											$('.video-js').removeClass('vjs-user-active');
										}
									})

									$(document).on('click', '.js-theatre', function () {
										var date = new Date(new Date().getTime() + 365 * 24 * 60 * 60 * 1000);
										var $padding = $('.player-wrap').height() * 1.1 + 'px';
										$('.player-wrap__wrap').css('padding-bottom', $padding);
										if ($('.block-video').hasClass('theatre_video')) {
											$('.block-video').removeClass('theatre_video');
											$('.player-wrap__wrap').css('padding-bottom','');
											document.cookie = "kt_rt_theatre_video=false; path=/; expires=" + date.toUTCString();
											document.cookie = "kt_rt_padding=false; path=/; expires=" + date.toUTCString();
										} else {
											$('.block-video').addClass('theatre_video');
											document.cookie = "kt_rt_theatre_video=theatre_video; path=/; expires=" + date.toUTCString();
											document.cookie = "kt_rt_padding=" + $padding + "; path=/; expires=" + date.toUTCString();
										}
									})

									$(document).on('click touchend', '.vjs-menu-item', function () {
										$('.vjs-quality-selector .vjs-menu-button').removeClass('q_2160p').removeClass('q_HD').removeClass('normal');
										var interval;
										interval = setInterval(function () {
											QualitySelectorLabel();
											setTimeout(function () {
												clearInterval(interval);
											}, 1000);
										}, 10);
									})
									$(document).on('click touchend', '.list-videos a', function () {
										player.pause();
									});

									$(document).on('click', '.js-4k-quality', function () {
										$('.vjs-quality-selector .vjs-menu-content .vjs-menu-item').eq(0).click();
									});
								}
							}

							startPlayer();

						</script>
					</div>
				</div>
			</div>
		</div>
		<div class="video-info">
			<div class="info-holder">
				<div class="info-buttons">
				    <div class="item">
                        <span>{{$lang.videos.video_details_label_post_date}}:</span>
                        <span>{{$data.post_date|date_format:$lang.global.date_format}}</span>
                    </div>
					<div class="rating-container voters" data-success="{{$lang.videos.video_details_rating_message_success}}" data-error="{{$lang.videos.video_details_rating_message_error}}">
						{{assign var="object_rating" value="`$data.rating/5*100`"}}
						{{if $object_rating>100}}{{assign var="object_rating" value="100"}}{{/if}}

						{{assign var="rating_votes" value=$data.rating_amount}}
						{{if $data.rating==0 && $rating_votes==1}}{{assign var="rating_votes" value=0}}{{/if}}
						{{assign var="likes" value=0}}
						{{assign var="dislikes" value=0}}
						{{if $data.rating>0}}
							{{assign var="likes" value=$data.rating*$data.rating_amount/5|replace:",":"."|round}}
							{{assign var="dislikes" value=$data.rating_amount-$likes}}
						{{/if}}

						<div class="vote-wrapper">
						    <span class="rate-views"></span>
						    <span class="count">{{$data.video_viewed|traffic_format}}</span>
						</div>
						<div class="vote-wrapper">
							<a href="#like" class="rate-like" title="{{$lang.videos.video_details_rate_like}}" data-video-id="{{$data.video_id}}" data-vote="5">{{$lang.videos.video_details_rate_like}}</a>
							<span class="count">{{$likes}}</span>
						</div>
						<div class="vote-wrapper">
							<a href="#dislike" class="rate-dislike" title="{{$lang.videos.video_details_rate_dislike}}" data-video-id="{{$data.video_id}}" data-vote="0">{{$lang.videos.video_details_rate_dislike}}</a>
							<span class="count">{{$dislikes}}</span>
						</div>
					</div>
				</div>
				{{if $lang.enable_spots=='true'}}
					<div class="sponsor">
<!--DO_NOT_REMOVE_AD_PLACE_UNDERPLAYER-->
						{{*insert name="getAdv" place_id="spot_view_page_bottom_default"*}}
						<div class="text">
							<span>{{$lang.advertisement.text_after_player}}</span>
						</div>
					</div>
				{{/if}}
				<div id="tab_video_info" class="tab-content">
					<div class="block-details">
						<div class="info">
							<div class="item head-mob">
								<div class="headline video-headline">
									<h1>{{$title}}</h1>
								</div>
							</div>
							{{if $data.content_source.content_source_id>0}}
								<div class="item">
									<span>{{$lang.videos.video_details_label_sponsor}}:</span>
									{{if $lang.enable_sponsors=='true'}}
										<a class="btn_sponsor" href="{{$lang.urls.videos_by_sponsor|replace:"%DIR%":$data.content_source.dir|replace:"%ID%":$data.content_source.content_source_id}}">{{$data.content_source.title}}</a>
									{{else}}
										<a class="btn_sponsor" href="{{$lang.urls.out_sponsor|replace:"%DIR%":$data.content_source.dir|replace:"%ID%":$data.content_source.content_source_id}}" target="_blank">{{$data.content_source.title}}</a>
									{{/if}}
								</div>
							{{/if}}
							{{if $data.content_source_group.content_source_group_id>0}}
								<div class="item">
									<span>{{$lang.videos.video_details_label_sponsor_groups}}:</span>
									<a class="btn_sponsor_group" href="{{$lang.urls.videos_by_sponsor_groups|replace:"%DIR%":$data.content_source_group.dir|replace:"%ID%":$data.content_source_group.content_source_group_id}}">{{$data.content_source_group.title}}</a>
								</div>
							{{/if}}
							{{if $lang.enable_channels=='true' && $data.dvd.dvd_id>0}}
								<div class="item">
									<span>{{$lang.videos.video_details_label_channel}}:</span>
									<a class="btn_channel" href="{{$lang.urls.videos_by_channel|replace:"%DIR%":$data.dvd.dir|replace:"%ID%":$data.dvd.dvd_id}}">{{$data.dvd.title}}</a>
								</div>
							{{/if}}
							{{if count($data.models)>0}}
								<div class="item">
									<span>{{$lang.videos.video_details_label_models}}:</span>
									{{foreach item="item" from=$data.models}}
										<a class="btn_model" {{if $lang.enable_models=='true'}}href="{{$lang.urls.videos_by_model|replace:"%DIR%":$item.dir|replace:"%ID%":$item.model_id}}"{{/if}}>
										    {{$item.title}}
										    {{if $item.gender_id==0 || $item.gender_id==1}}
                                                <span class="icon-model-gender">
                                                    {{if $item.gender_id==0}}
                                                        <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" fill="currentColor" viewBox="0 0 256 256"><path d="M208,96a80,80,0,1,0-88,79.6V200H88a8,8,0,0,0,0,16h32v24a8,8,0,0,0,16,0V216h32a8,8,0,0,0,0-16H136V175.6A80.11,80.11,0,0,0,208,96ZM64,96a64,64,0,1,1,64,64A64.07,64.07,0,0,1,64,96Z"></path></svg>
                                                    {{else}}
                                                        <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" fill="currentColor" viewBox="0 0 256 256"><path d="M216,32H168a8,8,0,0,0,0,16h28.69L154.62,90.07a80,80,0,1,0,11.31,11.31L208,59.32V88a8,8,0,0,0,16,0V40A8,8,0,0,0,216,32ZM149.24,197.29a64,64,0,1,1,0-90.53A64.1,64.1,0,0,1,149.24,197.29Z"></path></svg>
                                                    {{/if}}
                                                </span>
										    {{/if}}
										</a>
									{{/foreach}}
								</div>
							{{/if}}
							{{if count($data.categories)>0}}
								<div class="hidden_tags">
									<div class="item">
										<span>{{$lang.videos.video_details_label_categories}}:</span>
										{{foreach item="item" from=$data.categories}}
											{{if $item.category_group_id>0}}
												<a class="btn_tag" class="link" {{if $lang.enable_categories=='true'}}href="{{$lang.urls.videos_by_category|replace:"%DIR%":$item.dir|replace:"%ID%":$item.category_id}}"{{/if}}>{{$item.title}}</a>
											{{/if}}
										{{/foreach}}
										<a href="#" class="open js-show-tags video-categories">More Categories +</a>
									</div>
								</div>
							{{/if}}
							{{* <div class="item">
								<span>{{$lang.videos.video_details_label_added_date}}: <em>{{$data.post_date|date_format:$lang.global.date_format}}</em></span>
							</div>
							<div class="item">
								<span>{{$lang.videos.video_details_label_added_by}}: <em>{{$data.user.display_name}}</em></span>
							</div> *}}
						</div>
					</div>
				</div>
				<div id="tab_share" class="tab-content hidden">
					<div class="block-share">
						<form>
							<div class="row">
								<label for="share_link" class="field-label">{{$lang.videos.video_details_field_link}}</label>
								<input type="text" id="share_link" class="textfield middle" value="{{$data.canonical_url}}" readonly>
							</div>
							<div class="row">
								<label for="share_bb_code" class="field-label">{{$lang.videos.video_details_field_bbcode}}</label>
								<input type="text" id="share_bb_code" class="textfield" value="[url={{$data.canonical_url}}]{{$title}}[/url]" readonly>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
	{{if $lang.enable_spots=='true'}}
		<div class="right">
			<div class="video-right-top">
<!--DO_NOT_REMOVE_AD_PLACE_PLAYER_RIGHT-->
				{{*insert name="getAdv" place_id="spot_view_page"*}}
			</div>
			<div class="text">
				<span>{{$lang.advertisement.text_right_player}}</span>
			</div>
		</div>
	{{/if}}
</div>
