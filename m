Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386628;
	b=pb7rnhrK6eAFYC2XcVG7iQkKhH3Mk2Rg5AUmZOS6nl0dQUXWe6AYOWSjFjkhJq1/+acs
	 CexP+0E8ymmR47FHcZl08NhbGYiFp2G7Vvf7I+gHhmf6r1P40Abup42utBGCO3xUM0xlc
	 NXOTUZminJMcQPDEfLdMOlKN3+UrQXah8wl3SijHNp8aV4ElijFST48Jqg3WycRON1/QA
	 HQ0vp2aqLg2LoOT9TwIU7+BdYgTptSLLSAc4SnD3oFvMn53gqbRlxNscIFNytNHKv3r8J
	 QSdt/v+aQG41IHKMCdfea0wvlahKZektajQFwAq5iqItmec4A2qhGfTyAGt7sec+L1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386628;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=5zJOPDtGrAgJJ5MXI73LnlEh9/3MPbkwAGgZXLulEDg=;
	b=gyxwIZk3nJnHc3A0yBAx4jm1l0tzKiTe3TXw+3f01QL9nfGE2AwQqCRknj+kX2f0HfYX
	 pi6aSHZVLHvgHMuBhDX0zJclZDCRgeA7Iojp0SqmwtYmCS82gQN++A5XU0Wch1/xU8uP7
	 mLCf0kMpuZIy8WCzmlasnWawH3mu3ccvFrIpOQBK/L+TSOxqOwzibafdyjCZ7p4yRlemC
	 8bqt6tgMRlVM2+A4XscSXrbae8G21ZX/FqcF3ThPm5JJTx0hcT7KxHnGZ7GnImWWq7aab
	 Fx95/ArMOSCVeHkmWy1GZCx/F8128UhWbDDFctUpUkszIofvpM72ulsdmaZ1PHHipqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="B/5d5inx";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8241E606A332
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 12:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8241E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=B/5d5inx
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 57222516b;
	Fri, 4 Dec 2026 20:17:03 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	vigneshr@ti.com,
	peter.ujfalusi@ti.com,
	grygorii.strashko@ti.com
Subject: [PATCH v3 7/7] dmaengine: ti-dma-crossbar: Use managed DMA router registration
Date: Fri,  4 Dec 2026 20:16:30 +0800
Message-Id: <20261204121630.1720746-8-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
References: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa240fc8f3a03a2kunm1884b721418b9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTUtLVk8fSEJDQkNJGh0aT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=B/5d5inxrMa0KS7wXXrVOInrNnCuG/IC0j33FUqAMeV+JVSy3P1P+KtClp6U3Cs0preZMdq6aDqYgBC46YL2Bv/EJ+sf3tiySt2gURg372n43Lf8FnQGYNyIyg1j+1M4kSTsvbmLHsn9JB9JIDN8A5kQTpJksl4flc00uZ+fdIM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=5zJOPDtGrAgJJ5MXI73LnlEh9/3MPbkwAGgZXLulEDg=;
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
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/ti/dma-crossbar.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/ti/dma-crossbar.c b/drivers/dma/ti/dma-crossbar.c
index f6d75ee94..87a728c48 100644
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
