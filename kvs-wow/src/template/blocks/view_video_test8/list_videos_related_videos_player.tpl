{{if count($data)>0}}
    <div class="player-slider">
        <div class="slider">
            <div class="image-slider__buttons">
                <div class="image-slider__button swiper-button-prev" id="swiperPrev">
                    <svg xmlns="http://www.w3.org/2000/svg" width="6" height="10" viewBox="0 0 6 10" fill="none">
                        <path
                            d="M0.162909 4.6098L4.70779 0.159755C4.8129 0.0567477 4.95323 1.83024e-07 5.10285 1.56863e-07C5.25247 1.30702e-07 5.39279 0.0567476 5.49791 0.159755L5.83261 0.487394C6.0504 0.700889 6.0504 1.04788 5.83261 1.26105L2.01616 4.99793L5.83685 8.73895C5.94196 8.84196 6 8.97928 6 9.1257C6 9.27228 5.94196 9.4096 5.83685 9.51269L5.50215 9.84025C5.39695 9.94325 5.25671 10 5.10708 10C4.95746 10 4.81714 9.94325 4.71202 9.84025L0.162909 5.38614C0.0575428 5.2828 -0.000329549 5.14484 2.30442e-06 4.99817C-0.0003296 4.85094 0.0575427 4.71305 0.162909 4.6098Z"
                            fill="white" />
                    </svg>
                </div>
                <div class="image-slider__button swiper-button-next" id="swiperNext">
                    <svg xmlns="http://www.w3.org/2000/svg" width="6" height="10" viewBox="0 0 6 10" fill="none">
                        <path
                            d="M5.83709 4.6098L1.29221 0.159755C1.1871 0.0567477 1.04677 1.83024e-07 0.897152 1.56863e-07C0.74753 1.30702e-07 0.607207 0.0567476 0.50209 0.159755L0.167391 0.487394C-0.0504 0.700889 -0.0504 1.04788 0.167391 1.26105L3.98384 4.99793L0.163155 8.73895C0.0580373 8.84196 -1.56999e-06 8.97928 -1.59559e-06 9.1257C-1.62122e-06 9.27228 0.0580372 9.4096 0.163155 9.51269L0.497853 9.84025C0.603054 9.94325 0.743293 10 0.892916 10C1.04254 10 1.18286 9.94325 1.28798 9.84025L5.83709 5.38614C5.94246 5.2828 6.00033 5.14484 6 4.99817C6.00033 4.85094 5.94246 4.71305 5.83709 4.6098Z"
                            fill="white" />
                    </svg>
                </div>
            </div>
            <div class="image-slider swiper">
                <div class="slider-head">
                    <div class="slider-head__title">{{$lang.videos.related_videos_title_default2}}</div>
                    <button class="slider-head__close js-related-toggle-button" type="button">
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                            <path
                                d="M1.79506 3.3851L20.4798 22.0698C22.1274 23.7937 24.324 21.5971 22.6001 19.9495L3.91539 1.26477C2.26791 -0.459145 0.0712204 1.73754 1.79506 3.3851Z"
                                fill="white" />
                            <path
                                d="M20.4799 1.79506L1.79514 20.4798C0.0713093 22.1274 2.26792 24.324 3.91548 22.6001L22.6002 3.91539C24.3241 2.26791 22.1274 0.0712204 20.4799 1.79506Z"
                                fill="white" />
                        </svg></button>
                </div>
                <div class="image-slider__wrapper swiper-wrapper">
                    {{foreach item="item" from=$data}}
                        <div class="image-slider__slide swiper-slide">
                            <a class="player-card" {{if $item.view_page_url!=''}}href="{{$item.view_page_url}}"{{/if}} title="{{$item.title}}" {{if $item.rotator_params!=''}}data-rt="{{$item.rotator_params|replace:"pqr=":""}}"{{/if}}>
                                <div class="player-card__pic">
                                    <img loading="lazy" class="player-card__img" src="https://img{{$lang.content_server[$item.server_group_id]}}.{{$config.project_name}}/{{$item.dir_path}}/{{$item.video_id}}/{{$lang.videos.thumb_size}}/{{$item.screen_main}}.jpg" alt="{{$item.title}}">
                                </div> 
                                <div class="player-card__title">{{$item.title}}</div>
                                <span class="player-card__time">{{$item.duration_array.text}}</span>
                                <div class="player-card__effect"></div>
                            </a>
                        </div>
                    {{/foreach}}
                    <div class="image-slider__slide swiper-slide">
                        <a class="player-card more" href="{{$lang.urls.search_query|replace:"%QUERY%":$title}}">
                            <h4 class="player-card__more">
                                <span>{{$lang.videos.related_videos_btn_more_videos}}</span>
                                <svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink"
                                    version="1.1" id="Warstwa_1" x="0px" y="0px" viewBox="0 0 101.9 61.9"
                                    style="enable-background:new 0 0 101.9 61.9;" xml:space="preserve">
                                    <style type="text/css">
                                        .st0 {
                                            fill: white;
                                        }
                                    </style>
                                    <path class="st0"
                                        d="M100.3,27L74.9,1.6c-2.1-2.1-5.6-2.1-7.8,0c-2.1,2.1-2.1,5.6,0,7.8L82.7,25H6c-3.3,0-6,2.7-6,6s2.7,6,6,6h76.7  L67.1,52.5c-2.1,2.1-2.1,5.6,0,7.8c2.1,2.1,5.6,2.1,7.8,0l25.4-25.4c1.1-1.1,1.6-2.5,1.6-3.9C101.9,29.5,101.4,28.1,100.3,27z" />
                                </svg></h4>
                        </a>
                    </div>

                </div>
                <div class="swiper-pagination"></div>
                <div class="swiper-scrollbar">
                </div>
            </div>
        </div>
    </div>
{{/if}}