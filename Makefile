# ===== 变量 =====
YEAR := $(shell date +%Y)
HUGO := hugo

.PHONY: help new-post new-incident new-policy pic2webp
.PHONY: serve build clean check push

help:
	@echo "make new-post     slug=2026-as402425-hijack   # 新建安全事件（默认）"
	@echo "make new-incident slug=2026-as402425-hijack   # 新建安全事件"
	@echo "make new-policy   slug=2026-miiit-peering     # 新建政策分析"
	@echo "make pic2webp dir=content/events/2026/xxx     # 图片转换"
	@echo "make push msg=\"commit msg\"                  # 推送commit"
	@echo "make serve                                    # 本地预览（含 draft）"
	@echo "make build                                    # 构建到 public/"
	@echo "make check                                    # 构建后检查某篇文章是否真的生成"


# 新建安全事件（走 default.md）
new-post:
	@test -n "$(slug)" || (echo "用法: make new-post slug=<slug>"; exit 1)
	$(HUGO) new content \
		content/events/$(YEAR)/$(slug)/index.md
	@echo "→ content/events/$(YEAR)/$(slug)/index.md"

# 新建安全事件（走 security-incident.md）
new-incident:
	@test -n "$(slug)" || (echo "用法: make new-incident slug=<slug>"; exit 1)
	$(HUGO) new content --kind security-incident \
		content/events/$(YEAR)/$(slug)/index.md
	@echo "→ content/events/$(YEAR)/$(slug)/index.md"

# 新建政策分析（走 policy-analysis.md）
new-policy:
	@test -n "$(slug)" || (echo "用法: make new-policy slug=<slug>"; exit 1)
	$(HUGO) new content --kind policy-analysis \
		content/events/$(YEAR)/$(slug)/index.md
	@echo "→ content/events/$(YEAR)/$(slug)/index.md"

serve:
	$(HUGO) server -D

build:
	$(HUGO) --gc --minify
	npx -y pagefind --site public --force-language zh
	python3 -m http.server 8888 -d public

# 把某篇文章目录下的 png/jpg 全部转 webp 并删原图
pic2webp:
	@test -n "$(dir)" || (echo "用法: make webp dir=content/events/2026/xxx"; exit 1)
	@find "$(dir)" -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \) | \
		while read -r f; do \
			cwebp -q 80 -metadata none "$$f" -o "$${f%.*}.webp" && rm "$$f"; \
		done
	@echo "done: $(dir)"

# 检查仓库体积以及构建后检查某篇文章是否真的生成
check:
	@test -n "$(slug)" || (echo "用法: make check slug=<slug>"; exit 1)
	@du -sh .git public 2>/dev/null || true
	@$(HUGO) --gc --minify >/dev/null
	@test -f "public/events/$(YEAR)/$(slug)/index.html" \
		&& echo "OK: public/events/$(YEAR)/$(slug)/index.html" \
		|| (echo "MISSING: 检查 draft 是否为 false"; exit 1)

push:
	@test -n "$(msg)" || (echo "用法: make push msg=\"提交说明\""; exit 1)
	@$(HUGO) --gc --minify >/dev/null || (echo "构建失败，先修错误"; exit 1)
	@git add -A
	@if git diff --cached --quiet; then \
		echo "没有改动，直接 push"; \
	else \
		git commit -m "$(msg)"; \
	fi
	git push
