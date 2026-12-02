# Copyright 2021-2025 Variscite
#
# SPDX-License-Identifier: BSD-3-Clause


# Variscite Base Files

var_base_files:
	@[ $(SOCFAMILY) != IMX -o $(DISTROVARIANT) = base -o $(DISTROVARIANT) = tiny ] && exit || \
	$(call fbprint_b,"var_base_files") && \
	$(call repo-mngr,fetch,meta_variscite_sdk_common) && \
	BASE_FILES_DIR="$(PKGDIR)/meta_variscite_sdk_common/recipes-variscite/variscite-base-files/files" && \
	mkdir -p $(PKGDIR)/apps/utils/var_base_files && \
	cd $(PKGDIR)/apps/utils/var_base_files && \
	install -d $(DESTDIR)/etc/systemd/system/multi-user.target.wants $(DESTDIR)/usr/bin && \
	install -m 0755 $(PKGDIR)/meta_variscite_sdk_common/recipes-core/base-files/base-files/issue $(DESTDIR)/etc && \
	install -m 0755 $(PKGDIR)/meta_variscite_sdk_common/recipes-core/base-files/base-files/issue.net $(DESTDIR)/etc/issue.net && \
	install -m 0755 $(FBDIR)/src/system/base-files/fstab $(DESTDIR)/etc && \
	install -m 0644 $(FBDIR)/src/system/base-files/resize-rootfs-partition.service $(DESTDIR)/etc/systemd/system/resize-rootfs-partition.service && \
	ln -sf /etc/systemd/system/resize-rootfs-partition.service $(DESTDIR)/etc/systemd/system/multi-user.target.wants/resize-rootfs-partition.service && \
	install -m 0755 $(FBDIR)/src/system/base-files/resize-rootfs-partition.sh $(DESTDIR)/usr/bin/resize-rootfs-partition.sh && \
	install -m 0755 $$BASE_FILES_DIR/var-fw-env-autofix.sh $(DESTDIR)/usr/bin/ && \
	install -m 0644 $$BASE_FILES_DIR/var-fw-env-autofix.service $(DESTDIR)/etc/systemd/system/ && \
	ln -sf /etc/systemd/system/var-fw-env-autofix.service $(DESTDIR)/etc/systemd/system/multi-user.target.wants/var-fw-env-autofix.service && \
	$(call fbprint_d,"var_base_files") \
