<?php
/*
 *	Custom Navigation
 */
  
function shostvn_ux_builder_element(){
    add_ux_builder_shortcode('shostvn_custom_nav', array(
        'name'      => __( 'Menu', 'ux-builder' ),
        'category'  => __('Shost Element'),
		'thumbnail' => get_stylesheet_directory_uri() . '/assets/img/builder/ux_menu.svg',
        'priority'  => -2,
		'wrap'      => false,
        'options' => array(
            'name' => array(
				'type' => 'textfield',
				'heading' => __( 'Menu Name', 'flatsome' ),
				'full_width' => true,
				'default' => '',
			),
			'advanced_options' => require __DIR__ . '/commons/advanced.php',
        ),		
    ));
}
add_action('ux_builder_setup', 'shostvn_ux_builder_element');

function print_menu_shortcode($atts, $content = null) {
	extract(
		shortcode_atts(array( 
			'name' => '',
			'class' => '' )
		, $atts)
	);
	return wp_nav_menu( array( 'menu' => $name, 'menu_class' => $class, 'echo' => false ) );
}

add_shortcode('shostvn_custom_nav', 'print_menu_shortcode');