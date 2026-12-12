<?php
add_action('admin_enqueue_scripts', 'fs_admin_theme_style');
function fs_admin_theme_style() {    
    if (is_admin()) {
        echo '    <style>#flatsome-notice { display: none; }
            #woocommerce-embedded-root {display: none;}
</style>';
    }
}
add_filter( 'use_widgets_block_editor', '__return_false' );
add_filter('use_block_editor_for_post', '__return_false');

require_once get_stylesheet_directory().'/inc/init.php';