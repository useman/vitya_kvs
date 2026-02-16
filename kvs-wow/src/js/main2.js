function openSearch() {
    const headerSearch = document.querySelector('.header-search');
    const headerSearchClose = document.querySelector('.header-search .icon-close');
    const headerSearchOpen = document.querySelector('.header-search .icon-open');
    const searchButton = document.querySelector('.search-button');
    const search = document.querySelector('.search');
    const input = search.querySelector('#search');

    const body = document.querySelector('body');

    if (!headerSearchClose) return;
    headerSearchClose.addEventListener('click', () => {
        search.classList.remove('show');
        body.classList.remove('no-overflow')
    });

    headerSearch.addEventListener('click', (e) => {
        if (e.target.classList.contains('icon-open')) {
            search.classList.add('show');
            headerSearchOpen.classList.add('hidden');
            headerSearchClose.classList.remove('hidden');
            body.classList.add('no-overflow')
        }
    });

    body.addEventListener('click', (e) => {
        const et = e.target;

        if (
            et !== search &&
            et !== headerSearch &&
            et !== headerSearchOpen &&
            et !== input &&
            et !== searchButton &&
            !et.closest('.search .search-clear')
        ) {
            search.classList.remove('show');
            headerSearchOpen.classList.remove('hidden');
            headerSearchClose.classList.add('hidden');
        }
    });
}
openSearch();

// function hideHeader() {
//     const header = document.querySelector('.header');
//     const search = document.querySelector('.search');

//     let scroll = 0;
//     window.onscroll = onScroll;

//     function onScroll() {
//         const top = window.pageYOffset;
//         if (scroll > top) {
//             header.classList.remove('hide');
//             search.classList.remove('show');
//         } else {
//             if (window.pageYOffset > 130) {
//                 header.classList.add('hide');
//             }
//         }
//         scroll = top;
//     }
// }
// hideHeader();

function swiper() {
    const swiperPrev = document.getElementById('swiperPrev');
    const swiperNext = document.getElementById('swiperNext');
    if (!swiperPrev) {
        return
    }
    swiperPrev.addEventListener('click', () => {
        myImageSlider.slidePrev();
    });
    swiperNext.addEventListener('click', () => {
        myImageSlider.slideNext();
    });



    let myImageSlider = new Swiper('.image-slider', {

        slideClass: 'swiper-slide',
        navigation: {
            nextEl: '.swiper-button-next',
            prevEl: '.swiper-button-prev'
        },
        scrollbar: {
            el: '.swiper-scrollbar',
            draggable: true
        },
        simulateTouch: true,
        grabCursor: true,
        keyboard: {
            enabled: true,
            onlyInViewport: true,
            pageUp: true,
            pageDown: true
        },
        mousewheel: {
            sensitivity: 1,
            thresholdDelta: 1,
            forceToAxis: true
        },
        slidesPerView: "auto",
        spaceBetween: 10,
        initialSlide: 0,
        freeMode: true,
    });

    swiperPrev.addEventListener('click', () => {
        myImageSlider1.slidePrev();
    });
    swiperNext.addEventListener('click', () => {
        myImageSlider1.slideNext();
    });

    var myImageSlider1 = new Swiper(".image-slider1", {
        slideClass: 'swiper-slide',
        navigation: {
            nextEl: '.swiper-button-next',
            prevEl: '.swiper-button-prev'
        },
        slidesPerView: 2.5,
        spaceBetween: 10,
        scrollbar: {
            el: '.swiper-scrollbar',
            draggable: true
        },
        breakpoints: {
            640: {
                slidesPerView: 5,
            }
        }
    });

    let myImageSlider11 = new Swiper('.image-slider12', {

        slideClass: 'swiper-slide',
        navigation: {
            nextEl: '.swiper-button-next',
            prevEl: '.swiper-button-prev'
        },
        scrollbar: {
            el: '.swiper-scrollbar',
            draggable: true
        },
        simulateTouch: true,
        grabCursor: true,
        keyboard: {
            enabled: true,
            onlyInViewport: true,
            pageUp: true,
            pageDown: true
        },
        mousewheel: {
            sensitivity: 1,
            thresholdDelta: 1,
            forceToAxis: true
        },
        slidesPerView: "auto",
        slidesPerView: 2.5,
        spaceBetween: 10,
        initialSlide: 0,
        freeMode: true,
        breakpoints: {
            640: {
                slidesPerView: 5,
            }
        }
    });
}
swiper();
