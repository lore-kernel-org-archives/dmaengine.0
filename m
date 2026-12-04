Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386611;
	b=Baj0wWy7eH8m9Lgme54Yd2YUG0HMqyg+vCWS6saxhztvkKGiqLcrs9aNd+slnINcaeLn
	 V9jivauuiYTAKy+dzbCn8/d9OgSX31X/ERRkxZ0aTIF+EjWekb36H3BbP5QIhE7a64h4C
	 SyZLwlERH+LSo2yczhvxxqhZMp8ZLv8GD2QyjxvjVfRVZopAgXDnIcd+0+QERoIAgDdot
	 XTen1Usm/xHhE3N4YCTP2/9EDaA0qiIaT/bCgTNbzj17Z3wF+/I7kNSj4OCC+2CAFOWVE
	 xN3nLZi70fe9Hk4LeDpdfGrnp4yQEaMygyRhP0TYbsQ5qEOIXtmkQIYb/2a81dzZHhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386611;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Gd3N1k2S4prA5kSN2sm7N/HC+HNijR5CMy8rhTdGiPE=;
	b=VTJxSeRCQ8MdCjYzd/H6THjjZe+jgA+pN++n5qKeB6BfIZ76eZsElfXk8RJVyWpHfSU7
	 7ZXifnPfij42w8tAi0A4KRRFexeM6TbCvQ3A6MO47WhlYVrE86ZJw3MtmJAEpAbrQEnw2
	 tyzyj+RI2tg1FlVrQwZuhsczpuPs0g2732Vu3OrDHaEx8iSFaFeFzX8gI6NVBfdsRfU1+
	 vOyfnXIg1rcdJ/6TE/7BHbaRaUn2LRfe7xN8gx0myQUpkhxJKPvP0zA38nmvsAWQwc1x9
	 G5X4SOmLew+SSoABjlQbiXw8p48qKON4oTH1t5Tyr8YaamNGMfmc1bDoyGOidMFR8LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=DAeuKERD;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF5A606A332
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 12:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF5A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=DAeuKERD
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 572225163;
	Fri, 4 Dec 2026 20:16:47 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	vz@mleia.com,
	manabian@gmail.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 2/7] dmaengine: lpc18xx-dmamux: Use managed DMA router registration
Date: Fri,  4 Dec 2026 20:16:25 +0800
Message-Id: <20261204121630.1720746-3-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa240fc501703a2kunm1884b72141891
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTkJOVk1DSkxNS0wfSh5KTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=DAeuKERDH+MLKTgWpR6yAUPlv0BqT29l5MUxjUPRLWyxzUK60KGizdip1SJUf9bdSS5qXptvn8ZjW+vJK7zVljU8v3WddVJJiZA/zHiZpL2GLOuXSjKSnlAXrG659cIDuwXGStii1A4cdOvB/y9L0K8Vx+xu2IZpAS4domoc0Dw=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Gd3N1k2S4prA5kSN2sm7N/HC+HNijR5CMy8rhTdGiPE=;
	h=date:mime-version:subject:message-id:from;

The DMA router remains in the OF registry after its device-managed
data is released. Use managed registration to remove the routing
entry before the router data is freed.

This issue was found by our static analysis tool under development.

Fixes: e5f4ae84be74 ("dmaengine: add driver for lpc18xx dmamux")
Cc: stable+noautosel@kernel.org # relies on new API
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Vladimir Zapolskiy <vz@mleia.com>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/lpc18xx-dmamux.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/lpc18xx-dmamux.c b/drivers/dma/lpc18xx-dmamux.c
index d3ff52195..0c6758c53 100644
--- a/drivers/dma/lpc18xx-dmamux.c
+++ b/drivers/dma/lpc18xx-dmamux.c
@@ -166,8 +166,9 @@ static int lpc18xx_dmamux_probe(struct platform_device *pdev)
 	dmamux->dmarouter.dev = &pdev->dev;
 	dmamux->dmarouter.route_free = lpc18xx_dmamux_free;
 
-	return of_dma_router_register(np, lpc18xx_dmamux_reserve,
-				      &dmamux->dmarouter);
+	return devm_of_dma_router_register(&pdev->dev, np,
+					   lpc18xx_dmamux_reserve,
+					   &dmamux->dmarouter);
 }
 
 static const struct of_device_id lpc18xx_dmamux_match[] = {
