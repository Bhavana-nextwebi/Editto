$(function () {
  "use strict";

  $(function () {
    let cards = gsap.utils.toArray(".cards .card-item");

    let stickDistance = 0;

    let firstCardST = ScrollTrigger.create({
      trigger: cards[0],
      start: "center center",
    });

    let lastCardST = ScrollTrigger.create({
      trigger: cards[cards.length - 1],
      start: "bottom bottom",
    });

    cards.forEach((card, index) => {
      var scale = 1 - (cards.length - index) * 0.025;
      let scaleDown = gsap.to(card, {
        scale: scale,
        "transform-origin": '"50% ' + (lastCardST.start + stickDistance) + '"',
      });

      ScrollTrigger.create({
        trigger: card,
        start: "center center",
        end: () => lastCardST.start + stickDistance,
        pin: true,
        pinSpacing: false,
        ease: "none",
        animation: scaleDown,
        toggleActions: "restart none none reverse",
      });
    });
  });

  var testim = new Swiper(".testimonials-ds .testim-swiper", {
    slidesPerView: 1,
    spaceBetween: 30,
    speed: 1500,
    autoplay: {
      delay: 5000,
    },
    loop: true,
    pagination: {
      el: ".swiper-pagination",
      clickable: true,
    },
  });

  var workSlider = new Swiper(".our-work-slider .work-slider", {
    slidesPerView: "auto",
    spaceBetween: 30,
    speed: 2000,
    autoplay: {
      delay: 0,
    },
    loop: true,
    pagination: {
      el: ".our-work-slider .swiper-pagination",
      clickable: true,
    },
  });
});


// Initialize all Swiper sliders

var Reelsswiper = new Swiper('.work-slider-reels', {
    slidesPerView: "auto",
    spaceBetween: 30,
    speed: 2000,
    autoplay: {
       delay: 2000,
       disableOnInteraction: false,
    },
    loop: true,

    // Navigation configuration
    navigation: {
        nextEl: '.work-prev',
        prevEl: '.work-next',
    },

    pagination: {
        el: ".our-work-slider .swiper-pagination",
        clickable: true,
    },

    breakpoints: {
        360: {
            slidesPerView: 1,
            spaceBetween: 15,
        },
        576: {
            slidesPerView: 1,
            spaceBetween: 20,
        },
        768: {
            slidesPerView: 3,
            spaceBetween: 20,
        },
        991: {
            slidesPerView: 4,
            spaceBetween: 20,
        },
        1024: {
            slidesPerView: 4,
            spaceBetween: 25,
        },
        1280: {
            slidesPerView: 4,
            spaceBetween: 30,
        },
    },
});
document.addEventListener("DOMContentLoaded", function () {
  var advanceSwipper = new Swiper(".work-slider-advanced", {
    slidesPerView: "auto",
    spaceBetween: 30,
    speed: 2000,
    autoplay: {
      delay: 0,
      disableOnInteraction: false,
    },
    loop: true,
    pagination: {
      el: ".our-work-slider .swiper-pagination",
      clickable: true,
      },
      breakpoints: {
          360: {
              slidesPerView: 1, // Mobile
              spaceBetween: 15,
          },
          576: {
              slidesPerView: 3, // Tablet
              spaceBetween: 20,
          },
          768: {
              slidesPerView: 3, // Tablet
              spaceBetween: 20,
          },
          991: {
              slidesPerView: 4, // Tablet
              spaceBetween: 20,
          },
          1024: {
              slidesPerView: 4, // Small desktop
              spaceBetween: 25,
          },
          1280: {
              slidesPerView: 4, // Large desktop
              spaceBetween: 30,
          },
      },
  });
});



 document.addEventListener("shown.bs.tab", function (event) {
  const targetId = event.target.getAttribute("data-bs-target");
  if (targetId === "#advanced") {
    new Swiper(".work-slider-advanced", {
      slidesPerView: "auto",
      spaceBetween: 30,
      speed: 2000,
      autoplay: {
        delay: 2000,
        disableOnInteraction: false,
      },
      loop: true,
      pagination: {
        el: ".work-slider-advanced .swiper-pagination",
        clickable: true,
        },
        breakpoints: {
            360: {
                slidesPerView: 2, // Mobile
                spaceBetween: 15,
            },
            576: {
                slidesPerView: 3, // Tablet
                spaceBetween: 20,
            },
            768: {
                slidesPerView: 3, // Tablet
                spaceBetween: 20,
            },
            991: {
                slidesPerView: 4, // Tablet
                spaceBetween: 20,
            },
            1024: {
                slidesPerView: 4, // Small desktop
                spaceBetween: 25,
            },
            1280: {
                slidesPerView: 4, // Large desktop
                spaceBetween: 30,
            },
        },
       
    });
  } else if (targetId === "#podcast") {
    new Swiper(".work-slider-podcast", {
      slidesPerView: "auto",
      spaceBetween: 30,
      speed: 2000,
      autoplay: {
        delay: 1000,
        disableOnInteraction: false,
      },
      loop: true,
      pagination: {
        el: ".work-slider-podcast .swiper-pagination",
        clickable: true,
      },
        breakpoints: {
            360: {
                slidesPerView: 2, // Mobile
                spaceBetween: 15,
            },
            576: {
                slidesPerView: 3, // Tablet
                spaceBetween: 20,
            },
            768: {
                slidesPerView: 3, // Tablet
                spaceBetween: 20,
            },
            991: {
                slidesPerView: 4, // Tablet
                spaceBetween: 20,
            },
            1024: {
                slidesPerView: 4, // Small desktop
                spaceBetween: 25,
            },
            1280: {
                slidesPerView: 4, // Large desktop
                spaceBetween: 30,
            },
        },
    });
  } else if (targetId === "#digital") {
    new Swiper(".work-slider-digital", {
      slidesPerView: "auto",
      spaceBetween: 30,
      speed: 2000,
      autoplay: {
        delay: 1000,
        disableOnInteraction: false,
      },
      loop: true,
      pagination: {
        el: ".work-slider-digital .swiper-pagination",
        clickable: true,
        },
        breakpoints: {
            360: {
                slidesPerView: 2, // Mobile
                spaceBetween: 15,
            },
            576: {
                slidesPerView: 3, // Tablet
                spaceBetween: 20,
            },
            768: {
                slidesPerView: 2, // Tablet
                spaceBetween: 20,
            },
            991: {
                slidesPerView: 4, // Tablet
                spaceBetween: 20,
            },
            1024: {
                slidesPerView: 4, // Small desktop
                spaceBetween: 25,
            },
            1280: {
                slidesPerView: 4, // Large desktop
                spaceBetween: 30,
            },
        },
    });
  }
});
var packageSwiper = new Swiper(".package-swiper", {
    slidesPerView: 4,
    spaceBetween: 30,
    speed: 1200,
    grabCursor: true,
    pagination: {
        el: ".swiper-pagination",
        clickable: true,
    },
    navigation: {
        nextEl: ".swiper-button-next",
        prevEl: ".swiper-button-prev",
    },
    breakpoints: {
        320: {
            slidesPerView: 1,
            spaceBetween: 10,
            enabled: false, // Disable swiper functionality
        },
        481: {
            slidesPerView: 1,
            spaceBetween: 10,
            enabled: true, // Enable swiper above 480px
        },
        576: {
            slidesPerView: 1,
            spaceBetween: 15,
        },

        768: {
            slidesPerView: 2,
            spaceBetween: 20,
        },
        992: {
            slidesPerView: 2,
            spaceBetween: 20,
        },
        1200: {
            slidesPerView: 3,
            spaceBetween: 30,
        },
    },
});







