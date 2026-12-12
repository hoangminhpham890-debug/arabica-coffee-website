<?php
/* * Allow SVG Upload * */
function allow_svgs_upload_mimes( $file_types ) {	
	$new_filetypes = array();
	$new_filetypes['svg'] = 'image/svg';
	$file_types = array_merge($file_types, $new_filetypes );
	return $file_types; 
}add_filter( 'upload_mimes', 'allow_svgs_upload_mimes', 99 );

/* * Theme Setup * */
function cells_rhe_theme_setup() {
	wp_enqueue_style ( 'fontawsome', get_stylesheet_directory_uri() . '/assets/css/all.min.css' );		
	wp_enqueue_style ( 'apps', get_stylesheet_directory_uri() . '/assets/css/apps.css' );		
	wp_enqueue_script( 'slick', get_stylesheet_directory_uri() . '/assets/js/slick.min.js', array('jquery'),'',true  );	
	wp_enqueue_script( 'apps', get_stylesheet_directory_uri() . '/assets/js/apps.js', array('jquery'),'',true  );	
}add_action('wp_enqueue_scripts', 'cells_rhe_theme_setup');

/** Rename product data tabs **/
add_filter( 'woocommerce_product_tabs', 'wc_rename_tabs', 98 );
function wc_rename_tabs( $tabs ) {

	$tabs['description']['title'] = __( '<i class="fal fa-info-circle"></i>&nbsp;Thông tin dịch vụ' );// Rename the description tab
	//$tabs['reviews']['title'] = __( 'Ratings' );				// Rename the reviews tab
	//$tabs['additional_information']['title'] = __( 'Product Data' );	// Rename the additional information tab
	return $tabs;
}