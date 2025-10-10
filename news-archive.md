---
layout: default
permalink: news
---

# Архив Новостей

{% assign news_items = site.news_items %}

{% if news_items.size > 0 %}
  {% for news in news_items %}
<div class="card">
      <div class="card-header">{{ news.date }} - {{ news.source }}</div>
      <div class="card-content" style="white-space: pre-line;;">
        <div class="inner">
            {{ news.content }}
        </div>
      </div>
</div>
    {% unless forloop.last %}{% endunless %}
  {% endfor %}
{% else %}
  <p>Новостей пока нет.</p>
{% endif %}