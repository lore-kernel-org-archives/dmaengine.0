Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631155;
	b=kMJ6XgSEd1gI4lNnfmCIDEX2oPp3Wj+l7Ck8HZoOpwXVyUXwy2LE/VOmbH17GJpjBM+6
	 ubUGoQmZwYlAghIwVU+Ja/4sB/s5J+NbGLCIQlxYrtzhCyGnU6LOw6Re2mju02fk1Ba0x
	 PokHy3XODBltegnT1BXuNlmz0W0qDPlPVqnVVD8iMgzKxznYy0w0bXdu3Z2Q8878TKCvN
	 Ts+W2rcyfmCoUzPX4Zua9Iub2PJ7PmHRS1qLGCGnglnVK73mEztg3x+XOi5oSjaFxXJ89
	 rtLVgZSDX4EcoS5ZkO5jWdQWtfr+9Ine9fBieeeoZebleuwvLD/wooJ8o/O8fflELbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631155;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3FlLxzb3AhRX8pxskDLf+kouJ6hwfcP6FOtMCIUtehk=;
	b=eYSnxc7e6nEojm9UyNZlFIRtnaQRlzDNT/CcFsvBZc+m6KvinTYntJ+x0smirJpoA5/H
	 9Y0TdB+YWiXxw39UhwvLb25f3FWki9Oq458qsVvbdFbd9/XGsqvBcgFKCx05lwO9Ay5R8
	 ZNZDpXKYSGcm0LFWHao/jdVfQZR9nsn454cb6LoaxCvBp4i2RUIPl3+2I2xZ56r6PXMtg
	 ESIGJzTTa22zpMZzcbXF6KNABMh80hJJALkPNVQSP/DeoIaPFOjLnBdHwSTHW8JmtGnZm
	 V40yRtzJI8YUCC1Q9BghCE+3G8B/+DWtiuDDnYN0NlqGy3Zp1dT+z5WvRcNtnphhFhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YaLcxEfq;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC07606A333;
	Mon,  7 Dec 2026 08:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC07606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YaLcxEfq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796631155; x=1828167155;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3FlLxzb3AhRX8pxskDLf+kouJ6hwfcP6FOtMCIUtehk=;
  b=YaLcxEfqTXR0WNGYfX33DMA5ZO9gPUBZ0d7FKr3uW4otYVKWYyjW6W84
   wBXob8m1kdF0aHBPa2zjTe7n9Gka00E0WNzPvwI+lIRywHytE/YVJH7Uh
   kPeKbwprwj+iFmoFtUevoPE3cxJ5MsubpnlIdU+qnLGKaSPnh21ABSQUR
   rnVe4xwEje8uDRaJ9PIaxGifTXDb7oEg4oOcCavsR9UvizFzfg/f0hnOe
   Gm0EJlZeVzMLfbTTe32mQPwibBtDVvrfxtcgwrDFt6i5l+M/6EeDUgR61
   GJYtJfhWrcrKupUrrBUeL3ZV8FhuY2j+VfZ4FI7EDiZngarRl/pg+/Duq
   w==;
X-CSE-ConnectionGUID: mdab7/P7SGOTtJoeQoZt4g==
X-CSE-MsgGUID: s07c9rSyQfWaYa83OjHaRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5473248"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5473248"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:12:35 -0800
X-CSE-ConnectionGUID: vk4AM1aYSLSwHZqS1p+J8g==
X-CSE-MsgGUID: Tq/b7j2FTPinlCx+gr8wfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16644107"
Received: from yufei-super-server.sh.intel.com ([10.239.92.104])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:12:33 -0800
From: Fei Yu <fei.yu@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] dmaengine: idxd: Check shared wq support per device in idxd_wqs_setup()
Date: Mon,  7 Dec 2026 16:18:17 +0800
Message-ID: <20261207081819.550247-2-fei.yu@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207081819.550247-1-fei.yu@intel.com>
References: <20261207081819.550247-1-fei.yu@intel.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

idxd_wqs_setup() checks every wq that has a group, including wqs that
are not enabled. Such a wq often has no type: the type is set before
the wq is bound to a driver, and is reset to none when the driver
releases the wq, while the wq keeps its group since commit 0f225705cf65
("dmaengine: idxd: fix wq settings post wq disable").

Since commit 42a1b73852c4 ("dmaengine: idxd: Separate user and kernel
pasid enabling"), the check uses wq_shared_supported(), which looks at
the wq type and is false for a wq without one. A shared wq that has a
group but no type thus fails every following device configuration,
also on devices that support shared wqs. A released wq is such a wq,
as disabling a wq also clears its flags, which makes it shared.

On a Sapphire Rapids DSA (ENQCMD, PASID enabled), with dedicated user
wqs wq0.0 and wq0.1 enabled, releasing wq0.1 makes the next wq enable
fail with -EINVAL:

  idxd 0000:6a:01.0: No shared wq support but configured.

Enabling the device fails the same way while a wq that has a group but
no type is still in the default shared mode.

Check whether the device supports shared wqs at all, as before that
commit, with a new helper device_shared_wq_supported(). Whether a wq
can be shared with its type is still checked when the wq is enabled,
in idxd_drv_enable_wq(), before the device is configured.

Fixes: 42a1b73852c4 ("dmaengine: idxd: Separate user and kernel pasid enabling")
Cc: stable@vger.kernel.org
Signed-off-by: Fei Yu <fei.yu@intel.com>
---
 drivers/dma/idxd/device.c |  9 ++++++++-
 drivers/dma/idxd/idxd.h   | 13 +++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
index 131138483b87..8d30c0510c2e 100644
--- a/drivers/dma/idxd/device.c
+++ b/drivers/dma/idxd/device.c
@@ -1102,7 +1102,14 @@ static int idxd_wqs_setup(struct idxd_device *idxd)
 		if (!wq->group)
 			continue;
 
-		if (wq_shared(wq) && !wq_shared_supported(wq)) {
+		/*
+		 * Every wq with a group is checked here, also the ones that
+		 * are not enabled and have no type (a released wq keeps its
+		 * group but loses its type), so the check can not depend on
+		 * the wq type. The type specific check is done when a wq is
+		 * enabled, see idxd_drv_enable_wq().
+		 */
+		if (wq_shared(wq) && !device_shared_wq_supported(idxd)) {
 			idxd->cmd_status = IDXD_SCMD_WQ_NO_SWQ_SUPPORT;
 			dev_warn(dev, "No shared wq support but configured.\n");
 			return -EINVAL;
diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
index ce78b9a7c641..0c3ab804931d 100644
--- a/drivers/dma/idxd/idxd.h
+++ b/drivers/dma/idxd/idxd.h
@@ -607,6 +607,19 @@ static inline bool wq_shared_supported(struct idxd_wq *wq)
 	return (support_enqcmd && wq_pasid_enabled(wq));
 }
 
+/*
+ * Can any wq of the device, kernel or user, be a shared wq? Unlike
+ * wq_shared_supported(), this does not depend on the wq type, so it also
+ * answers for a wq whose type is not set.
+ */
+static inline bool device_shared_wq_supported(struct idxd_device *idxd)
+{
+	if (!(device_pasid_enabled(idxd) || device_user_pasid_enabled(idxd)))
+		return false;
+
+	return support_enqcmd;
+}
+
 enum idxd_portal_prot {
 	IDXD_PORTAL_UNLIMITED = 0,
 	IDXD_PORTAL_LIMITED,
-- 
2.53.0

