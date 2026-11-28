main:
	rm -f main.pdf && typst compile main.typ -j 4

clean:
	rm -f main.pdf

# 可选：把每页导出为 PNG 便于预览（1x = 96 DPI）
preview:
	rm -rf preview && mkdir -p preview && typst compile --format png --ppi 110 main.typ "preview/page-{p}.png"

.PHONY: main clean preview
