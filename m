Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654547;
	b=oRLx7hgDllkeS9AXpotUdhhtHhaS9AI8JmRhhwWuZvsexTe4TE+cDGJOz9QuIEqIpDnD
	 br8vngx3hpZspIBjv0ZPQEQ98Ba+S/sI+LDNZc8ZLhlfU5LiMCQfyRURYE/JUVr79gwCh
	 KkOqCcNGWAum4N/4gzRum3Ye5tRM8YFc5hLqy0du64trkXU0NFsRCUn5VpbQP/iKc/3B9
	 Bqgb2aTSQj1uZh/JTLb/jvZ4+HffINCIhVNIZ+IKbWPkksqWv6xx5gNzZgzk2gd0/MLtj
	 OhKkmR+6aZ1fS+hQgFTiMg/TB78GdptUhQyvX2Ofol3Ml05LZWM0EqusDOCMo+jV2VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654547;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=LS7piEOsR5x440Uf2cAQw/SjByZfd7o+glIpCCY/Ty4=;
	b=sKSu+Y49JW8aU+Hou4esz45O1w/awBjWHImQMXQFunFibK7QQxNh07r501WCcx+5Q/wg
	 iZo7fUMzWM2Rann8AP1MfGkF+YBwt6pQF9MUVW4Wtqsdcecsvz1onElUDAMdgFcFFw1Pz
	 8SjRr+3oefPJqfpxrNaugL1yb6pms0D3oqGsdjrLiaynjZXkcHWiPWWh83IbIX2T811vW
	 m7oQaV+Qz4Y2ctohBOOa1gzIacjLwEkNSyR+Np0nXzRQxq13hBFxqRhLVfKtrYA6Brp3q
	 BohAyfI9Je50dRmUJv6mOhtaGYVXs7xXYhBKSE2b2zXpxMOrs54kny6IRfm4YMkRdhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=DFmdO7kJ;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE935606A31D
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 14:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE935606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=DFmdO7kJ
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7005838db;
	Mon, 7 Dec 2026 22:42:21 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	vigneshr@ti.com,
	peter.ujfalusi@ti.com,
	grygorii.strashko@ti.com
Subject: [PATCH v4 6/6] dmaengine: ti-dma-crossbar: Use managed DMA router registration
Date: Mon,  7 Dec 2026 22:42:16 +0800
Message-Id: <20261207144216.935649-7-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207144216.935649-1-202300460064@mail.sdu.edu.cn>
References: <20261207144216.935649-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa250f4aa7b03a2kunmad5d328bf6c10
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSkJDVhpOQ0JNH0pKSksZTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=DFmdO7kJxTL1lauuFBrO2h6SCR7ZbirysOzMtyZJIKjNLriALa5xHxidKHRTVyzbwbij4XE15GdvdJQoXteBHXWjE48yEu90Nd2dTlYigQhG9dxy+Kl/fqOxxDtsTX7ohdaZBEvunCWUnyc6NSZZgbX8fS07axGTN+5h+ABDxeM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=LS7piEOsR5x440Uf2cAQw/SjByZfd7o+glIpCCY/Ty4=;
	h=date:mime-version:subject:message-id:from;

The AM335x/AM43xx and DRA7x probe paths register OF DMA routers backed
by managed driver data. Their registry entries can outlive that data
when the device is detached.

Use devm_of_dma_router_register() for both probe paths so devres
withdraws the entries before releasing their backing data. Preserve
the DRA7x register reset on registration failure.

Fixes: a074ae38f859 ("dmaengine: Add driver for TI DMA crossbar on DRA7x")
Fixes: 42dbdcc6bf96 ("dmaengine: ti-dma-crossbar: Add support for crossbar on AM33xx/AM43xx")
Cc: stable+noautosel@kernel.org # relies on new API
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/ti/dma-crossbar.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/ti/dma-crossbar.c b/drivers/dma/ti/dma-crossbar.c
index f6d75ee94e8d..87a728c489bd 100644
--- a/drivers/dma/ti/dma-crossbar.c
+++ b/drivers/dma/ti/dma-crossbar.c
@@ -192,8 +192,9 @@ static int ti_am335x_xbar_probe(struct platform_device *pdev)
 	for (i = 0; i < xbar->dma_requests; i++)
 		ti_am335x_xbar_write(xbar->iomem, i, 0);
 
-	ret = of_dma_router_register(node, ti_am335x_xbar_route_allocate,
-				     &xbar->dmarouter);
+	ret = devm_of_dma_router_register(&pdev->dev, node,
+					  ti_am335x_xbar_route_allocate,
+					  &xbar->dmarouter);
 
 	return ret;
 }
@@ -430,8 +431,9 @@ static int ti_dra7_xbar_probe(struct platform_device *pdev)
 			ti_dra7_xbar_write(xbar->iomem, i, xbar->safe_val);
 	}
 
-	ret = of_dma_router_register(node, ti_dra7_xbar_route_allocate,
-				     &xbar->dmarouter);
+	ret = devm_of_dma_router_register(&pdev->dev, node,
+					  ti_dra7_xbar_route_allocate,
+					  &xbar->dmarouter);
 	if (ret) {
 		/* Restore the defaults for the crossbar */
 		for (i = 0; i < xbar->dma_requests; i++) {
