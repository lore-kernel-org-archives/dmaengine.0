Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903593;
	b=yvH8BLCWj39CMLW44lxMyjfL4jN6/19ZnCF7RTjmzmx+dwU/wiF8QTCgFEnrHWuDTVlm
	 pPPOBD+tyjIzr7Rz+FhKSok3Gp/e5DTUFQpYKEg5wlm66f2xJCPridt3JoatPwdZKJiZf
	 4wk7kTNY9Yq10xMz1aorIDTa7e5PeVcEtytgwIFhuKPVrwCexYr10kzLEo8ZkKSZOQgJU
	 BCI1EYs8NKaBtFEayeWEeg/vYviePVpUPxTrIg9BcsajimuGijcOtzIh0EsJ0wjP/nb0u
	 /tiHHx8/YuJjo12gPdvnaiQaRKAqNgZIXw8Twx1PSy67bIRUQDCcirmeZT5v+tYVhnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903593;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=zU8YfehPg/cfhuSjEk8gMSP68qDRthnbnbnhmF37vl4=;
	b=xojzpi3oLp14YJGcjJl5Ju4Lznk+RyKJWtnsaD4vGRCz3Gw8k83+IB7Bgdulzy4q8veW
	 dkynkExosW55qXenuHP5BwbUSloRcM0wtm2CLQW0qO9rXRQfuPu478602kMGqBnA6eLdY
	 iwqsVK2DdtNuObuHcq70bxnyzpT6EsA6WqFeHc5Ehxe4EdcRWNQBzEQunIg0R6UBjkuCO
	 OfYxFBG9VyiMQkIAs6Ai0j+qS5oxn+COM4y7yuMmqpc+5sWUzJAIdxAEcQtOMZmwNDf+0
	 O8FOj/7tfRx2aDqqMPVbjXeRRVXChqQSXFvMxYU3XJUF/LBSLpfwputTQTW2/mfM/LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=AD4QQCUQ;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B2E606A336
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 11:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B2E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=AD4QQCUQ
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7075796f9;
	Thu, 10 Dec 2026 19:53:08 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	daniel@zonque.org,
	haojian.zhuang@gmail.com,
	robert.jarzmik@free.fr,
	amelie.delaunay@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	dmaengine@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: [PATCH 2/3] dmaengine: pxa: Fix potential stale OF controller on unbind
Date: Thu, 10 Dec 2026 19:52:55 +0800
Message-Id: <20261210115256.122293-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210115256.122293-1-202300460064@mail.sdu.edu.cn>
References: <20261210115256.122293-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25fccd43303a2kunm06f844f580610
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHUxCVktOT0lITUkaTU1IT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=AD4QQCUQgABGSyxvdAcsQDIX7Wl/MLfxXIldJOonog3XPmyaPONcqPKSZHW6ahKUl1z66uhX0KqdrH/Rno0OslqSkfGKCEf1HLUgvOs3QilrzwUSTkQqQUyHHFerISL57BhipyiI9z8hv+a+6WkioDcvBg0Tdu25zBKSz1nOzMQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=zU8YfehPg/cfhuSjEk8gMSP68qDRthnbnbnhmF37vl4=;
	h=date:mime-version:subject:message-id:from;

pxad_remove() releases the channels but leaves the OF DMA controller
registered with the device as its callback data. Unregister the OF
controller before tearing down the channels.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: a57e16cf0333 ("dmaengine: pxa: add pxa dmaengine driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/pxa_dma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/dma/pxa_dma.c b/drivers/dma/pxa_dma.c
index bf03009bb966..1bfe4973cb1e 100644
--- a/drivers/dma/pxa_dma.c
+++ b/drivers/dma/pxa_dma.c
@@ -1224,6 +1224,9 @@ static void pxad_remove(struct platform_device *op)
 {
 	struct pxad_device *pdev = platform_get_drvdata(op);
 
+	if (op->dev.of_node)
+		of_dma_controller_free(op->dev.of_node);
+
 	pxad_cleanup_debugfs(pdev);
 	pxad_free_channels(&pdev->slave);
 }
