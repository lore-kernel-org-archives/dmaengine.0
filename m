Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654543;
	b=illcQl/zFSACiLO1UaOSaCoVaRvQiHBN8wQoF1plL/RqHVKsxTqcNORqkFEseiNJOfKQ
	 Bqbq5rmUGVfskI5a3h2Pl1YqUUcrNPXbnkDtC26T2wWaN+oWlbDlD3QHgcmMzuxbtebG0
	 kIRTe8s3m+CPNgjqvkf9zx21ZBV1sWPn9ua35zjd1tc4joWsofGswPqVDNidnCTUJq8jP
	 Wa9EQA7mm53oxBnC8OHzs2uphuQcNH7E1ze719LxzqBWCwGiqsje0qu+GuV7z+0+JO/JA
	 cegUgx2agjatqHlYKLfOHlJvXJLnCCT6zuu9kSJMebwa0Z3yGvXDbF6b2Hb/IsXifyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654543;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=TCb0zjAC2s9j3qLJZOGCD4GE+lDmiWZF6tfNiDmUzW8=;
	b=gBumEfqveCeBnHh205lcfZTkSU5taXkFd/LDrO9/13Eh9jRtmVG/kMWTXCeRbnc2wo3K
	 c97muFtFNOuVr9f9XDKeBbGAlXkgZC9ENt4HxjkZKvr55G/8DgGuzFxNGCs+qeP5vOdFo
	 rV7UyYs7fC6F8kw16+SNPGUgBl0v8MIHYHxJyInMJTxeOq0vHskdOzuJmv3aVIdPakO0U
	 pZ7rclScRemE8Wxk/PNpPzMTll7Jk78ZLKpmycjFvKOFgaN2eQ8u5enrzdisqbtA5+nKf
	 S1HxEV3cY32oErCx6hmKz72NxdI5yLlqdU4brLGwx327oPB/Mgd9fNBFCHmV2RVnbWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=CGkJAECs;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0B9606A69C
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 14:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0B9606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=CGkJAECs
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700584861;
	Mon, 7 Dec 2026 22:42:18 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	vz@mleia.com,
	piotr.wojtaszczyk@timesys.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v4 3/6] dmaengine: lpc32xx-dmamux: Use managed DMA router registration
Date: Mon,  7 Dec 2026 22:42:13 +0800
Message-Id: <20261207144216.935649-4-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa250f4a0ea03a2kunmad5d328bf6c04
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGB9OVh9LHU0dQ0JLQ09PTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=CGkJAECs+EGF6OUVY4fbSda712oiPcnwtJ34hT8cSygQOM5oZ8UFTk/+d12ojKcYk9M8CXPvuqMYQ0wVKN++9cnryFDPZbGjfKj32t7P7Qmf6d32C/2tZhCZQs+hnUwXrzNSkKYkZbc8E9PGpeVrMN8Y8MB1LL6avGeWLYiY8sU=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=TCb0zjAC2s9j3qLJZOGCD4GE+lDmiWZF6tfNiDmUzW8=;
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
index 33be714740dd..3218be8e8eae 100644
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
