Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386613;
	b=rDFlE2f9QsmE8A63LKeVS+d4ptV92PysaJ9df7qpM/wSH03h/XVyhLJp4pWoOP0y90Zr
	 NMjSWJPsensH6Qdlf1BOPG2Bk+HFIKH7JO46AvZYGf2wogmQvZq1rQeSZrtK92846fdsf
	 m69YXMUt/Y3d7/YxP0KGyUgL+iwlGiAbpSEoUKPJGN9a9EFhQaN71C1xqd5GSK/feT7Cr
	 f+QL9oFi1y/EKdFORLmP1DCDqNNtGSdvHbM3sHwAIX1jtvVL6XpZDjGZCZhIx9qLUTlxm
	 fK2PLajPvIw5FQ+dqo520VluXQf3LShFF2JjKWStETT3833neGNPBiRCQ7/MQxQYiKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386613;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=yLvVhYvLt2b9bNmU8bFTV8E2IbfUxp76skdgiGfbye4=;
	b=A9KtJFrsfQ1PjXQyKBtWUC5M/QM6qXnXVXR+30P3hHUZdQB0AjA9LiszeXEehLWOo2SI
	 AfJzzdUpEtoJL7QGVNvR41+RxXX/s2Y40DWMX1Lj1s5nGhX+K9N2GU2R55snTJc63eovz
	 FTVfbF+wxg90ZXUDA7sAeG1wtqZo/roV8lsi1sfRbfwwKVyyOBCkT6zZ0NY2Bk/5XeNRW
	 iqCyW3/P365sYkOklXWxbXx0weJ015qbuRstP8tysKyhnql2GloFHJ1rtv9xubGObQUW+
	 ho5G451Mn+LYD7cbtWN9SOzx7KR16ShE9mir3uhrh9xUBMAmUh7BhDm9s5NpYx1F2DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FdzDvBlp;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4D2606A330
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 12:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4D2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FdzDvBlp
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 572225164;
	Fri, 4 Dec 2026 20:16:49 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	vz@mleia.com,
	piotr.wojtaszczyk@timesys.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 3/7] dmaengine: lpc32xx-dmamux: Use managed DMA router registration
Date: Fri,  4 Dec 2026 20:16:26 +0800
Message-Id: <20261204121630.1720746-4-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa240fc588803a2kunm1884b72141895
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTEsZVkpJTRhIGEpIHUIfSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=FdzDvBlp2irgmQJT430vWOh+GPVdNo+jXpCVnKw271WJJtm02v1EVR66lA6WkVUlYlmqyRfwhnZJOIPOLjlSVPMc2LmyebHKSmdzsh/T5RNx6Ak7wRmyn4gTaT5j5OH/JjMuVp0Y0J3hnDJCFhA1Nqb7p3HaHzR+h2VrmFXjJKM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=yLvVhYvLt2b9bNmU8bFTV8E2IbfUxp76skdgiGfbye4=;
	h=date:mime-version:subject:message-id:from;

The DMA router remains in the OF registry after its device-managed
data is released. Use managed registration to remove the routing
entry before the router data is freed.

This issue was found by our static analysis tool under development.

Fixes: 5d318b595982 ("dmaengine: Add dma router for pl08x in LPC32XX SoC")
Cc: stable+noautosel@kernel.org # relies on new API
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Vladimir Zapolskiy <vz@mleia.com>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/lpc32xx-dmamux.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/lpc32xx-dmamux.c b/drivers/dma/lpc32xx-dmamux.c
index 33be71474..3218be8e8 100644
--- a/drivers/dma/lpc32xx-dmamux.c
+++ b/drivers/dma/lpc32xx-dmamux.c
@@ -180,8 +180,9 @@ static int lpc32xx_dmamux_probe(struct platform_device *pdev)
 	dmamux->dmarouter.dev = &pdev->dev;
 	dmamux->dmarouter.route_free = lpc32xx_dmamux_release;
 
-	return of_dma_router_register(np, lpc32xx_dmamux_reserve,
-				      &dmamux->dmarouter);
+	return devm_of_dma_router_register(&pdev->dev, np,
+					   lpc32xx_dmamux_reserve,
+					   &dmamux->dmarouter);
 }
 
 static const struct of_device_id lpc32xx_dmamux_match[] = {
