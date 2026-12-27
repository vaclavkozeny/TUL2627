---
title: "{{ with findRE `[1-9]\d*` .File.ContentBaseName 1 }}{{ index . 0 }}. {{ end }}"
weight: {{ with findRE `[1-9]\d*` .File.ContentBaseName 1 }}{{ index . 0 }}{{ else }}1000{{ end }}
hotovo: false
---
