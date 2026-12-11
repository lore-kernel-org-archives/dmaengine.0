Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002851;
	b=meaoSs39I7kYgfcwS9Ps0NfrGucspcb5XrrQXViUgjYr1nq83C82dLViNg1YX4LdvVoH
	 vI8j9iDP+0HMpI4fvOWv3SMUgHqiI1T/G4xelh/UGlwukqwLP4EpYG6TXuWeW5YGD1ajz
	 GF8AZ0OxwffVSr9htJxbP0ns24z1rcYmepRRUb41OnGjFSxekHOmxzQ2luYgO6aTccjE/
	 dLp5L9SzzluKsw7sBuVqMwfKrAJEQv9RaoRdSUiMB/gLycHyA27rjNlmaVQjhZcZzbon2
	 wR4O9ft3FBb29RyLcxp63BYtpL4+0TTpdgUgdcXrBnrtKJmbnvUO/IALQ2DA1NiqBgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002851;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=myagO3x9TUJo+y1hl2x4AA/hNtGdPNpHJD0r7gQZt5A=;
	b=QogrCZ9NI6s3wziA+fYOhP1DyOWfc0wx4B2UCIMLgj8ULWmjnloS1riEygDcw6JkzDiL
	 PblLtI2VKh2uZU51BfHyZgu//bMrhyRgnUOet4lEZbulkxUtajJCzyFDbFs6ht8FuR1yV
	 Zd4/1T3SA5KIhnXTp/N65SXNekCB+fZ9Mf1z05DcyDwoHLWRSjtLsI+X6VbZ69zQP94a4
	 CjK2ZgdhBUOsSRi0SJhJLgFH3fpqu03vJabCZrFSWdFsuEGX9aLxPa9nLRffz3hOvdTf2
	 ks2yFKhgYrpEFqVONx6qEs/bHTl8uYhm5Of1ULdBXPxgSVi68/dvcco9c3UwaUDO5zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FXr+Br0P;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3B4606A680;
	Fri, 11 Dec 2026 15:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3B4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FXr+Br0P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797002850; x=1828538850;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=myagO3x9TUJo+y1hl2x4AA/hNtGdPNpHJD0r7gQZt5A=;
  b=FXr+Br0PD1RC3KFSrN2eeWkVJyXudSu6wbH5RIN8gtJ0T47TrFDLXXpc
   h772HkKZ0iTX9slTgNOvbvZD3UL4hDyWNfSkp9nqeDefTrW6ANtbLQ77r
   cvuS5d3BhIWeoet6irFVZPdt1vgyU0HEa6UABxd8V/eXcLspuyabfvBQ9
   8jy7aGx6FAkL/xS5fnfwOY9brusXtpU6B2EtJtMihDF08e/RpLNIrLiMN
   ehqLmJUgOqGOOmm6bTHOPwxKlO16BgsEYIJ1rbF/dHfwFB0AsA1sZZqr4
   c236mf/R8r5T7Z5zHfhGH2ZXAikOnOlfaGECeN103CdSgD2XnAxNe+n+V
   A==;
X-CSE-ConnectionGUID: WPufCel5SuOoBlFkKbxJPg==
X-CSE-MsgGUID: tAsP4a5JSOuyMmlAiIziRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5949192"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5949192"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:27:29 -0800
X-CSE-ConnectionGUID: 4a8K5I5SRh6kZ3Sv6cr3jg==
X-CSE-MsgGUID: dj7hs3yoQr+dMOptJ/B9UA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16010671"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 07:27:29 -0800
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
Subject: [PATCH v3 5/5] dmaengine: rebalance a dynamically registered channel under dma_list_mutex
Date: Fri, 11 Dec 2026 07:21:38 -0800
Message-ID: <20261211152138.597608-6-daniel1.byrne@intel.com>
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
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: Reviewed-by from Frank Li added, with my Signed-off-by as the last
tag. No other change.

New in v2.

 drivers/dma/dmaengine.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
index b923c0ab82a9..2412bc9a3fbd 100644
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

