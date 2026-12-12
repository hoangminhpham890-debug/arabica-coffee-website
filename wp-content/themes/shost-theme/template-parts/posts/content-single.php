<div class="entry-content single-page">

	<?php the_content(); ?>
	<?php
	 wp_link_pages( array(
	 'before' => '<div class="page-links">' . __( 'Pages:', 'flatsome' ),
	 'after'  => '</div>',
	 ) );
	?>
	<div class="xem-them">
		<span class="tieu-de-xem-them">Xem thêm</span>
		<ul class="list-news">
			<?php 
    $postquery = new WP_Query(array('posts_per_page' => 5, 'orderby' => 'rand'));
    if ($postquery->have_posts()) {
    while ($postquery->have_posts()) : $postquery->the_post();
    $do_not_duplicate = $post->ID;
?>
			<li>
				<a href="<?php the_permalink();?>"><?php the_title();?></a>
			</li>

			<?php endwhile; }  wp_reset_postdata(); ?>  </ul>

	</div>

	<?php if ( get_theme_mod( 'blog_share', 1 ) ) {
 // SHARE ICONS
 echo '<div class="blog-share text-center">';
 echo '<div class="is-divider medium"></div>';
 echo do_shortcode( '[share]' );
 echo '</div>';
 } ?>
</div><!-- .entry-content2 -->

<?php if ( get_theme_mod( 'blog_single_footer_meta', 1 ) ) : ?>
<footer class="entry-meta text-<?php echo get_theme_mod( 'blog_posts_title_align', 'center' ); ?>">
	<?php
		/* translators: used between list items, there is a space after the comma */
		$category_list = get_the_category_list( __( ' ', 'flatsome' ) );

		/* translators: used between list items, there is a space after the comma */
		$tag_list = get_the_tag_list( '', __( ' ', 'flatsome' ) );


		// But this blog has loads of categories so we should probably display them here.
		if ( '' != $tag_list ) {
			$meta_text = __( '<div class="danh-muc"><span class="title">Danh mục:</span> %1$s</div><div class="the-tim-kiem"><span class="title">Từ khóa:</span> %2$s</div>', 'flatsome' );
		} else {
			$meta_text = __( '<div class="danh-muc"><span class="title">Danh mục:</span>  %1$s</div>', 'flatsome' );
		}

		printf( $meta_text, $category_list, $tag_list, get_permalink(), the_title_attribute( 'echo=0' ) );
	?>
</footer><!-- .entry-meta -->
<?php endif; ?>
<?php if ( get_theme_mod( 'blog_author_box', 1 ) ) : ?>
<div class="entry-author author-box">
	<div class="flex-row align-top">
		<div class="flex-col mr circle">
			<div class="blog-author-image">
				<?php
 $user = get_the_author_meta( 'ID' );
 echo get_avatar( $user, 90 );
 ?>
			</div>
		</div><!-- .flex-col -->
		<div class="flex-col flex-grow">
			<h5 class="author-name uppercase pt-half">
				<?php echo esc_html( get_the_author_meta( 'display_name' ) ); ?>
			</h5>
			<p class="author-desc small"><?php echo esc_html( get_the_author_meta( 'user_description' ) ); ?></p>
		</div><!-- .flex-col -->
	</div>
</div>
<?php endif; ?>

<?php if ( get_theme_mod( 'blog_single_next_prev_nav', 1 ) ) :
 flatsome_content_nav( 'nav-below' );
endif; ?>
<div class="entry-header-text entry-header-text-top text-left pt-0 pb-0 widget">
<h4 class="mb-0">Tin liên quan</h4>
</div>
<?php
/*
 * Code hiển thị bài viết liên quan trong cùng 1 category
 */
	$categories = get_the_category(get_the_ID());
	$category_ids = array();
    foreach($categories as $individual_category) $category_ids[] = $individual_category->term_id;
	echo flatsome_apply_shortcode( 'blog_posts', array(
		'type'        		=> 'slider',
		'style'       		=> 'normal',
		'slider_nav_style'	=> 'circle',
		'image_width' 		=> '100%',
		'image_height'		=> '100%',
		'image_size'		=> 'original',
		'depth'       		=> get_theme_mod( 'blog_posts_depth', 0 ),
		'depth_hover' 		=> get_theme_mod( 'blog_posts_depth_hover', 0 ),
		'text_align'  		=> get_theme_mod( 'blog_posts_title_align', 'center' ),		
		'excerpt'			=> 'false',
		'columns'     		=> '3',
		'col_spacing'		=> 'small',
		'show_date'   		=> get_theme_mod( 'blog_badge', 1 ) ? 'true' : 'false',
		'text_bg'			=> 'rgb(34, 69, 129)',
		'text_color'		=> 'dark',
		'cat'         		=> $category_ids,
		'class'				=> 'entry-content pt-0 pb-0',
	) );
?>