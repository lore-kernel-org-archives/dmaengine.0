Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068704;
	b=uFkU9MlAaP1vUtW0d9082ymK1NG5ZWmf/Z8ofcvZXjlqsD8B2th2IdgRYTVLMHRXcUaQ
	 f/2oZN3QLgVmBa1hpCuk1HteHGjmRahiQvLuUiKcilg1e6eb5H9PLPIrOxSW49Qf3wTIf
	 +oIhwevppt6utWefqko/cm16fG2Cj+9Nh7VT0PpGWqmYmbke1ftwkOg+yLlEUHDciMhxd
	 jCyAAHAfNhZITn0n8L/rmayCahHq17Cq1o2Xggo+vi9/AYjYqpsYKsoyzMx33hjxloKRV
	 VvRQNzIXNUxXNy7b8vXWbAbhw7UH7loy+xlcmPAAStc2j138zohG/AcXtBBcTTYJCVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068704;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/bnu5/1hBebrSRyKIlcV9ehHSSVach1CXgGLVSJIaH0=;
	b=pJlxW4RXndErYtNKJD1dx3IcGAWnhAsmdR8Cy+aHQFrQ4thyMPGZY2IXXkzM80OPCi+4
	 DAlV3XUnVBcWoxNvwIw6NpTKzfTPCbyD0H+lmGgLpu4PdkFskGw2AK8rRnQqHi33C8QX5
	 NbbJZN1IR0LjUA8QsmCmJ5n02zSKNZ7+x7mDZ/9j33Yz7mEzJNRPLfWIaBPinKJ/NDdNo
	 CwwWscrO/EldgIH4QZlTeMEIwob0nayJCrfaIIXLepjzJhOGSgCli3ktoIGeqK1kv5uDA
	 9n1tUgpssnS9dWSqDbTS5JwQpLRdQ9sVDL8TTPCc/LEzhMJEPZ+NEXoUp2eTTNglk+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WIJKeKR2;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5E1606A33E;
	Mon, 30 Nov 2026 19:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5E1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WIJKeKR2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796068704; x=1827604704;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/bnu5/1hBebrSRyKIlcV9ehHSSVach1CXgGLVSJIaH0=;
  b=WIJKeKR2gvgJw4rK9FdLQBZliZblJab0gsitkenJvoQgYUPeOSWp3GAt
   HHx/Jv1cHFHp4I75ff3keEBfRYwCV/t1aFEb/BM6TLeOswTrsvaVHITcF
   qaRgwolUNBXjWitrOQgeh6zAaTh0LB+G0vcTgVEMhz2N67YUjIw+S8pcN
   aJ282dJTJfmDhu5/XAk8xZxfkSCu2AoiB8uO7h0L2aR2GssaZl4/A880O
   C1a0xwSPdJ6JQ8PN9AiWS8uFDsXiO9irSYwMq+xwKcla8emcqqOoEn9Co
   Ex2ThePZ3p3Z5RM8gQleRoWbgVSXkSoYbY7Gt0nEZJxDdcdJHo9gZ/+1z
   g==;
X-CSE-ConnectionGUID: jd1I7XQJTr2TAOF3ckNoBQ==
X-CSE-MsgGUID: GzRqMgz/RYGhMO2YP4gaFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4936903"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4936903"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:58:22 -0800
X-CSE-ConnectionGUID: vptnhjkzRNK1zHj4w5z/1A==
X-CSE-MsgGUID: PwhDfu2LQnKbObB7FoHTuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4517797"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa010.jf.intel.com with ESMTP; 30 Nov 2026 11:58:22 -0800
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
Subject: [PATCH v2 4/4] dmaengine: rebalance a dynamically registered channel under dma_list_mutex
Date: Mon, 30 Nov 2026 11:52:03 -0800
Message-ID: <20261130195203.1901143-5-daniel1.byrne@intel.com>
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

dma_async_device_channel_register() and
dma_async_device_channel_unregister() call dma_channel_rebalance()
without dma_list_mutex, which the function requires. It clears every
slot of the channel table and repopulates it from a walk of the device
list, so a concurrent locked rebalance from dmaengine_get() or a device
registration interleaves with it. Public channels lose their table
entries until the next one, and a device release can delete the entry
the unlocked walk is on. The device's channel count is bumped without
the mutex on the same path and dropped under it on the other.

Take the mutex around the two rebalances and the count. Neither caller
holds it, and the helpers underneath take and drop it themselves.

Fixes: e81274cd6b52 ("dmaengine: add support to dynamic register/unregister of channels")
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
New in v2.

 drivers/dma/dmaengine.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
index 85a98aae6a97..49ecbdaf6dbb 100644
--- a/drivers/dma/dmaengine.c
+++ b/drivers/dma/dmaengine.c
@@ -1137,7 +1137,9 @@ static int __dma_async_device_channel_register(struct dma_device *device,
 		goto err_free_local;
 	}
 	chan->client_count = 0;
+	mutex_lock(&dma_list_mutex);
 	device->chancnt++;
+	mutex_unlock(&dma_list_mutex);
 
 	return 0;
 
@@ -1159,7 +1161,9 @@ int dma_async_device_channel_register(struct dma_device *device,
 	if (rc < 0)
 		return rc;
 
+	mutex_lock(&dma_list_mutex);
 	dma_channel_rebalance();
+	mutex_unlock(&dma_list_mutex);
 	return 0;
 }
 EXPORT_SYMBOL_GPL(dma_async_device_channel_register);
@@ -1227,7 +1231,9 @@ void dma_async_device_channel_unregister(struct dma_device *device,
 					 struct dma_chan *chan)
 {
 	__dma_async_device_channel_unregister(device, chan);
+	mutex_lock(&dma_list_mutex);
 	dma_channel_rebalance();
+	mutex_unlock(&dma_list_mutex);
 }
 EXPORT_SYMBOL_GPL(dma_async_device_channel_unregister);
 
-- 
2.43.0

