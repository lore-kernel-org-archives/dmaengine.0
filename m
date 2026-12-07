Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654545;
	b=pefnqALGF4NoPFwfw1Wb+NB30LownSosSuxDov4AG2ag9aiaDcArjaWRySMt+VpAB1R1
	 Z4vYsw52IpSY9fw2ahMPiCcVlnEv285TD2LQT9S6EMIHBNu7oH3hh9Nb2BvWma5vSc4W5
	 yITNgSzfiLZqzQhBJoBBmZsb8OQEkqjYB0goTo7pVhX4MU5WVUib/Wy0WSaEfnFGXa6sp
	 bEK4UYXr3XOeoyuLnJ7/Owq59VL599ga4zuO63bXRtIgXIOtVZzJlmqE6Ckp1YP/G7p+y
	 zKRH9Djabe9jWjWHmBuO2JTwydzfg1M8eidw6yzTZdyMWo0jp1CwusKZ1hiGulJE5jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654545;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=BmA0DP2Yz/S6e0HtROV2BtkOmVRn7593/Dpi2PaovrQ=;
	b=dvHM0V8H5kpo+bGwgZKVbzebKauyY6d5sA//aI9ulcQWqQ82J4M/GjkNo9WlgntjuSRX
	 RM5fH5Mq1Y36YB1oHNtf87mJ6Vyn2tY4/ktnGRIuhszcLRbLy2jlZfWsilYKfoQT237hU
	 Au+HJPRAMTi78s/xXoFTR/dX9PJpMKxJblVIlYOtiieY8wuJSIMml6Zm6EfxR2dKRxTUn
	 LtmU0blHASdrgGO14zbTw4PAjnpG92ZyxiHknb+3JEifYcRrHcprsrR92nu/NBBFk1dia
	 ZO0VXTNuT0Tej5GNowq8TDNJ40ocyXQFLPJdbkftm+KjEMMutM8/r8VzHEffJTh6CyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=e1eN4sHu;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66724606A31D
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 14:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66724606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=e1eN4sHu
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700584b33;
	Mon, 7 Dec 2026 22:42:20 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	amelie.delaunay@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	cedric.madianga@gmail.com,
	pierre-yves.mordret@st.com,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v4 5/6] dmaengine: stm32-dmamux: Use managed DMA router registration
Date: Mon,  7 Dec 2026 22:42:15 +0800
Message-Id: <20261207144216.935649-6-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa250f4a6d903a2kunmad5d328bf6c0a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHUIZVkhLGEtJH0IeSR8aSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=e1eN4sHuyuw997UOneuIrltQZm7AP5x2nStAx8+V00K1D2oO+mzz3z1hrLLd3na6wBHPy7OET/2T3ouQZRR3yc4Srb6zl+3TK+TXD6emmv/vTEPwzpYk+xTh5fQGl58adZctwim7AuoBQgFjxUu9aL0Jzzny8E2WoGYF/o3/SvE=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=BmA0DP2Yz/S6e0HtROV2BtkOmVRn7593/Dpi2PaovrQ=;
	h=date:mime-version:subject:message-id:from;

The STM32 DMAMUX registers an OF DMA router backed by managed driver
data. The router entry can outlive that data when the device is
detached.

Use devm_of_dma_router_register() to remove the entry before devres
releases the router data. Keep the probe error unwind for runtime PM
and clocks when registration fails.

Fixes: df7e762db5f6 ("dmaengine: Add STM32 DMAMUX driver")
Cc: stable+noautosel@kernel.org # relies on new API
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/stm32/stm32-dmamux.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/stm32/stm32-dmamux.c b/drivers/dma/stm32/stm32-dmamux.c
index 57318715d9f3..19a4e2eb640b 100644
--- a/drivers/dma/stm32/stm32-dmamux.c
+++ b/drivers/dma/stm32/stm32-dmamux.c
@@ -290,8 +290,9 @@ static int stm32_dmamux_probe(struct platform_device *pdev)
 
 	pm_runtime_put(&pdev->dev);
 
-	ret = of_dma_router_register(node, stm32_dmamux_route_allocate,
-				     &stm32_dmamux->dmarouter);
+	ret = devm_of_dma_router_register(&pdev->dev, node,
+					  stm32_dmamux_route_allocate,
+					  &stm32_dmamux->dmarouter);
 	if (ret)
 		goto pm_disable;
 
