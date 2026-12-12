( function( $ ) {
	"use strict";
	$('.team-member').slick({
		lazyLoad: 'ondemand',
		dots: false,
		autoplay: true,
		infinite: true,
		speed: 300,
		arrows: true,		
		slidesToShow: 3,
		slidesToScroll: 1,
		responsive: [
		  {
			breakpoint: 1224,
			settings: {
			  slidesToShow: 3,
			  slidesToScroll: 1
			}
		  },
		  {
			breakpoint: 1080,
			settings: {
			  slidesToShow: 3,
			  slidesToScroll: 1
			}
		  },
		  {
			breakpoint: 768,
			settings: {
			  slidesToShow: 2,
			  slidesToScroll: 1,
			}
		  },
		  {
			breakpoint: 480,
			settings: {
			  slidesToShow: 1,
			  slidesToScroll: 1,
			  centerMode: true,
			}
		  }
		]
	  });
  
} )( jQuery );