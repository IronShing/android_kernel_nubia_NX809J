# Prebuilt-kernel repo: there is no kernel source here. ROM build systems derived from
# LineageOS still run `make -C $(TARGET_KERNEL_SOURCE) O=<dir> headers_install` for the
# generated_kernel_includes module and then post-process three UAPI headers, so provide
# that one target and seed those three headers from bionic's copies. Nothing on this
# device consumes generated kernel headers (display UAPI lives in display-uapi/).
TOP := $(abspath $(CURDIR)/../../..)
UAPI := $(TOP)/bionic/libc/kernel/uapi

.PHONY: headers_install
headers_install:
	mkdir -p $(O)/usr/include/asm $(O)/usr/include/asm-generic $(O)/usr/include/linux
	cp -f $(UAPI)/asm-arm64/asm/signal.h $(O)/usr/include/asm/signal.h
	cp -f $(UAPI)/asm-generic/signal.h $(O)/usr/include/asm-generic/signal.h
	cp -f $(UAPI)/linux/eventpoll.h $(O)/usr/include/linux/eventpoll.h
