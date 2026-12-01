# xkcd 149: make me a sandwich
#
# 用法:
#   make me a sandwich        -> What? Make it yourself.
#   sudo make me a sandwich   -> Okay.

.PHONY: me a sandwich

# sudo 会让 make 以 root 运行: id -u 为 0, 同时兼容检查 SUDO_USER
ifeq ($(shell id -u 2>/dev/null),0)
  REPLY := Okay.
else ifneq ($(SUDO_USER),)
  REPLY := Okay.
else
  REPLY := What? Make it yourself.
endif

# me 和 a 只是占位目标, 什么都不做, 避免 make 报 "No rule to make target"
me a:
	@:

# 真正输出回答的目标
sandwich:
	@echo "$(REPLY)"
