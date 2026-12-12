<h6 class="entry-category is-xsmall">
	<?php echo get_the_category_list( __( ', ', 'flatsome' ) ) ?>
</h6>

<?php
if ( is_single() ) {
	echo '<h1 class="entry-title">' . get_the_title() . '</h1>';
} else {
	echo '<h2 class="entry-title"><a href="' . get_the_permalink() . '" rel="bookmark" class="plain">' . get_the_title() . '</a></h2>';
}
?>

<div class="entry-divider is-divider small"></div>

<?php
$single_post = is_singular( 'post' );?>
<div class="more-info">
							<?php if($show_category !== 'false') { ?>
						<span class="cat-label <?php if($show_category == 'label') echo 'tag-label'; ?> is-xxsmall op-7 uppercase"><i class="fa fa-folder"></i>
					<?php
						foreach((get_the_category()) as $cat) {
						echo $cat->cat_name . ' ';
					}
					?>
					</span>
					<span class="dem-luot"><i class="fa fa-eye"></i>
					<?php echo getPostViews(get_the_ID()); ?></span>
						<span class="post-meta is-small op-8"><i class="fa fa-clock-o"></i><?php the_date(); ?></span>
					<?php } ?>


					</div>
