{% set pageTitle = page.title || config.subtitle || '' %}
{% if is_archive() %}
  {% set pageTitle = _p('archive_title') %}
{% endif %}
{% if is_tag() %}
  {% set pageTitle = __('tag_title') + ': ' + page.tag %}
{% endif %}
{% if is_category() %}
  {% set pageTitle = __('category_title') + ': ' + page.category %}
{% endif %}
{% if is_month() %}
  {% set pageTitle = pageTitle + ': ' + page.month + '/' + page.year %}
{% endif %}
{% if is_year() %}
  {% set pageTitle = pageTitle + ': ' + page.year %}
{% endif %}
{% set pageTitle = pageTitle + ' [ ' + config.title + ' ]' %}
<!doctype html>
<html lang="{{ config.language }}">
<head>
  <meta http-equiv="Content-Type" content="text/html" charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <script src="//cdn.bootcss.com/pace/1.0.2/pace.min.js"></script>
  <link href="//cdn.bootcss.com/pace/1.0.2/themes/pink/pace-theme-flash.css" rel="stylesheet">
  <style>
      .pace .pace-progress {
          background: #1E92FB; /*进度条颜色*/
          height: 3px;
      }
      .pace .pace-progress-inner {
           box-shadow: 0 0 10px #1E92FB, 0 0 5px     #1E92FB; /*阴影颜色*/
      }
      .pace .pace-activity {
          border-top-color: #1E92FB;    /*上边框颜色*/
          border-left-color: #1E92FB;    /*左边框颜色*/
      }
  </style>
  {% if config.author %}
  <meta name="author" content="{{config.author}}">
  {% endif %}
  {% if config.keywords || theme.keywords %}
  <meta name="keywords" content="{{config.keywords || theme.keywords}}">
  {% endif %}
  {% set metaDescription = trim(strip_html(page.description || page.excerpt || page.content || config.description)) %}
  {% if metaDescription.length > 200 %}
    <meta name="description" content="{{ truncate( metaDescription, {length: 200}) }}">
  {% else %}
    <meta name="description" content="{{ metaDescription }}">
  {% endif %}
  <title>{{ pageTitle }}</title>
  {% if config.feed || theme.feed %}
    {{ feed_tag(config.feed.path || theme.feed.path, {title: config.title, type: config.feed.type || theme.feed.type}) }}
  {% endif %}
  {% if config.favicon || theme.favicon%}
    {{ favicon_tag(config.favicon || theme.favicon) }}
  {% endif %}
  {% if theme.stylesheets !== undefined && theme.stylesheets.length > 0 %}
  {{ css(theme.stylesheets) }}
  {% endif %}
</head>
