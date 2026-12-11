Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002850;
	b=jzlr5W4K98zqtcDicX8g1nx9k54+oSx6wN8FQ8HsWz8oO/HQ12JekTSpBKSC++auG9rd
	 L6iVRIfVD+cGxZhNeb2CDLEALmSJJk0I6ygtgyRD3cIyewzVIavcKYMkjJ1+1WPlqSNNC
	 DlalRN5ANhbuS+MRciLMJ4vlYZ8tKJFm/y3LFaZhL/LpqVfm8yoEr5Ln8IZFwPIx10evq
	 leYgmlr+1G9DQm5MeCzlmPGAmGB5KL6jE67OwsUauowKECJoEN4OTpJ9Get6H6+5ipUrW
	 NDLszmaYyeUYwSxqW01bhjEFLDA1sMCBg1HUepmjCJfKVI1TFVk+ptp30gQuP/L0Pxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002850;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zXhCHw9rPCn/FrdN+Dr1qjCTxwfSJxdR/ba8wyBCCkA=;
	b=190JZ6xgmp7EhCZhDwAR3OD3YOFQ7oJ7yS6ueZ0BIKq0aTOWfAXMvHBKSph7LOi6V2xr
	 b4a/spsUklI43XySCQ/96C/fITlooN3T8+jOSpSqP7GDenLAk2bErrFJAld6je3kkXHiH
	 fepOsdAgO/Wo+UysfdMIwa0d3kYmz9z+VVoHGg56gxxBJh4QhsL7FKiMJCyAWxFtpdwvX
	 /mzCk73p+oR45V+x1OwiyCYVv3KG0cGPu/KQLwyYmKlsk8yUdpjUc+E+ldKhKMAUGuyOo
	 f689FsxNbccMpjm8opt4relZtmk54M4tIt0NVrNRPqjIkIrrWRp4WNSl8QaWdm+LC4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ixCqLAXV;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B10606A32D;
	Fri, 11 Dec 2026 15:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B10606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ixCqLAXV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797002849; x=1828538849;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zXhCHw9rPCn/FrdN+Dr1qjCTxwfSJxdR/ba8wyBCCkA=;
  b=ixCqLAXV/WaEcvaZgeRv4ngZuRbF6qVATDgWKI493LGdf5tv+2cmueIt
   HrqjI2t5EfeHLoAx4gio7R1YvdRyT7JU6PHi2H9cOYuvCXz2PdtJSoDqo
   ta8PzP3AQvTy2EtuyBz4Ki4jL5hBjMkQeP1EaAglCI7WwAd1dELj2gWRI
   wbPli1ZT3rZBb0KrLgvjvvPf2npa043421h5Zw88ffBJJ0Jc5t4IrvI3i
   caYQuZLNnwzsq3KIq896FlXblprFWq9bqY2nQm7tIXc5gI2AXPlvt+AY5
   TEY7skQtO/2OKdD6+3r42NBR8of1oJKF+ow1u48vPb+8CeHCj1tLuoLVb
   A==;
X-CSE-ConnectionGUID: EYATILy0RWeIbFO1Jkg6Qg==
X-CSE-MsgGUID: X/8WgMdpRKidUqnKx2Uzzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5949174"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5949174"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:27:28 -0800
X-CSE-ConnectionGUID: GI5cyVhMR46YhgljRVNXwg==
X-CSE-MsgGUID: OauuASryTp+UexMP3urISQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16010658"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 07:27:28 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>,
	linux-kernel@vger.kernel.org,
	Daniel Byrne <daniel1.byrne@intel.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v3 1/5] dmaengine: put a channel device whose registration failed
Date: Fri, 11 Dec 2026 07:21:34 -0800
Message-ID: <20261211152138.597608-2-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211152138.597608-1-daniel1.byrne@intel.com>
References: <20261211152138.597608-1-daniel1.byrne@intel.com>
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

__dma_async_device_channel_register() frees a channel's device with
kfree() when device_register() fails. device_register() has initialized
the device by then, so its reference has to be dropped with
put_device(), and the name set by dev_set_name() leaks otherwise.

Drop the reference, and let the release free the device together with
its name. The channel's id is freed first, since the release does not
free it, and the ida label that no longer has a user goes away.

The registration of a channel failed with -EEXIST when the channel was
handed an id whose sysfs device still existed, which "dmaengine: Free
channel ID after device_unregister()" [1] fixes. The registration can
still fail for want of memory.

Fixes: 257b17ca0303 ("dmaengine: fail device registration if channel registration fails")
Link: https://lore.kernel.org/r/20261110101607.13784-1-zhejun_huang@linux.alibaba.com [1]
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: Reviewed-by from Frank Li added, with my Signed-off-by as the last
tag. No other change.

New in v2.

 drivers/dma/dmaengine.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
index 2642abf105d7..b1cb466f376f 100644
--- a/drivers/dma/dmaengine.c
+++ b/drivers/dma/dmaengine.c
@@ -1126,15 +1126,21 @@ static int __dma_async_device_channel_register(struct dma_device *device,
 	else
 		dev_set_name(dmaengine_chan_dev(chan), "%s", name);
 	rc = device_register(dmaengine_chan_dev(chan));
-	if (rc)
-		goto err_out_ida;
+	if (rc) {
+		/*
+		 * device_register() initialized the device. Its release
+		 * frees it, together with the name set above.
+		 */
+		ida_free(&device->chan_ida, chan->chan_id);
+		put_device(dmaengine_chan_dev(chan));
+		chan->chan_dev = NULL;
+		goto err_free_local;
+	}
 	chan->client_count = 0;
 	device->chancnt++;
 
 	return 0;
 
- err_out_ida:
-	ida_free(&device->chan_ida, chan->chan_id);
  err_free_dev:
 	kfree(chan->chan_dev);
  err_free_local:
-- 
2.43.0

