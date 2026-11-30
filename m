Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068703;
	b=uzGLXLVeZPtTRkCWAli6QmrmQF0yoLD50saue4l/G32tcMfdeWu4rWLCZOvANxTFEUf4
	 Xyn/8TtOEz5nFODxGZQcDMiP3mNSmfji12R7zJGw4mp4TGMZzWU6x1vbncpCjOqZHidJt
	 uHqPjv92KH9lVQVlZg4m+E0U1RskCednjzKCraGrOlEZ7L700VhmURZKmEleeuI4eu1e9
	 oaP2ykxvA+dNJRXnb/ytPBLbRG/ir+mISZqsaVY4ArbEs0qUS3TfHIoKyOUUHXpeOrBhv
	 UiC0TToWE4i+q3yOzS6OJ4VHG3XVhlfI6GXz+1u56kZQ2Ao4dbkW2mgmsfEBr01/3SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068703;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bxqZIb+qklNaGMeknBuF6rjlEAiPS9M2zLIEXx5F8So=;
	b=hiiDqTzvhTTjP1wglBWw4b+FEId4GriqMrHLe0J178/IhUurYGFPAEkUKv0SIxGk1Iqm
	 mP8CLWa3yZMra95UmfYCl6646OgYadj9AK7VJvw0T2DBJCs9Q95Bk8rCI0XsY/VzVBfEx
	 +Ry6lrz4te9/Q/AB6HkaSCRkFwxTd6C4eNJ1Wak7u8HMpkbQWc7qj1k9gVYDS7r/esTq2
	 CB00aFuVlrPZGH1I9rR4+GXbtKaPQ6CnExuE6Zq+enGUWvP1mA1zpgsa5u3Obh+qqAII6
	 wHe1GXy76hT3E8Pad/3H+FhpnjVYwYD6MCyi3LK9ql55OwJb1DsqPaHqauu/+OXX0nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PQz5iC9W;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31691606A329;
	Mon, 30 Nov 2026 19:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31691606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PQz5iC9W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796068703; x=1827604703;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bxqZIb+qklNaGMeknBuF6rjlEAiPS9M2zLIEXx5F8So=;
  b=PQz5iC9W05Zt6MaSbQ4A2/oFlSKqdTe9s+ucgBPUoUliMFnMolRqnJPk
   jPWFzHJXlEWlZTXnExbesS5MhZRTNyrN+PXjeYUyJBvU8utShFTSKS2u1
   hrLUlb6GiU6NM8xcTw+ofuFayRKaZNctMEgXeZetxxipWNN1pcxVVM2CE
   ZMqsBQ385cqeJeH1UHOAaDq39SwO+DxyEYnmmHY0lE6ekGSU7yp1G930x
   qs1UY5mmXz3yeb31EIXTOZBjGVnR7i3vkbhOBeCJP9eRm8UWGVW7PvZvz
   t+hlt6Rt7aPGEwN8NoJO8/CmpbcBfboVRbs77YD6qLL/K6xMYuoLmnIJk
   g==;
X-CSE-ConnectionGUID: Mo35Fdc4TCeKFXf/Nw7LUg==
X-CSE-MsgGUID: ugmXBSVBR2O+GQWDz9j4jA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4936891"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4936891"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:58:22 -0800
X-CSE-ConnectionGUID: 5sKZv3vOSuS+R0JmzzxUpQ==
X-CSE-MsgGUID: BkdNQsoMQE2/WSq1zfsjlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4517785"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa010.jf.intel.com with ESMTP; 30 Nov 2026 11:58:21 -0800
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
	Daniel Byrne <daniel1.byrne@intel.com>
Subject: [PATCH v2 1/4] dmaengine: put a channel device whose registration failed
Date: Mon, 30 Nov 2026 11:52:00 -0800
Message-ID: <20261130195203.1901143-2-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130195203.1901143-1-daniel1.byrne@intel.com>
References: <20261130195203.1901143-1-daniel1.byrne@intel.com>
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
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
Link: https://lore.kernel.org/r/20261110101607.13784-1-zhejun_huang@linux.alibaba.com [1]
---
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

