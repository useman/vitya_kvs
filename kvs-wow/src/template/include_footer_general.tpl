<!--DO_NOT_REMOVE_AD_PLACE_BEFORE_FOOTER-->
	</div>
	<div class="footer">
		<div class="content">
			<div class="footer-row">
				{{*<div class="logo">
					<a href="{{$lang.urls.home}}">
						<img loading="lazy" class="js-logo" src="{{$lang.url.logo_active|replace:"%1%":"%theme%"}}" data-light="{{$lang.url.logo_white}}" data-dark="{{$lang.url.logo_black}}" width="221" height="61" alt="{{$lang.project_name}}">
					</a>
				</div>*}}

                <div class="links">
                    {{if $lang.enable_static_dmca=='true'}}
                        <a href="{{$lang.urls.dmca}}">{{$lang.footer.primary_menu_dmca}}</a>
                    {{/if}}
                    {{if $lang.enable_static_terms=='true'}}
                        <a href="{{$lang.urls.terms}}">{{$lang.footer.primary_menu_terms}}</a>
                    {{/if}}
                    <a href="{{$lang.urls.privacy}}">{{$lang.footer.primary_menu_privacy}}</a>
                    {{if $lang.enable_static_2257=='true'}}
                        <a href="{{$lang.urls.2257}}">{{$lang.footer.primary_menu_2257}}</a>
                    {{/if}}
                    <a href="{{$lang.urls.support}}">{{$lang.footer.primary_menu_support}}</a>
                    <!--a class="ios-link" href="https://apps.apple.com/ru/app/vpn-is-easy/id1596255003" target="_blank" rel="noopener nofollow">{{$lang.footer.primary_menu_anonymously}}</a-->
                </div>
                <div class="links copyright">
                    <a href="https://www.rtalabel.org/index.php?content=parents" target="_blank" rel="nofollow" class="rta-icon">
                      <svg width="79" height="28" viewBox="0 0 79 28" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path fill-rule="evenodd" clip-rule="evenodd" d="M8.38938 28H0V0H66.882L77.8348 28H67.8142L66.882 23.5667H57.0944L55.9292 28H46.3746L54.531 7H42.8791V28H34.0236V7H25.1681C25.5565 9.41111 24.8419 14.5133 18.8761 15.6333C20.1967 15.9444 23.7699 18.8533 27.4985 28H17.2448C15.3805 23.8 11.4189 17.0333 9.08849 16.5667H8.38938V28ZM13.9823 11.2C15.5267 11.2 16.7788 9.9464 16.7788 8.4C16.7788 6.8536 15.5267 5.6 13.9823 5.6H8.85546V11.2H13.9823ZM61.9882 7.7L58.9587 17.2667H65.0177L61.9882 7.7Z" fill="currentColor"></path>
                        <path d="M73.1741 13.6462C73.1741 13.1211 73.3013 12.6337 73.5559 12.1839C73.8132 11.7342 74.1676 11.3807 74.6193 11.1233C75.0736 10.8634 75.5636 10.7334 76.0891 10.7334C76.6146 10.7334 77.1032 10.8634 77.5548 11.1233C78.0065 11.3807 78.3595 11.7342 78.6141 12.1839C78.8714 12.6337 79 13.1211 79 13.6462C79 14.1713 78.8714 14.6587 78.6141 15.1084C78.3595 15.5581 78.0078 15.9143 77.5589 16.1768C77.1101 16.4368 76.6201 16.5667 76.0891 16.5667C75.5608 16.5667 75.0709 16.4368 74.6193 16.1768C74.1704 15.9169 73.8173 15.562 73.56 15.1123C73.3027 14.6626 73.1741 14.1739 73.1741 13.6462ZM78.4991 13.6462C78.4991 13.2146 78.3965 12.8143 78.1912 12.4452C77.9859 12.0735 77.6958 11.7771 77.3208 11.5561C76.9458 11.3326 76.5353 11.2208 76.0891 11.2208C75.6539 11.2208 75.2488 11.3274 74.8738 11.5406C74.5016 11.7537 74.2087 12.0475 73.9952 12.4218C73.7817 12.7961 73.675 13.2042 73.675 13.6462C73.675 14.0881 73.7803 14.4962 73.9911 14.8705C74.2046 15.2449 74.4975 15.5412 74.8697 15.7596C75.2447 15.9753 75.6512 16.0832 76.0891 16.0832C76.527 16.0832 76.9335 15.9727 77.3085 15.7518C77.6862 15.5308 77.9791 15.2332 78.1871 14.8588C78.3951 14.4845 78.4991 14.0803 78.4991 13.6462ZM75.4979 13.9425V15.2566H74.8779V11.9422H76.0316C76.4504 11.9422 76.7775 12.0306 77.0129 12.2073C77.2483 12.3815 77.366 12.6311 77.366 12.956C77.366 13.2601 77.2017 13.4941 76.8733 13.6579C77.0512 13.7332 77.1757 13.8437 77.2469 13.9893C77.3181 14.1323 77.3537 14.3103 77.3537 14.5235C77.3537 14.7341 77.3578 14.8835 77.366 14.9719C77.3769 15.0603 77.3961 15.1344 77.4235 15.1942V15.2566H76.7871C76.7515 15.1682 76.7337 14.916 76.7337 14.5001C76.7337 14.3025 76.6885 14.1609 76.5982 14.0751C76.5079 13.9867 76.3573 13.9425 76.1466 13.9425H75.4979ZM75.4979 13.42H76.085C76.2739 13.42 76.4312 13.3797 76.5572 13.2991C76.6858 13.2185 76.7501 13.1081 76.7501 12.9677C76.7501 12.7857 76.7009 12.657 76.6023 12.5817C76.5065 12.5037 76.3313 12.4634 76.0768 12.4608H75.4979V13.42Z" fill="currentColor"></path>
                      </svg>
                    </a>
                    <div> {{$lang.footer.site_text}} {{$smarty.now|date_format:"%Y"}} {{$lang.project_name}}</div>
                </div>
				<!--div class="footer-row-column">
					<div class="scroll-up" id="scrollUp">
						<svg width="10" height="10" viewBox="0 0 10 10" fill="none" xmlns="http://www.w3.org/2000/svg">
							<path
								d="M4.24669 9.4V3.048L1.71869 5.848L0.694688 4.952L4.96669 0.552H5.03069L9.28669 4.952L8.27869 5.848L5.73469 3.048V9.4H4.24669Z"
								fill="white" fill-opacity="0.3" />
						</svg>
					</div>
				</div-->
			</div>
		</div>

		<!--div class="copyright">
			{{$lang.footer.site_text}} {{$smarty.now|date_format:"%Y"}} {{$lang.project_name}} {{$lang.footer.copyright_text}}
		</div-->

	</div>
	<div class="cookiesBanner hidden">
		<div class="wrapper-cookies">
			<span class="description">
				{{$lang.cookies.banner.text}} <a href="{{$lang.urls.privacy}}" target="_blank">{{$lang.cookies.banner.btn}}</a>
			</span>
			<button class="orangeButton okButton">OK</button>
		</div>
	</div>
	<svg aria-hidden="true" style="position: absolute; width: 0; height: 0; overflow: hidden;" version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink">
		<defs>
			<symbol id="icon-shemale" viewBox="0 0 31 32">
				<path d="M18.529 18.47c-1.726 1.726-4.738 1.726-6.464 0-1.783-1.783-1.783-4.683 0-6.465 0.862-0.864 2.010-1.338 3.232-1.338s2.369 0.474 3.232 1.338c1.783 1.783 1.783 4.683 0 6.465zM21.392 0v3.048h3.941l-5.835 5.833c-2.537-1.678-5.865-1.678-8.402 0l-0.501-0.501 2.286-2.284-2.155-2.155-2.286 2.286-3.179-3.179h3.941v-3.048h-9.143v9.143h3.048v-3.941l3.179 3.179-2.286 2.286 2.155 2.155 2.286-2.287 0.501 0.501c-1.955 2.958-1.632 6.988 0.969 9.589 1.096 1.097 2.446 1.781 3.863 2.068v1.688h-4.571v3.048h4.571v4.571h3.048v-4.571h4.571v-3.048h-4.571v-1.688c1.417-0.287 2.767-0.971 3.863-2.068 2.601-2.601 2.924-6.632 0.969-9.589l5.835-5.833v3.941h3.048v-9.143h-9.143z"></path>
			</symbol>
			<symbol id="icon-spinner-right" viewBox="0 0 32 32">
				<path d="M13.962 0.514c-0.244 0.277-0.393 0.642-0.393 1.043 0 0.471 0.206 0.894 0.533 1.184l0.002 0.001c-2.189 0.263-4.169 0.97-5.912 2.028l0.065-0.037c-3.273 2.002-5.653 5.192-6.554 8.957l-0.020 0.098c-0.258 1.025-0.405 2.201-0.405 3.412 0 2.877 0.834 5.56 2.273 7.819l-0.035-0.059c2.694 4.263 7.381 7.053 12.72 7.053 2.829 0 5.475-0.783 7.732-2.145l-0.067 0.038c3.278-1.991 5.667-5.169 6.585-8.924l0.020-0.099c0.252-1.017 0.396-2.184 0.396-3.385 0-2.9-0.843-5.603-2.296-7.878l0.035 0.059c-0.939-1.49-2.078-2.754-3.398-3.8l-0.031-0.024c-0.266-0.212-0.608-0.34-0.979-0.34-0.498 0-0.941 0.23-1.231 0.589l-0.002 0.003c-0.216 0.268-0.347 0.613-0.347 0.989 0 0.501 0.233 0.948 0.597 1.237l0.003 0.002c2.722 2.152 4.453 5.453 4.453 9.159 0 0.927-0.108 1.828-0.313 2.692l0.016-0.079c-0.707 3.013-2.549 5.505-5.040 7.052l-0.048 0.028c-1.736 1.060-3.835 1.687-6.082 1.687-4.218 0-7.92-2.213-10.008-5.541l-0.029-0.049c-1.106-1.737-1.762-3.853-1.762-6.123 0-0.939 0.112-1.852 0.324-2.726l-0.016 0.079c0.739-3.009 2.607-5.49 5.117-7.019l0.050-0.028c1.492-0.889 3.267-1.461 5.166-1.579l0.033-0.002-0.79 0.869c-0.253 0.279-0.408 0.651-0.408 1.059 0 0.471 0.206 0.893 0.533 1.183l0.002 0.001c0.278 0.248 0.647 0.4 1.051 0.4 0.467 0 0.887-0.203 1.176-0.525l0.001-0.001 2.955-3.303v-0.095l0.126-0.221s0.095-0.111 0.111-0.174v-0.711c0.007-0.050 0.011-0.107 0.011-0.166s-0.004-0.116-0.012-0.172l0.001 0.006v-0.158s0 0-0.079-0.111l-0.205-0.284s0-0.095-0.111-0.142v0l-3.303-2.923c-0.279-0.252-0.65-0.406-1.058-0.406-0.455 0-0.865 0.192-1.154 0.5l-0.001 0.001z"></path>
			</symbol>
			<symbol id="icon-spinner-left" viewBox="0 0 32 32">
				<path d="M18.038 0.514c0.244 0.277 0.393 0.642 0.393 1.043 0 0.471-0.206 0.894-0.533 1.184l-0.002 0.001c2.189 0.263 4.169 0.97 5.912 2.028l-0.065-0.037c3.273 2.002 5.653 5.192 6.554 8.957l0.020 0.098c0.258 1.025 0.405 2.201 0.405 3.412 0 2.877-0.834 5.56-2.273 7.819l0.035-0.059c-2.694 4.263-7.381 7.053-12.72 7.053-2.829 0-5.475-0.783-7.732-2.145l0.067 0.038c-3.278-1.991-5.667-5.169-6.585-8.924l-0.020-0.099c-0.252-1.017-0.396-2.184-0.396-3.385 0-2.9 0.843-5.603 2.296-7.878l-0.035 0.059c0.939-1.49 2.078-2.754 3.398-3.8l0.031-0.024c0.266-0.212 0.608-0.34 0.979-0.34 0.498 0 0.941 0.23 1.231 0.589l0.002 0.003c0.216 0.268 0.347 0.613 0.347 0.989 0 0.501-0.233 0.948-0.597 1.237l-0.003 0.002c-2.722 2.152-4.453 5.453-4.453 9.159 0 0.927 0.108 1.828 0.313 2.692l-0.016-0.079c0.707 3.013 2.549 5.505 5.040 7.052l0.048 0.028c1.736 1.060 3.835 1.687 6.082 1.687 4.218 0 7.92-2.213 10.008-5.541l0.029-0.049c1.106-1.737 1.762-3.853 1.762-6.123 0-0.939-0.112-1.852-0.324-2.726l0.016 0.079c-0.739-3.009-2.607-5.49-5.117-7.019l-0.050-0.028c-1.492-0.889-3.267-1.461-5.166-1.579l-0.033-0.002 0.79 0.869c0.253 0.279 0.408 0.651 0.408 1.059 0 0.471-0.206 0.893-0.533 1.183l-0.002 0.001c-0.278 0.248-0.647 0.4-1.051 0.4-0.467 0-0.887-0.203-1.176-0.525l-0.001-0.001-2.955-3.303v-0.095l-0.126-0.221s-0.095-0.111-0.111-0.174v-0.711c-0.007-0.050-0.011-0.107-0.011-0.166s0.004-0.116 0.012-0.172l-0.001 0.006v-0.158s0 0 0.079-0.111l0.205-0.284s0-0.095 0.111-0.142v0l3.303-2.923c0.279-0.252 0.65-0.406 1.058-0.406 0.455 0 0.865 0.192 1.154 0.5l0.001 0.001z"></path>
			</symbol>

            <symbol id="icon-4k-old" viewBox="0 0 24 24">
                <path d="M20 16l-3-4 3-4h-2.313l-2.375 3v-3h-2v8h2v-3l2.375 3h2.313zM12 14v-2h-1.313v-4h-2v4h-2v-4h-2v6h4v2h2v-2h1.313zM21.312 0q1.062 0 1.875 0.813t0.813 1.875v18.625q0 1.062-0.813 1.875t-1.875 0.813h-18.625q-1.062 0-1.875-0.813t-0.813-1.875v-18.625q0-1.062 0.813-1.875t1.875-0.813h18.625z"></path>
            </symbol>

            <symbol id="icon-4k" viewBox="0 0 512 414.89">
                <path fill-rule="nonzero" d="M189.688 279.224V256.79H119.88v-30.267l57.765-90.857h49.345v90.857h16.546v30.267H226.99v22.434h-37.302zM80.058 0h351.889c21.902 0 41.854 9.115 56.353 23.619C502.917 38.236 512 58.373 512 80.226v254.438c0 21.804-9.175 41.898-23.766 56.477-14.574 14.58-34.591 23.749-56.287 23.749H80.058c-21.744 0-41.827-9.076-56.423-23.683C9.121 376.698 0 356.686 0 334.664V80.226c0-22.065 9.028-42.131 23.57-56.672C38.101 9.022 58.101 0 80.058 0zm351.889 33.331H80.058c-13.004 0-24.792 5.286-33.293 13.787-8.496 8.495-13.771 20.218-13.771 33.108v254.438c0 12.809 5.34 24.488 13.836 32.978 8.577 8.583 20.403 13.917 33.228 13.917h351.889c12.744 0 24.515-5.399 33.092-13.982 8.572-8.566 13.967-20.283 13.967-32.913V80.226c0-12.711-5.33-24.471-13.901-33.043-8.501-8.501-20.24-13.852-33.158-13.852zM261.456 279.224V135.666h38.981v58.058h1.972l43.163-58.058H391l-48.519 63.946 49.639 79.612h-46.548l-32.239-53.82-12.896 16.812v37.008h-38.981zm-70.915-52.701v-50.464h-1.119l-31.12 49.345v1.119h32.239z"/>
            </symbol>

            <symbol id="icon-4k-thumb" viewBox="0 0 512 414.89">
                <!-- BG -->
                <path fill="#fff" d="
                  M431.947 33.331H80.058
                  c-13.004 0-24.792 5.286-33.293 13.787
                  -8.496 8.495-13.771 20.218-13.771 33.108v254.438
                  c0 12.809 5.34 24.488 13.836 32.978
                  8.577 8.583 20.403 13.917 33.228 13.917h351.889
                  c12.744 0 24.515-5.399 33.092-13.982
                  8.572-8.566 13.967-20.283 13.967-32.913V80.226
                  c0-12.711-5.33-24.471-13.901-33.043
                  -8.501-8.501-20.24-13.852-33.158-13.852z"/>

                <!-- FRAME -->
                <path fill="currentColor" fill-rule="evenodd" d="
                  M80.058 0h351.889c21.902 0 41.854 9.115 56.353 23.619
                  C502.917 38.236 512 58.373 512 80.226v254.438
                  c0 21.804-9.175 41.898-23.766 56.477
                  -14.574 14.58-34.591 23.749-56.287 23.749H80.058
                  c-21.744 0-41.827-9.076-56.423-23.683
                  C9.121 376.698 0 356.686 0 334.664V80.226
                  c0-22.065 9.028-42.131 23.57-56.672
                  C38.101 9.022 58.101 0 80.058 0z
                  M431.947 33.331H80.058
                  c-13.004 0-24.792 5.286-33.293 13.787
                  -8.496 8.495-13.771 20.218-13.771 33.108v254.438
                  c0 12.809 5.34 24.488 13.836 32.978
                  8.577 8.583 20.403 13.917 33.228 13.917h351.889
                  c12.744 0 24.515-5.399 33.092-13.982
                  8.572-8.566 13.967-20.283 13.967-32.913V80.226
                  c0-12.711-5.33-24.471-13.901-33.043
                  -8.501-8.501-20.24-13.852-33.158-13.852z"/>

                <!-- 4K -->
                <path fill="currentColor" d="
                  M189.688 279.224V256.79H119.88v-30.267l57.765-90.857h49.345
                  v90.857h16.546v30.267H226.99v22.434h-37.302z
                  M261.456 279.224V135.666h38.981v58.058h1.972l43.163-58.058H391
                  l-48.519 63.946 49.639 79.612h-46.548l-32.239-53.82-12.896
                  16.812v37.008h-38.981zm-70.915-52.701v-50.464h-1.119l-31.12
                  49.345v1.119h32.239z"/>
            </symbol>

			<symbol id="icon-hd" viewBox="0 0 24 24">
				<path d="M15.312 14v-4h2.688v4h-2.688zM13.313 8v8h5.375q0.563 0 0.938-0.375t0.375-0.938v-5.375q0-0.563-0.375-0.938t-0.938-0.375h-5.375zM10.688 16v-8h-2v3.312h-2.688v-3.312h-2v8h2v-2.688h2.688v2.688h2zM21.312 0q1.062 0 1.875 0.813t0.813 1.875v18.625q0 1.062-0.813 1.875t-1.875 0.813h-18.625q-1.125 0-1.906-0.781t-0.781-1.906v-18.625q0-1.125 0.781-1.906t1.906-0.781h18.625z"></path>
			</symbol>
			<symbol id="icon-sun" viewBox="0 0 32 32">
				<path d="M16 24.727c-4.82 0-8.727-3.907-8.727-8.727s3.907-8.727 8.727-8.727v0c4.82 0 8.727 3.907 8.727 8.727s-3.907 8.727-8.727 8.727v0zM14.545 0h2.909v4.364h-2.909v-4.364zM14.545 27.636h2.909v4.364h-2.909v-4.364zM3.658 5.715l2.057-2.057 3.085 3.085-2.057 2.057-3.085-3.084zM23.2 25.257l2.057-2.057 3.085 3.085-2.057 2.057-3.085-3.085zM26.285 3.657l2.057 2.058-3.085 3.085-2.057-2.057 3.085-3.085zM6.743 23.2l2.057 2.057-3.085 3.085-2.057-2.057 3.085-3.085zM32 14.545v2.909h-4.364v-2.909h4.364zM4.364 14.545v2.909h-4.364v-2.909h4.364z"></path>
			</symbol>
			<symbol id="icon-moon" viewBox="0 0 32 32">
				<path d="M16.571 32c-9.152 0-16.571-7.419-16.571-16.571v0c0-6.714 3.857-12.734 9.829-15.334 0.134-0.060 0.291-0.095 0.457-0.095 0.631 0 1.143 0.512 1.143 1.143 0 0.165-0.035 0.322-0.098 0.464l0.003-0.007c-0.686 1.574-1.048 3.591-1.048 5.829 0 7.877 6.409 14.286 14.286 14.286 2.239 0 4.255-0.362 5.829-1.048 0.134-0.060 0.291-0.095 0.457-0.095 0.631 0 1.143 0.512 1.143 1.143 0 0.165-0.035 0.322-0.098 0.464l0.003-0.007c-2.599 5.972-8.619 9.829-15.334 9.829z"></path>
			</symbol>
		</defs>
	</svg>

	<script src="{{$config.statics_url}}/js/main.deps.2.js?v=8.2"></script>
	<script src="{{$config.statics_url}}/js/main.deps.3.js?v=8.2"></script>
	<script src="{{$config.statics_url}}/js/main.deps.4.js?v=8.2"></script>
	<script src="{{$config.statics_url}}/js/kvs.min.js?v=8.4"></script>
	{{* <script src="{{$config.statics_url}}/js/main.min.js?v=8.11"></script> *}}
	<script src="{{$config.statics_url}}/js/main.js?v=8.11"></script>
	<script src="{{$config.statics_url}}/js/main2.js?v=8.4"></script>
	{{* <script src="{{$config.statics_url}}/js/main2.min.js?v=8.7"></script> *}}

	{{if $storage.video_view_video_view.video_id>0}}
		<script defer src='{{$config.statics_url}}/js/player/video.js?v=8.4'></script>
		<script defer src="{{$config.statics_url}}/js/player/silvermine-videojs-quality-selector.min.js"></script>
		<script defer src="{{$config.statics_url}}/js/player/videojs.thumbnails.js"></script>
		<script defer src="{{$config.statics_url}}/js/player/videojs.persistvolume.min.js"></script>
		{{* <script defer src="{{$config.statics_url}}/vpaid/videojs_5.vast.vpaid.min.js"></script> *}}
	{{/if}}



	<script>
		$.blockUI.defaults.overlayCSS = {cursor: 'wait'};

		{{if $lang.search_suggestions.type!='none'}}
			$.Autocomplete.defaults.minChars = 3;
			$.Autocomplete.defaults.deferRequestBy = 100;
			$.Autocomplete.defaults.paramName = 'query';
			$.Autocomplete.defaults.serviceUrl = '{{$lang.urls.search_suggestions}}';
			{{if $lang.search_suggestions.type=='mixed'}}
				$.Autocomplete.defaults.groupBy = 'content';
			{{/if}}
		{{/if}}
	</script>
	{{if $recaptcha_site_key!=''}}
		<script>
			function recaptchaOnLoad() {
				$(document).trigger('recaptchaloaded');
			}
		</script>
		<script src="https://www.google.com/recaptcha/api.js?onload=recaptchaOnLoad&render=explicit"></script>
	{{/if}}

	<div id="noty_layout__topRight" role="alert" aria-live="polite" class="noty_layout">
		<div id="noty_bar_5a7ddbd9-9a72-4657-820f-3cc82737650f" class="noty_bar noty_type__error noty_theme__mint noty_close_with_click noty_has_timeout noty_has_progressbar">
			<div class="noty_body">IP already voted</div>
		</div>
	</div>

        {{if $page_id=='view_video' }}
             {{*<script type='text/javascript' src='//recyclehorridleading.com/74/72/b2/7472b2d5e54eae372fdfaca265b4caa6.js'></script>*}}
        {{/if}}

<!--DO_NOT_REMOVE_AD_PLACE_FOOTER-->

<!--DO_NOT_REMOVE_AD_PLACE_DEBUG_MODAL-->
<script>
function isFirstClick() {
    if (localStorage.getItem('userHasClicked')) {
        return false;
    } else {
        localStorage.setItem('userHasClicked', 'true');
        return true;
    }
}

document.addEventListener('click', function() {
    var firstClick = isFirstClick();
    if (firstClick && (typeof ym !== 'undefined')) {
        ym(96216981,'reachGoal','any_click_on_page')
    }
}, { once: true });
</script>

<!-- Yandex.Metrika counter -->
<script type="text/javascript" >
   (function(m,e,t,r,i,k,a){m[i]=m[i]||function(){(m[i].a=m[i].a||[]).push(arguments)};
   m[i].l=1*new Date();
   for (var j = 0; j < document.scripts.length; j++) {if (document.scripts[j].src === r) { return; }}
   k=e.createElement(t),a=e.getElementsByTagName(t)[0],k.async=1,k.src=r,a.parentNode.insertBefore(k,a)})
   (window, document, "script", "https://mc.yandex.ru/metrika/tag.js", "ym");

   ym(97852721, "init", {
        clickmap:true,
        trackLinks:true,
        accurateTrackBounce:true
   });
</script>
<noscript><div><img src="https://mc.yandex.ru/watch/97852721" style="position:absolute; left:-9999px;" alt="" /></div></noscript>
<!-- /Yandex.Metrika counter -->


<!-- Google tag (gtag.js) -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-V9M7LCBED6"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());

  gtag('config', 'G-V9M7LCBED6');
</script>

<svg id="__svg__icons__dom__" xmlns="http://www.w3.org/2000/svg" xmlns:link="http://www.w3.org/1999/xlink"
				 style="position: absolute; width: 0px; height: 0px;">
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-plus-circle" viewBox="0 0 24 24" id="add">
        <circle cx="12" cy="12" r="10"></circle>
        <path d="M12 8v8M8 12h8"></path>
    </symbol>
    <symbol viewBox="0 0 328 154" fill="none" id="adv_icon_bottom">
        <g clip-path="url(#adv_icon_bottom_a)">
            <rect width="86.603" height="153.795" x="240.898" fill="#181819" rx="10"></rect>
            <rect width="29.863" height="7.466" x="252.844" y="11.945" fill="#2F2F30" rx="2"></rect>
            <rect width="29.863" height="7.466" x="285.691" y="11.945" fill="#bbb" rx="2"></rect>
            <path fill="#2F2F30"
                  d="M318.543 13.945a2 2 0 0 1 2-2h6.959v7.466h-6.959a2 2 0 0 1-2-2v-3.466Zm-65.699 20.918a5 5 0 0 1 5-5h52.712a5 5 0 0 1 5 5v30.315a5 5 0 0 1-5 5h-52.712a5 5 0 0 1-5-5V34.863Zm0 49.274a5 5 0 0 1 5-5h52.712a5 5 0 0 1 5 5v30.315a5 5 0 0 1-5 5h-52.712a5 5 0 0 1-5-5V84.137Zm0 49.273a5 5 0 0 1 5-5h52.712a5 5 0 0 1 5 5v30.315a5 5 0 0 1-5 5h-52.712a5 5 0 0 1-5-5V133.41Z"></path>
        </g>
        <g clip-path="url(#adv_icon_bottom_b)">
            <rect width="228.452" height="153.795" x=".5" fill="#181819" rx="10"></rect>
            <rect width="97.055" height="61.219" x="12.445" y="28.371" fill="#2F2F30" rx="5"></rect>
            <rect width="97.055" height="61.219" x="12.445" y="98.547" fill="#2F2F30" rx="5"></rect>
            <path fill="#2F2F30"
                  d="M118.457 33.371a5 5 0 0 1 5-5h88.548a5 5 0 0 1 5 5v51.22a5 5 0 0 1-5 5h-88.548a5 5 0 0 1-5-5V33.37Z"></path>
            <rect width="98.548" height="61.219" x="118.457" y="98.547" fill="#2F2F30" rx="5"></rect>
            <rect width="29.863" height="7.466" x="12.445" y="11.945" fill="#2F2F30" rx="2"></rect>
            <rect width="29.863" height="7.466" x="51.266" y="11.945" fill="#bbb" rx="2"></rect>
            <rect width="29.863" height="7.466" x="88.598" y="11.945" fill="#2F2F30" rx="2"></rect>
            <rect width="29.863" height="7.466" x="127.418" y="11.945" fill="#2F2F30" rx="2"></rect>
        </g>
        <defs>
            <clipPath id="adv_icon_bottom_a">
                <rect width="86.603" height="153.795" x="240.898" fill="#bbb" rx="10"></rect>
            </clipPath>
            <clipPath id="adv_icon_bottom_b">
                <rect width="228.452" height="153.795" x=".5" fill="#bbb" rx="10"></rect>
            </clipPath>
        </defs>
    </symbol>
    <symbol viewBox="0 0 328 154" fill="none" id="adv_icon_left">
        <rect width="228.757" height="154" x=".281" fill="#181819" rx="10"></rect>
        <rect width="139.049" height="86.718" x="12.242" y="11.961" fill="#2F2F30" rx="5"></rect>
        <rect width="139.049" height="7.476" x="12.242" y="106.156" fill="#2F2F30" rx="2"></rect>
        <rect width="139.049" height="7.476" x="12.242" y="116.621" fill="#2F2F30" rx="2"></rect>
        <rect width="88.214" height="7.476" x="12.242" y="127.086" fill="#2F2F30" rx="2"></rect>
        <rect width="56.816" height="38.874" x="160.262" y="11.961" fill="#bbb" rx="5"></rect>
        <rect width="56.816" height="38.874" x="160.262" y="58.313" fill="#bbb" rx="5"></rect>
        <rect width="56.816" height="37.379" x="161.758" y="104.66" fill="#bbb" rx="5"></rect>
        <g clip-path="url(#adv_icon_left_a)">
            <rect width="86.718" height="154" x="241" fill="#181819" rx="10"></rect>
            <rect width="86.718" height="58.311" x="241" y="11.961" fill="#2F2F30" rx="5"></rect>
            <rect width="62.796" height="22.427" x="252.961" y="103.164" fill="#bbb" rx="5"></rect>
            <path fill="#2F2F30"
                  d="M252.961 138.066a5 5 0 0 1 5-5h52.796a5 5 0 0 1 5 5v28.874a5 5 0 0 1-5 5h-52.796a5 5 0 0 1-5-5v-28.874Z"></path>
            <rect width="62.796" height="7.476" x="252.961" y="77.746" fill="#2F2F30" rx="2"></rect>
            <rect width="44.854" height="7.476" x="252.961" y="88.215" fill="#2F2F30" rx="2"></rect>
        </g>
        <defs>
            <clipPath id="adv_icon_left_a">
                <rect width="86.718" height="154" x="241" fill="#bbb" rx="10"></rect>
            </clipPath>
        </defs>
    </symbol>
    <symbol viewBox="0 0 328 154" fill="none" id="adv_icon_right">
        <rect width="81.622" height="146.451" x="246.379" y="7.551" fill="#bbb" rx="10"></rect>
        <g filter="url(#adv_icon_right_a)">
            <g clip-path="url(#adv_icon_right_b)">
                <rect width="81.622" height="146.451" x="238.82" fill="#181819" rx="10"></rect>
                <rect width="81.622" height="55.452" x="238.82" y="11.375" fill="#2F2F30" rx="5"></rect>
                <rect width="59.106" height="21.328" x="250.078" y="98.106" fill="#2F2F30" rx="5"></rect>
                <path fill="#2F2F30"
                      d="M250.078 131.543a5 5 0 0 1 5-5h49.106a5 5 0 0 1 5 5v26.968a5 5 0 0 1-5 5h-49.106a5 5 0 0 1-5-5v-26.968Z"></path>
                <rect width="59.106" height="7.109" x="250.078" y="73.934" fill="#2F2F30" rx="2"></rect>
                <rect width="42.218" height="7.109" x="250.078" y="83.887" fill="#2F2F30" rx="2"></rect>
            </g>
        </g>
        <rect width="219.171" height="146.451" x="7.559" y="7.551" fill="#bbb" rx="10"></rect>
        <g filter="url(#adv_icon_right_c)">
            <rect width="219.171" height="146.451" fill="#181819" rx="10"></rect>
        </g>
        <rect width="133.221" height="82.99" x="11.461" y="11.445" fill="#2F2F30" rx="5"></rect>
        <rect width="133.221" height="7.154" x="11.461" y="103.023" fill="#2F2F30" rx="2"></rect>
        <rect width="133.221" height="7.154" x="11.461" y="113.039" fill="#2F2F30" rx="2"></rect>
        <rect width="84.517" height="7.154" x="11.461" y="123.055" fill="#2F2F30" rx="2"></rect>
        <rect width="54.434" height="37.202" x="153.277" y="11.445" fill="#2F2F30" rx="5"></rect>
        <rect width="54.434" height="37.202" x="153.277" y="55.805" fill="#2F2F30" rx="5"></rect>
        <rect width="54.434" height="35.772" x="153.277" y="100.16" fill="#2F2F30" rx="5"></rect>
        <defs>
            <filter id="adv_icon_right_a" width="101.621" height="166.449" x="228.82" y="-10"
                    color-interpolation-filters="sRGB" filterUnits="userSpaceOnUse">
                <feFlood flood-opacity="0" result="BackgroundImageFix"></feFlood>
                <feGaussianBlur in="BackgroundImageFix" stdDeviation="5"></feGaussianBlur>
                <feComposite in2="SourceAlpha" operator="in"
                             result="effect1_backgroundBlur_3561_14108"></feComposite>
                <feBlend in="SourceGraphic" in2="effect1_backgroundBlur_3561_14108"
                         result="shape"></feBlend>
            </filter>
            <filter id="adv_icon_right_c" width="239.172" height="166.449" x="-10" y="-10"
                    color-interpolation-filters="sRGB" filterUnits="userSpaceOnUse">
                <feFlood flood-opacity="0" result="BackgroundImageFix"></feFlood>
                <feGaussianBlur in="BackgroundImageFix" stdDeviation="5"></feGaussianBlur>
                <feComposite in2="SourceAlpha" operator="in"
                             result="effect1_backgroundBlur_3561_14108"></feComposite>
                <feBlend in="SourceGraphic" in2="effect1_backgroundBlur_3561_14108"
                         result="shape"></feBlend>
            </filter>
            <clipPath id="adv_icon_right_b">
                <rect width="81.622" height="146.451" x="238.82" fill="#bbb" rx="10"></rect>
            </clipPath>
        </defs>
    </symbol>
    <symbol viewBox="0 0 328 154" fill="none" id="adv_icon_top">
        <rect width="228.757" height="154" x=".281" fill="#181819" rx="10"></rect>
        <rect width="139.049" height="86.718" x="12.242" y="11.961" fill="#bbb" rx="5"></rect>
        <rect width="139.049" height="7.476" x="12.242" y="106.156" fill="#2F2F30" rx="2"></rect>
        <rect width="139.049" height="7.476" x="12.242" y="116.621" fill="#2F2F30" rx="2"></rect>
        <rect width="88.214" height="7.476" x="12.242" y="127.086" fill="#2F2F30" rx="2"></rect>
        <rect width="56.816" height="38.874" x="160.262" y="11.961" fill="#2F2F30" rx="5"></rect>
        <rect width="56.816" height="38.874" x="160.262" y="58.313" fill="#2F2F30" rx="5"></rect>
        <rect width="56.816" height="37.379" x="161.758" y="104.66" fill="#2F2F30" rx="5"></rect>
        <g clip-path="url(#adv_icon_top_a)">
            <rect width="86.718" height="154" x="241" fill="#181819" rx="10"></rect>
            <rect width="86.718" height="58.311" x="241" y="11.961" fill="#bbb" rx="5"></rect>
            <rect width="62.796" height="22.427" x="252.961" y="103.164" fill="#2F2F30" rx="5"></rect>
            <path fill="#2F2F30"
                  d="M252.961 138.066a5 5 0 0 1 5-5h52.796a5 5 0 0 1 5 5v28.874a5 5 0 0 1-5 5h-52.796a5 5 0 0 1-5-5v-28.874Z"></path>
            <rect width="62.796" height="7.476" x="252.961" y="77.746" fill="#2F2F30" rx="2"></rect>
            <rect width="44.854" height="7.476" x="252.961" y="88.215" fill="#2F2F30" rx="2"></rect>
        </g>
        <defs>
            <clipPath id="adv_icon_top_a">
                <rect width="86.718" height="154" x="241" fill="#fff" rx="10"></rect>
            </clipPath>
        </defs>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-alert-octagon" viewBox="0 0 24 24" id="alert">
        <path d="M7.86 2h8.28L22 7.86v8.28L16.14 22H7.86L2 16.14V7.86L7.86 2zM12 8v4M12 16h.01"></path>
    </symbol>
    <symbol viewBox="0 0 814 1000" id="apple">
        <path fill="#FFF"
              d="M788.1 340.9c-5.8 4.5-108.2 62.2-108.2 190.5 0 148.4 130.3 200.9 134.2 202.2-.6 3.2-20.7 71.9-68.7 141.9-42.8 61.6-87.5 123.1-155.5 123.1s-85.5-39.5-164-39.5c-76.5 0-103.7 40.8-165.9 40.8s-105.6-57-155.5-127C46.7 790.7 0 663 0 541.8c0-194.4 126.4-297.5 250.8-297.5 66.1 0 121.2 43.4 162.7 43.4 39.5 0 101.1-46 176.3-46 28.5 0 130.9 2.6 198.3 99.2zm-234-181.5c31.1-36.9 53.1-88.1 53.1-139.3 0-7.1-.6-14.3-1.9-20.1-50.6 1.9-110.8 33.7-147.1 75.8-28.5 32.4-55.1 83.6-55.1 135.5 0 7.8 1.3 15.6 1.9 18.1 3.2.6 8.4 1.3 13.6 1.3 45.4 0 102.5-30.4 135.5-71.3z"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-arrow-right" viewBox="0 0 24 24" id="arrow">
        <path d="M5 12h14M12 5l7 7-7 7"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-check" viewBox="0 0 24 24" id="check">
        <path d="M20 6 9 17l-5-5"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-chevron-right" viewBox="0 0 24 24" id="chevron">
        <path d="m9 18 6-6-6-6"></path>
    </symbol>
    <symbol fill="none" viewBox="0 0 24 24" id="chevronleft">
        <path d="m15 18-6-6 6-6" stroke="currentColor" stroke-width="1.5" stroke-linecap="round"
              stroke-linejoin="round"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-clock" viewBox="0 0 24 24" id="clock">
        <circle cx="12" cy="12" r="10"></circle>
        <path d="M12 6v6l4 2"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-x" viewBox="0 0 24 24" id="close">
        <path d="M18 6 6 18M6 6l12 12"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-settings" viewBox="0 0 24 24" id="cog">
        <circle cx="12" cy="12" r="3"></circle>
        <path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-message-circle" viewBox="0 0 24 24" id="comment">
        <path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-sun" viewBox="0 0 24 24" id="dark">
        <circle cx="12" cy="12" r="5"></circle>
        <path d="M12 1v2M12 21v2M4.22 4.22l1.42 1.42M18.36 18.36l1.42 1.42M1 12h2M21 12h2M4.22 19.78l1.42-1.42M18.36 5.64l1.42-1.42"></path>
    </symbol>
    <symbol viewBox="0 0 320 512" id="dollar">
        <path d="M184 24c0-13.3-10.7-24-24-24s-24 10.7-24 24v47.7c-3.1.1-6.2.3-9.3.6-23.2 1.9-47.2 7.4-67.2 20.1-20.8 13.2-36 33.6-41.5 61.8-3.9 20.3-2 38.8 6.1 55.2 8 16 20.9 27.6 34.8 36.2 26.2 16.2 61.9 25.3 92.9 33.2l2.3.6c33.9 8.6 62.6 16.1 81.7 28 9 5.6 14.3 11.2 17.1 16.9 2.7 5.3 4.2 12.8 2 24.5-2.9 14.7-13.4 26.9-34.5 34.9-21.6 8.2-52 10.9-87.6 5.9-22.6-3.3-61.8-12.7-83-22.1-12.1-5.4-26.3.1-31.7 12.2s.1 26.3 12.2 31.7c26.7 11.8 70.8 22 95.7 25.6h.1c3.3.5 6.6.9 9.9 1.2V488c0 13.3 10.7 24 24 24s24-10.7 24-24v-48.6c19.3-1.3 37.4-4.9 53.5-11 31.9-12.1 57.7-35.2 64.5-70.6 3.9-20.3 2-38.8-6.1-55.2-8-16-20.9-27.6-34.8-36.2-26.2-16.2-61.9-25.3-92.9-33.2l-2.3-.6c-33.9-8.6-62.6-16.1-81.7-28-9-5.6-14.3-11.2-17.1-16.9-2.7-5.3-4.2-12.8-2-24.5 2.9-14.8 10.1-24 20.2-30.4 10.9-6.9 26.3-11.2 45.3-12.7 38.3-3.1 83.1 5.3 113.9 12.5 12.9 3.1 25.8-4.9 28.9-17.8s-4.9-25.8-17.8-28.9c-18.7-4.4-44.2-9.7-71.5-12.5V24z"></path>
    </symbol>
    <symbol viewBox="0 0 16 16" fill="none" class="svg-icon" id="download">
        <path d="M12.667 6h-2.666V2H6v4H3.334l4.667 4.667L12.667 6Zm-9.333 6v1.333h9.333V12H3.334Z"
              fill="#626468"></path>
    </symbol>
    <symbol fill="currentColor" viewBox="0 0 24 24" id="envelope">
        <path d="M3 3h18a1 1 0 0 1 1 1v16a1 1 0 0 1-1 1H3a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1Zm9.06 8.683L5.648 6.238 4.353 7.762l7.72 6.555 7.581-6.56-1.308-1.513-6.285 5.439Z"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-eye" viewBox="0 0 24 24" id="eye">
        <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
        <circle cx="12" cy="12" r="3"></circle>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-film" viewBox="0 0 24 24" id="film">
        <rect x="2" y="2" width="20" height="20" rx="2.18" ry="2.18"></rect>
        <path d="M7 2v20M17 2v20M2 12h20M2 7h5M2 17h5M17 17h5M17 7h5"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-sliders" viewBox="0 0 24 24" id="filter">
        <path d="M4 21v-7M4 10V3M12 21v-9M12 8V3M20 21v-5M20 12V3M1 14h6M9 8h6M17 16h6"></path>
    </symbol>
    <symbol viewBox="0 0 16 16" id="fire">
        <path d="M12.986 8.233c-1.046-2.72-4.773-2.866-3.873-6.82a.336.336 0 0 0-.5-.366c-2.42 1.426-4.16 4.286-2.7 8.033.12.307-.24.593-.5.393C4.206 8.56 4.08 7.247 4.186 6.307c.04-.347-.413-.514-.606-.227-.454.693-.913 1.813-.913 3.5.253 3.733 3.406 4.88 4.54 5.027 1.62.206 3.373-.094 4.633-1.247 1.386-1.287 1.893-3.34 1.146-5.127ZM6.8 11.587c.96-.234 1.453-.927 1.587-1.54.22-.954-.64-1.887-.06-3.394.22 1.247 2.18 2.027 2.18 3.387.053 1.687-1.774 3.133-3.707 1.547Z"></path>
    </symbol>
    <symbol fill="none" viewBox="0 0 16 16" id="first">
        <path d="M12.273 11.06 9.213 8l3.06-3.06-.94-.94-4 4 4 4 .94-.94ZM4 4h1.333v8H4V4Z"
              fill="#333"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-flag" viewBox="0 0 24 24" id="flag">
        <path d="M4 15s1-1 4-1 5 2 8 2 4-1 4-1V3s-1 1-4 1-5-2-8-2-4 1-4 1zM4 22v-7"></path>
    </symbol>
    <symbol fill-rule="evenodd" viewBox="0 0 1000 1000" id="gay">
        <path fill="#898d90" fill-rule="nonzero"
              d="m516 232 70-69h-50v-55h116v27h28v116h-55v-49l-70 69c6 8 12 16 17 24 17-3 33-4 49-4 69 0 137 23 193 69l70-70h-50v-55h116v28h27v116h-55v-50l-69 70c46 56 69 124 69 192 0 77-29 154-88 213s-136 88-213 88-154-29-212-88c-14-13-26-28-37-43-16 2-32 4-49 4-77 0-154-30-212-88-59-59-88-136-88-213s29-154 88-213c58-59 135-88 212-88 69 0 137 23 193 69zm-19 58c-48-48-111-72-174-72s-125 24-173 72c-49 48-73 111-73 174h1c0 63 24 126 72 174s110 72 173 72c7 0 14-1 21-1-16-38-24-78-24-118 0-77 30-154 89-212 31-32 67-54 106-69-5-7-11-14-18-20zm-97 408c35-12 69-32 97-60 48-48 72-111 72-174 0-37-8-73-24-106-35 11-69 31-97 60-49 48-73 111-73 173 0 37 8 73 25 107zm136-21c-31 31-68 54-106 68 5 7 11 14 18 20 48 48 110 72 173 72s126-24 174-72 72-111 72-174c0-62-24-125-72-173s-111-72-174-72h-20c15 38 23 78 23 118 0 77-29 154-88 213z"></path>
    </symbol>
    <symbol viewBox="0 0 24 20" id="hand">
        <path fill-rule="evenodd" clip-rule="evenodd"
              d="M8.27 1.266c.492-.41 1.16-.641 1.856-.641.696 0 1.364.23 1.856.64.492.41.769.967.769 1.548v5.312c0 .345-.336.625-.75.625-.415 0-.75-.28-.75-.625V2.812a.866.866 0 0 0-.33-.662 1.248 1.248 0 0 0-.795-.275c-.299 0-.585.099-.796.275a.866.866 0 0 0-.33.663v9.473c0 .283-.227.53-.555.604-.328.073-.674-.046-.844-.291L5.545 9.632a1.018 1.018 0 0 0-.29-.276 1.228 1.228 0 0 0-.393-.162 1.344 1.344 0 0 0-.854.093c-.128.062-.24.144-.33.242a.886.886 0 0 0-.194.328.787.787 0 0 0-.029.365c.02.122.067.24.142.347.01.015.02.03.028.045 1.53 2.688 2.71 4.407 3.972 5.461C8.802 17.083 10.102 17.5 12 17.5c.886 0 1.764-.145 2.583-.428a6.97 6.97 0 0 0 2.19-1.22 5.679 5.679 0 0 0 1.463-1.824c.339-.683.514-1.414.514-2.153V8.75a.866.866 0 0 0-.33-.663 1.248 1.248 0 0 0-.795-.274c-.299 0-.585.098-.796.274a.866.866 0 0 0-.33.663c0 .345-.335.625-.75.625-.414 0-.75-.28-.75-.625 0-.58.277-1.137.77-1.547.492-.41 1.16-.64 1.856-.64.696 0 1.363.23 1.856.64.492.41.769.967.769 1.547v3.125c0 .903-.214 1.797-.628 2.63a6.94 6.94 0 0 1-1.789 2.231 8.518 8.518 0 0 1-2.676 1.49A9.7 9.7 0 0 1 12 18.75c-2.244 0-3.944-.52-5.466-1.792-1.463-1.222-2.734-3.119-4.253-5.787a1.95 1.95 0 0 1-.314-.785 1.836 1.836 0 0 1 .066-.852c.09-.278.244-.538.453-.766.21-.228.472-.42.77-.563.3-.144.63-.237.971-.274.342-.038.69-.019 1.023.056.333.074.645.203.919.378.273.175.502.393.675.642l.656.947V2.812c0-.58.276-1.136.768-1.546Z"></path>
        <path fill-rule="evenodd" clip-rule="evenodd"
              d="M12.019 6.266c.492-.41 1.16-.641 1.856-.641.696 0 1.364.23 1.856.64.492.41.769.967.769 1.548v.937c0 .345-.336.625-.75.625S15 9.095 15 8.75v-.938a.866.866 0 0 0-.33-.662 1.248 1.248 0 0 0-.795-.275c-.298 0-.585.099-.796.275a.866.866 0 0 0-.329.662v.313c0 .345-.336.625-.75.625s-.75-.28-.75-.625v-.313c0-.58.277-1.136.769-1.546Z"></path>
    </symbol>
    <symbol viewBox="0 0 20 20" id="handpoint">
        <path fill-rule="evenodd" clip-rule="evenodd"
              d="M6.891 1.266a2.188 2.188 0 0 1 3.735 1.546v5.313a.625.625 0 1 1-1.25 0V2.812a.937.937 0 1 0-1.875 0v9.474a.625.625 0 0 1-1.167.313L4.621 9.632a.94.94 0 0 0-1.281-.345.937.937 0 0 0-.343 1.282l.024.045c1.274 2.688 2.258 4.407 3.31 5.461C7.335 17.083 8.419 17.5 10 17.5a5.625 5.625 0 0 0 5.625-5.625V8.75a.938.938 0 0 0-1.875 0 .625.625 0 1 1-1.25 0 2.188 2.188 0 0 1 4.374 0v3.125a6.875 6.875 0 0 1-6.874 6.875c-1.87 0-3.287-.52-4.556-1.792-1.218-1.222-2.278-3.119-3.544-5.787a2.188 2.188 0 0 1 3.803-2.164l.546.947V2.812c0-.58.231-1.136.641-1.546Z"></path>
        <path fill-rule="evenodd" clip-rule="evenodd"
              d="M10.016 6.266a2.187 2.187 0 0 1 3.734 1.546v.938a.625.625 0 1 1-1.25 0v-.938a.938.938 0 0 0-1.875 0v.313a.625.625 0 1 1-1.25 0v-.313c0-.58.23-1.136.64-1.546Z"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-thumbs-up" viewBox="0 0 24 24" id="handup">
        <path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-heart" viewBox="0 0 24 24" id="heart">
        <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-rotate-ccw" viewBox="0 0 24 24" id="history">
        <path d="M1 4v6h6"></path>
        <path d="M3.51 15a9 9 0 1 0 2.13-9.36L1 10"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-image" viewBox="0 0 24 24" id="image">
        <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
        <circle cx="8.5" cy="8.5" r="1.5"></circle>
        <path d="m21 15-5-5L5 21"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-moon" viewBox="0 0 24 24" id="light">
        <path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-external-link" viewBox="0 0 24 24" id="link">
        <path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6M15 3h6v6M10 14 21 3"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-list" viewBox="0 0 24 24" id="list">
        <path d="M8 6h13M8 12h13M8 18h13M3 6h.01M3 12h.01M3 18h.01"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-loader" viewBox="0 0 24 24" id="loader">
        <path d="M12 2v4M12 18v4M4.93 4.93l2.83 2.83M16.24 16.24l2.83 2.83M2 12h4M18 12h4M4.93 19.07l2.83-2.83M16.24 7.76l2.83-2.83"></path>
    </symbol>
    <symbol viewBox="0 0 1500 1500" id="loading">
        <path d="m1347.996 1095.252-61.005-35.221c-16.233-9.372-22.09-29.763-13.661-46.506 88.292-175.447 83.036-385.699-15.779-556.482-98.558-171.076-278.016-280.761-474.103-292.02C764.73 163.948 750 148.684 750 129.937V59.499c0-20.227 17.016-36.144 37.216-35.104 244.793 12.615 469.228 149.016 592.119 362.335 123.231 212.977 129.138 475.535 17.669 693.844-9.199 18.012-31.494 24.788-49.008 14.678z"></path>
    </symbol>
    <symbol viewBox="0 0 1313 1500" id="lock">
        <path d="M1171.875 562.5h-93.75V425.977C1078.125 192.774 890.625.586 657.422 0S234.375 188.965 234.375 421.875V562.5h-93.75C62.988 562.5 0 625.488 0 703.125v656.25C0 1437.012 62.988 1500 140.625 1500h1031.25c77.637 0 140.625-62.988 140.625-140.625v-656.25c0-77.637-62.988-140.625-140.625-140.625zM375 421.875c0-154.98 126.27-281.25 281.25-281.25s281.25 126.27 281.25 281.25V562.5H375V421.875zm796.875 937.5H140.625v-656.25h1031.25v656.25z"></path>
    </symbol>
    <symbol fill="none" viewBox="0 0 24 24" id="menu">
        <path d="M3 12h18M3 6h18M3 18h18" stroke="currentColor" stroke-width="2" stroke-linecap="round"
              stroke-linejoin="round"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-more-vertical" viewBox="0 0 24 24" id="more">
        <circle cx="12" cy="12" r="1"></circle>
        <circle cx="12" cy="5" r="1"></circle>
        <circle cx="12" cy="19" r="1"></circle>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-heart" viewBox="0 0 24 24" id="no-heart">
        <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
        <path clip-rule="evenodd"
              d="M2.636 1.695a.75.75 0 0 1 1.06.05l17.718 19.5a.75.75 0 0 1-1.11 1.01L2.586 2.754a.75.75 0 0 1 .05-1.06Z"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-edit" viewBox="0 0 24 24" id="pencil">
        <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
        <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-plus" viewBox="0 0 24 24" id="plus">
        <path d="M12 5v14M5 12h14"></path>
    </symbol>
    <symbol viewBox="0 0 1500 1500" id="refresh">
        <path d="m1416.548 83.452-152.827 152.827C1132.251 104.786 950.64 23.437 750 23.437c-388.98 0-706.57 305.678-725.654 689.921C23.353 733.333 39.478 750 59.476 750h82.163c18.612 0 34.022-14.508 35.077-33.088C193.831 414.987 443.71 175.781 750 175.781c158.681 0 302.218 64.228 406.096 168.123L997.518 502.485c-22.148 22.148-6.463 60.015 24.858 60.015h419.03c19.415 0 35.156-15.741 35.156-35.156v-419.03c0-31.321-37.869-47.007-60.015-24.861zM1440.524 750h-82.163c-18.612 0-34.022 14.508-35.077 33.088-17.115 301.925-266.994 541.131-573.284 541.131-158.681 0-302.218-64.228-406.096-168.123l158.578-158.581c22.148-22.148 6.463-60.015-24.858-60.015H58.594c-19.415 0-35.156 15.741-35.156 35.156v419.03c0 31.321 37.869 47.007 60.015 24.858L236.28 1263.72c131.47 131.493 313.084 212.842 513.721 212.842 388.983 0 706.57-305.678 725.654-689.921.993-19.975-15.132-36.642-35.13-36.642z"></path>
    </symbol>
    <symbol stroke="currentColor" fill="none" stroke-linecap="round" stroke-linejoin="round"
            class="css-i6dzq1" viewBox="0 0 24 24" id="sad">
        <circle cx="12" cy="12" r="10"></circle>
        <path d="M16 16s-1.5-2-4-2-4 2-4 2M9 9h.01M15 9h.01"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-search" viewBox="0 0 24 24" id="search">
        <circle cx="11" cy="11" r="8"></circle>
        <path d="m21 21-4.35-4.35"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-send" viewBox="0 0 24 24" id="send">
        <path d="M22 2 11 13M22 2l-7 20-4-9-9-4 20-7z"></path>
    </symbol>
    <symbol fill-rule="evenodd" viewBox="0 0 1000 1000" id="shemale">
        <path fill="#898d90" fill-rule="nonzero"
              d="m732 188 97-97h-73V36h139v28h28v139h-55v-73l-97 97c57 66 85 148 85 231 0 91-34 181-104 251-60 61-138 95-217 102v48h49v55h-49v50h-55v-50h-50v-55h50v-47c-84-5-166-39-230-103-69-70-104-160-104-251 0-82 28-164 84-230l-13-13-24 23-39-39 24-23-46-46v73H77V64h28V36h139v55h-73l46 46 14-15 39 39-14 15 13 13c66-58 149-87 232-87s165 29 231 86zm-19 57c-58-58-135-88-212-88s-153 30-212 88c-59 59-88 136-88 213 0 76 29 153 88 212s135 88 212 88 154-29 212-88c59-59 88-136 88-212 0-77-29-154-88-213z"></path>
    </symbol>
    <symbol fill="currentColor" viewBox="0 0 24 24" id="skype">
        <path d="M13.31 20.4a8.5 8.5 0 0 1-9.71-9.71 5.25 5.25 0 0 1 7.09-7.09 8.5 8.5 0 0 1 9.71 9.71 5.25 5.25 0 0 1-7.09 7.09Zm-1.257-3.244h-.04c2.872 0 4.303-1.386 4.303-3.243 0-1.198-.551-2.471-2.726-2.958l-1.983-.44c-.755-.172-1.622-.4-1.622-1.115s.62-1.213 1.724-1.213c2.23 0 2.027 1.528 3.131 1.528.576 0 1.093-.342 1.093-.93 0-1.37-2.197-2.4-4.056-2.4-2.021 0-4.173.859-4.173 3.144 0 1.098.394 2.27 2.56 2.813l2.689.671c.816.202 1.018.659 1.018 1.072 0 .687-.684 1.358-1.918 1.358-2.417 0-2.078-1.857-3.374-1.857-.58 0-1.003.398-1.003.971 0 1.114 1.352 2.598 4.377 2.598Z"></path>
    </symbol>
    <symbol viewBox="0 0 32 32" id="star">
        <path d="m16.8 1.92 4.224 8.608 9.504 1.376c.48.064.8.512.736.992a.828.828 0 0 1-.288.544l-6.848 6.656 1.632 9.44c.096.48-.224.928-.704 1.024a.985.985 0 0 1-.608-.096L16 26.016l-8.48 4.448c-.448.224-.96.064-1.184-.352a.923.923 0 0 1-.096-.576l1.6-9.44-6.848-6.688A.9.9 0 0 1 .96 12.16c.16-.128.32-.224.512-.256l9.504-1.376L15.2 1.92a.911.911 0 0 1 1.184-.416c.192.096.32.256.416.416zm2.848 9.792L16 4.288l-3.648 7.392a.934.934 0 0 1-.672.512l-8.192 1.184 5.888 5.76c.224.192.352.48.288.8l-1.408 8.16 7.328-3.84c.256-.16.544-.16.832-.032l7.328 3.872-1.408-8.16a.777.777 0 0 1 .256-.768l5.92-5.792-8.192-1.184c-.288-.032-.512-.224-.672-.48z"></path>
    </symbol>
    <symbol fill-rule="evenodd" viewBox="0 0 1000 1000" id="straight">
        <path fill="#898d90" fill-rule="nonzero"
              d="M345 735v92l32-32 39 38-79 80-19-20-20 20-79-80 39-38 32 32v-92c-69-7-132-38-178-84-53-53-86-126-86-206 0-81 33-154 86-207 52-52 125-85 206-85 55 0 107 16 152 43 50-37 110-55 170-55 65 0 131 22 184 66l36-39-41-42 39-39 40 40 35-39 41 37-38 41 37 37-39 39-35-35-36 39c46 54 68 120 68 187 0 74-28 149-85 206s-132 85-206 85c-53 0-106-14-152-43-41 30-90 49-143 54zm-27-54c45 0 87-13 123-35l-7-7c-57-57-86-132-86-206 0-72 26-143 78-199-32-16-69-26-108-26-66 0-125 27-168 69-42 43-69 102-69 168 0 65 27 124 69 167 43 43 102 69 168 69zm167-70c43-42 69-101 69-166 0-66-26-125-69-168-4-4-8-8-13-11-46 46-69 106-69 167 0 60 23 121 70 167 4 4 8 8 12 11zm124-166c0 76-29 146-78 198 34 17 71 26 109 26 60 0 121-23 167-69s69-107 69-167c0-61-23-121-69-168-46-46-107-69-167-69-43 0-86 12-124 35 3 2 5 5 8 7 52 53 85 126 85 207z"></path>
    </symbol>
    <symbol fill="currentColor" viewBox="0 0 24 24" id="telega">
        <path d="M12.001 22c-5.523 0-10-4.477-10-10s4.477-10 10-10 10 4.477 10 10-4.477 10-10 10Zm-3.11-8.83.013-.007.87 2.87c.112.311.266.367.453.341.188-.025.287-.126.41-.244l1.188-1.148 2.55 1.888c.466.257.801.124.917-.432l1.658-7.822c.183-.728-.139-1.02-.703-.788l-9.733 3.76c-.664.266-.66.638-.12.803l2.497.78Z"></path>
    </symbol>
    <symbol fill="none" viewBox="0 0 30 25" id="tg">
        <path d="M27.95.102.782 10.59a.339.339 0 0 0-.047.022c-.22.125-1.758 1.063.41 1.904l.023.008 6.47 2.085a.358.358 0 0 0 .298-.036L23.98 4.586a.352.352 0 0 1 .129-.049c.223-.037.866-.106.46.41-.46.584-11.421 10.38-12.638 11.467a.368.368 0 0 0-.12.244l-.532 6.312a.413.413 0 0 0 .166.331.404.404 0 0 0 .479-.036l3.844-3.427a.358.358 0 0 1 .447-.022l6.706 4.857.022.014c.162.1 1.915 1.118 2.422-1.155l4.629-21.955c.006-.07.069-.834-.48-1.286-.575-.472-1.389-.234-1.511-.208a.354.354 0 0 0-.053.02Z"
              fill="#fff"></path>
    </symbol>
    <symbol fill="none" viewBox="0 0 72 54" id="tikporn">
        <path d="M41.78 9.903H25.99v31.264h-7.163V9.903H3.01V2.979h38.77v6.924Z"
              fill="url(#tikporn_a)"></path>
        <path d="M72 31.79c0 1.58-.202 2.992-.606 4.234-.404 1.243-.956 2.344-1.654 3.303-.68.94-1.47 1.748-2.37 2.423-.9.675-1.845 1.225-2.837 1.651-.974.426-1.966.737-2.976.932-.992.195-1.929.293-2.81.293H42.543v-6.924h16.202c.919-.07 1.745-.248 2.48-.532a6.138 6.138 0 0 0 1.929-1.199 5.175 5.175 0 0 0 1.24-1.784c.294-.71.44-1.51.44-2.397v-3.142a8.855 8.855 0 0 0-.578-2.397 5.533 5.533 0 0 0-1.212-1.864 5.092 5.092 0 0 0-1.819-1.198c-.716-.302-1.543-.453-2.48-.453H42.6c-.955 0-1.68.24-2.176.719-.496.48-.744 1.172-.744 2.077V54h-7.164V25.532c0-1.775.33-3.285.992-4.527.68-1.243 1.515-2.246 2.507-3.01a9.961 9.961 0 0 1 3.279-1.65c1.176-.356 2.26-.533 3.251-.533h16.202c1.617 0 3.068.204 4.354.612 1.286.39 2.416.924 3.39 1.598.991.657 1.827 1.42 2.507 2.29.698.87 1.267 1.785 1.708 2.743.46.941.79 1.9.992 2.876.202.96.303 1.864.303 2.717v3.142Z"
              fill="url(#tikporn_b)"></path>
        <path d="M38.769 6.924H22.98v31.264h-7.164V6.924H0V0h38.769v6.924Z" fill="#fff"></path>
        <path d="M68.99 28.811c0 1.58-.203 2.992-.607 4.234-.404 1.243-.955 2.344-1.653 3.303-.68.94-1.47 1.748-2.37 2.423-.9.675-1.846 1.225-2.838 1.651-.973.426-1.965.737-2.976.932-.992.195-1.928.293-2.81.293H39.534v-6.924h16.202c.918-.07 1.745-.248 2.48-.532a6.138 6.138 0 0 0 1.928-1.199 5.175 5.175 0 0 0 1.24-1.784c.294-.71.441-1.51.441-2.397V25.67a8.855 8.855 0 0 0-.578-2.397 5.533 5.533 0 0 0-1.213-1.864 5.094 5.094 0 0 0-1.818-1.199c-.717-.301-1.543-.452-2.48-.452H39.589c-.955 0-1.68.24-2.177.719-.496.48-.744 1.172-.744 2.077V51.02h-7.164V22.553c0-1.775.33-3.285.992-4.527.68-1.243 1.516-2.246 2.508-3.01a9.961 9.961 0 0 1 3.279-1.65c1.175-.356 2.259-.533 3.25-.533h16.203c1.616 0 3.068.204 4.353.612 1.286.39 2.416.923 3.39 1.598.992.657 1.827 1.42 2.507 2.29.698.87 1.267 1.785 1.708 2.743.46.941.79 1.9.992 2.876.202.96.303 1.864.303 2.717v3.142Z"
              fill="#fff"></path>
        <defs>
            <linearGradient id="tikporn_a" x1="37.505" y1="2.979" x2="37.505" y2="54"
                            gradientUnits="userSpaceOnUse">
                <stop stop-color="#B845FF"></stop>
                <stop offset=".332" stop-color="#756CFA"></stop>
                <stop offset=".556" stop-color="#577CF7"></stop>
                <stop offset="1" stop-color="#00BEE7"></stop>
            </linearGradient>
            <linearGradient id="tikporn_b" x1="37.505" y1="2.979" x2="37.505" y2="54"
                            gradientUnits="userSpaceOnUse">
                <stop stop-color="#B845FF"></stop>
                <stop offset=".332" stop-color="#756CFA"></stop>
                <stop offset=".556" stop-color="#577CF7"></stop>
                <stop offset="1" stop-color="#00BEE7"></stop>
            </linearGradient>
        </defs>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-trash" viewBox="0 0 24 24" id="trash">
        <path d="M3 6h18M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
    </symbol>
    <symbol fill="none" viewBox="0 0 70 65" id="triangles">
        <path d="m45.056 25.229-22.597 38.98L0 25.309l45.057-.08ZM69.982 20.166 53.767 29.53l-.036-18.667 16.25 9.302ZM36.01 0l9.334 16.233H26.675L36.01 0Z"
              fill="#fff"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-upload-cloud" viewBox="0 0 24 24" id="upload">
        <path d="m16 16-4-4-4 4M12 12v9"></path>
        <path d="M20.39 18.39A5 5 0 0 0 18 9h-1.26A8 8 0 1 0 3 16.3"></path>
        <path d="m16 16-4-4-4 4"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-user-plus" viewBox="0 0 24 24" id="user-add">
        <path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
        <circle cx="8.5" cy="7" r="4"></circle>
        <path d="M20 8v6M23 11h-6"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-user" viewBox="0 0 24 24" id="user">
        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
        <circle cx="12" cy="7" r="4"></circle>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-users" viewBox="0 0 24 24" id="users">
        <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
        <circle cx="9" cy="7" r="4"></circle>
        <path d="M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"></path>
    </symbol>
    <symbol fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" class="feather feather-video" viewBox="0 0 24 24" id="video">
        <path d="m23 7-7 5 7 5V7z"></path>
        <rect x="1" y="5" width="15" height="14" rx="2" ry="2"></rect>
    </symbol>
</svg>

</body>
</html>
