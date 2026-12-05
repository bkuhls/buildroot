################################################################################
#
# tiff
#
################################################################################

TIFF_VERSION = 4.7.2
TIFF_SOURCE = tiff-$(TIFF_VERSION).tar.xz
TIFF_SITE = https://download.osgeo.org/libtiff
TIFF_LICENSE = tiff license
TIFF_LICENSE_FILES = LICENSE.md
TIFF_CPE_ID_VENDOR = libtiff
TIFF_CPE_ID_PRODUCT = libtiff
TIFF_INSTALL_STAGING = YES

# webp has a (optional) dependency on tiff, so we can't have webp
# support in tiff, or that would create a circular dependency.
TIFF_CONF_OPTS = \
	-Dtiff-contrib=OFF \
	-Dtiff-docs=OFF \
	-Dlerc=OFF \
	-Djbig=OFF \
	-Dtiff-tests=OFF \
	-Dwebp=OFF

TIFF_DEPENDENCIES = host-pkgconf

HOST_TIFF_CONF_OPTS = \
	-Dtiff-cxx=OFF \
	-Dzlib=OFF \
	-Dlerc=OFF \
	-Dlibdeflate=OFF \
	-Dlzma=OFF \
	-Djbig=OFF \
	-Djpeg=OFF \
	-Dtiff-tests=OFF \
	-Dwebp=OFF \
	-Dzstd=OFF
HOST_TIFF_DEPENDENCIES = host-pkgconf

ifeq ($(BR2_INSTALL_LIBSTDCPP),y)
TIFF_CONF_OPTS += -Dtiff-cxx=ON
else
TIFF_CONF_OPTS += -Dtiff-cxx=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_CCITT),y)
TIFF_CONF_OPTS += -Dccitt=ON
else
TIFF_CONF_OPTS += -Dccitt=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_LIBDEFLATE),y)
TIFF_CONF_OPTS += -Dlibdeflate=ON
TIFF_DEPENDENCIES += libdeflate
else
TIFF_CONF_OPTS += -Dlibdeflate=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_PACKBITS),y)
TIFF_CONF_OPTS += -Dpackbits=ON
else
TIFF_CONF_OPTS += -Dpackbits=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_LZW),y)
TIFF_CONF_OPTS += -Dlzw=ON
else
TIFF_CONF_OPTS += -Dlzw=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_THUNDER),y)
TIFF_CONF_OPTS += -Dthunder=ON
else
TIFF_CONF_OPTS += -Dthunder=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_NEXT),y)
TIFF_CONF_OPTS += -Dnext=ON
else
TIFF_CONF_OPTS += -Dnext=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_LOGLUV),y)
TIFF_CONF_OPTS += -Dlogluv=ON
else
TIFF_CONF_OPTS += -Dlogluv=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_MDI),y)
TIFF_CONF_OPTS += -Dmdi=ON
else
TIFF_CONF_OPTS += -Dmdi=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_ZLIB),y)
TIFF_DEPENDENCIES += zlib
TIFF_CONF_OPTS += -Dzlib=ON
else
TIFF_CONF_OPTS += -Dzlib=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_XZ),y)
TIFF_CONF_OPTS += -Dlzma=ON
TIFF_DEPENDENCIES += xz
else
TIFF_CONF_OPTS += -Dlzma=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_PIXARLOG),y)
TIFF_CONF_OPTS += -Dpixarlog=ON
else
TIFF_CONF_OPTS += -Dpixarlog=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_JPEG),y)
TIFF_CONF_OPTS += -Djpeg=ON
TIFF_DEPENDENCIES += jpeg
else
TIFF_CONF_OPTS += -Djpeg=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_OLD_JPEG),y)
TIFF_CONF_OPTS += -Dold-jpeg=ON
else
TIFF_CONF_OPTS += -Dold-jpeg=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_UTILITIES),y)
TIFF_CONF_OPTS += -Dtiff-tools=ON
else
TIFF_CONF_OPTS += -Dtiff-tools=OFF
endif

ifeq ($(BR2_PACKAGE_TIFF_ZSTD),y)
TIFF_CONF_OPTS += -Dzstd=ON
TIFF_DEPENDENCIES += zstd
else
TIFF_CONF_OPTS += -Dzstd=OFF
endif

$(eval $(cmake-package))
$(eval $(host-cmake-package))
