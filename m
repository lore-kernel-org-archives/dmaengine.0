Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631157;
	b=Hl6ggXeDfTfqk+xEx6jGM9NZVYxJfKxNd+tDNfSDAJXDe92mAGqsPodTCSIyIA5TX+0r
	 rxK8dsutqdO14Wl23Ykq/EFy6+vTQ7RlyRG/zFo4NuABMWWBL1uz1JBozTt5SdaECQeRB
	 pw/Aa0h8YslljK4v9MEabHC0p4g07Mun0yW3hFuGVvDCCPUY/3dCrfQXiiSHQ9XZal8lC
	 IyL6zE3C6DWrX16Pd1cFQOvQurdtYgL2sdTMi3cDSy06sku0jcqesudFefa0bRdloQE29
	 wKhfgHNFWglwzIEH+HCkpj5T98JF9kX/185Ro0bRJpWiBCA+9biH0BMHPydAfQAu4OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631157;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZtlqJEDGRtQN5OkJuuqfFHef06GEGKFotFOtbegtulg=;
	b=TdA2FY6fjOO2Hix586rKOz9GWi4pMc8VicKG0F/aHVVq41dWMTUBFhsiCeIxP10Ydc3b
	 UsbdCowDmwILjQ4YX2mUP9O0cGCImJW4BkgLDJiPylpY5G5eY4YDQbcpK6Y1IEWbJs+zT
	 eTN+8JWGhp6LAqLq0FPfG/F5c1ZRTSDnAmRfLw9u5mM0yTJBq6HzwAKy5CbIOEQrq/y/O
	 mwgnFN9HX1DPqHcM/RH6AuZUyMxPa3s1FJN6bFgv7SGZL1/sOV7DpAONAqot4CkHrJDcQ
	 /VlcEueMZkNWMLdmEmCGVxacsVOwgtoadygV3XrWWkiaDRN0fbUPg5DFkXa4TLiSS6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZzOnax5K;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5E0606A68A;
	Mon,  7 Dec 2026 08:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C5E0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZzOnax5K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796631157; x=1828167157;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ZtlqJEDGRtQN5OkJuuqfFHef06GEGKFotFOtbegtulg=;
  b=ZzOnax5K4QZkoAevMkJGd90kgFpkxOkJHzV+Jh3U/7L+E1VvCbZDjKED
   qBmXwUSafprEnl/dNX+ut9EQ3HSIEZsNvVEuSMAJ2cJ8XYSc1hXL9Wy8s
   /kd9gV8Ii5sHIJrkBjPubfuFUKgT44bj49cTm4KG9aiwFcxcW5MkZWj0K
   VxGgpkDrRv57kOB61GF/ibB7F11yTn3+bL/3BsxZTR9yFzFWVFOoRVQRb
   VRBs+ZKdLTxAZ7ObcPJ/V3wgutm9HlMwKF1bog8JFQAxu+6bPSPMMviHb
   dfukbyvO85vXZpEtSX6gGq23g3R/BtgADXyjljCF4kOHoAVkpkQG5oyMi
   w==;
X-CSE-ConnectionGUID: Kxu13LKERA6OMOSySRFC/A==
X-CSE-MsgGUID: XUGUOI4uQE6T/X1C1ODwJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5473256"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5473256"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:12:37 -0800
X-CSE-ConnectionGUID: 5mWBK+cERyugdIBgN2arEw==
X-CSE-MsgGUID: obLDFE/mSDiw37J1I7KhGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16644123"
Received: from yufei-super-server.sh.intel.com ([10.239.92.104])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:12:35 -0800
From: Fei Yu <fei.yu@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] dmaengine: idxd: Keep wqs dedicated without shared wq support
Date: Mon,  7 Dec 2026 16:18:18 +0800
Message-ID: <20261207081819.550247-3-fei.yu@intel.com>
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

A wq is shared unless WQ_FLAG_DEDICATED is set, and wq->flags starts
out as 0, so every wq is shared by default. That is also the case on
devices without shared wq support (no ENQCMD, or PASID not enabled),
where a shared wq is not a valid configuration.

Since commit 0f225705cf65 ("dmaengine: idxd: fix wq settings post wq
disable"), disabling a wq keeps its size and group, because they can
only change while the device is disabled, but idxd_wq_disable_cleanup()
still clears wq->flags. The wq thus turns into a shared wq that is
still part of the device configuration. On a device without shared wq
support, the next device configuration, e.g. the restore after an FLR,
is rejected by idxd_wqs_setup() and the device halts. On the Nova Lake
IAA, after iaa_crypto releases its wq:

  idxd 0000:00:0c.0: No shared wq support but configured.
  idxd 0000:00:0c.0: HALT: iax0 config fails

On such devices, make dedicated the mode of a wq when it is set up and
after it is disabled, with a new helper idxd_wq_set_default_mode(): it
is the only mode the wq can have there. The check is device wide, as
the wq type, which tells whether kernel or user PASID applies, is not
known at these points. Devices with shared wq support keep the current
behavior; there, a shared wq without a type no longer fails the device
configuration since the previous patch.

Fixes: 0f225705cf65 ("dmaengine: idxd: fix wq settings post wq disable")
Cc: stable@vger.kernel.org
Suggested-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Signed-off-by: Fei Yu <fei.yu@intel.com>
---
 drivers/dma/idxd/device.c |  6 ++++++
 drivers/dma/idxd/idxd.h   | 10 ++++++++++
 drivers/dma/idxd/init.c   |  1 +
 3 files changed, 17 insertions(+)

diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
index 8d30c0510c2e..66b13860f5f1 100644
--- a/drivers/dma/idxd/device.c
+++ b/drivers/dma/idxd/device.c
@@ -387,6 +387,12 @@ static void idxd_wq_disable_cleanup(struct idxd_wq *wq)
 	wq->priority = 0;
 	wq->enqcmds_retries = IDXD_ENQCMDS_RETRIES;
 	wq->flags = 0;
+	/*
+	 * The wq keeps its size and group (see idxd_wq_device_reset_cleanup()),
+	 * so it stays part of the device configuration, where a shared wq is
+	 * invalid without shared wq support.
+	 */
+	idxd_wq_set_default_mode(wq);
 	memset(wq->name, 0, WQ_NAME_SIZE);
 	wq->max_xfer_bytes = WQ_DEFAULT_MAX_XFER;
 	idxd_wq_set_max_batch_size(idxd->data->type, wq, WQ_DEFAULT_MAX_BATCH);
diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
index 0c3ab804931d..499feb1d38f9 100644
--- a/drivers/dma/idxd/idxd.h
+++ b/drivers/dma/idxd/idxd.h
@@ -620,6 +620,16 @@ static inline bool device_shared_wq_supported(struct idxd_device *idxd)
 	return support_enqcmd;
 }
 
+/*
+ * A wq is shared unless WQ_FLAG_DEDICATED is set. Without shared wq support,
+ * dedicated is the only valid mode, so make it the default there.
+ */
+static inline void idxd_wq_set_default_mode(struct idxd_wq *wq)
+{
+	if (!device_shared_wq_supported(wq->idxd))
+		set_bit(WQ_FLAG_DEDICATED, &wq->flags);
+}
+
 enum idxd_portal_prot {
 	IDXD_PORTAL_UNLIMITED = 0,
 	IDXD_PORTAL_LIMITED,
diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
index 4b827a329756..d7084196dd46 100644
--- a/drivers/dma/idxd/init.c
+++ b/drivers/dma/idxd/init.c
@@ -217,6 +217,7 @@ static int idxd_setup_wqs(struct idxd_device *idxd)
 		idxd_wq_set_max_batch_size(idxd->data->type, wq, WQ_DEFAULT_MAX_BATCH);
 		idxd_wq_set_init_max_sgl_size(idxd, wq);
 		wq->enqcmds_retries = IDXD_ENQCMDS_RETRIES;
+		idxd_wq_set_default_mode(wq);
 		wq->wqcfg = kzalloc_node(idxd->wqcfg_size, GFP_KERNEL, dev_to_node(dev));
 		if (!wq->wqcfg) {
 			put_device(conf_dev);
-- 
2.53.0

