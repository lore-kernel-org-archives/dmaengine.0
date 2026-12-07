Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654548;
	b=r/9psuo765v8+N90SZHh+NN5sPegpV3kTeog5PNltBjWBokcRH95WWYENk0vlX9EREDZ
	 r3oYFZCGycu2lOHjFQDfXEiKdaDHZ3W5ZSNzoNvGGL4F1xIsFVtmFbjOFS6SwqxeDT+CN
	 SEQ0VlvYtR1ktB5Ebl/6rqm3a6/iml9zlHESG4LIjD5qINy4vPqAqebMIl/98OMxF00x4
	 7vWySgozDgclkjCMA+0JB/lVU90mAaTijlabM9qI70Z4/N+COtWv1TIf1a7fpsqM1XYUO
	 u3h0YtXmWTbD/IqlAAMBXsx2t00MMwcF5aFuF+aXpZCuUgb5BMc3ocxDdoSDUhjXmHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654548;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Pn+a+Fr7hQTPxeTUnfB1vxT3DIE3BlJmoSfaoBkwzHQ=;
	b=ofpB1pfAPtS0imXjsY0ftD2vRiwdp8WwaxSr4ZWLrdlrtlgoa/ykY4FnlG9LUk8TnmiL
	 rAHxhsevZZ+863rcs2reLToMmUGjFauYxh4XGBn+bysVDyskXI/Pt9ztOc6dbXNlwJtyI
	 arxctOf2F3JTWr5X4uqMyyloWkMdxwQtDIndzQtGDVXKDuufcZyDTjZ9rDkYsOXfBhSGd
	 qSIxeuHhgde+PtZZrRD8tX2ks+Wc+4+1epOnQznGOLBPyT1ey2jYFvFdsKuLgglfh/wae
	 i4aDB50uHdxF5zu4ny18MfC2C5l2+6MM+1/yuLGJzfm386svFgtkmfemWKYvrDHPzlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=YufoNO0Q;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CE8606A335
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 14:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CE8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=YufoNO0Q
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700583862;
	Mon, 7 Dec 2026 22:42:18 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	vz@mleia.com,
	manabian@gmail.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v4 2/6] dmaengine: lpc18xx-dmamux: Use managed DMA router registration
Date: Mon,  7 Dec 2026 22:42:12 +0800
Message-Id: <20261207144216.935649-3-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa250f49e1503a2kunmad5d328bf6c01
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZThkaVhoaS0xMTRlPHUIYSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=YufoNO0QzKd3GgiaajnYXQUHiSpzRF7LUBw3U+eImHEIGLxZkudf3WFjft4Gu3KEXtUVnggialiIQ8v6QG3QiiyXXPEBz11aBnX8Z1UYxuVvDc10SaryeySjvIOSPERG300u405zpr5WXiACr2VMeuubqf8fpiXYZ8H5v4y9vj8=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Pn+a+Fr7hQTPxeTUnfB1vxT3DIE3BlJmoSfaoBkwzHQ=;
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
index d3ff521951b8..0c6758c53a72 100644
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
