Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903591;
	b=TjEWDF66k0vwb8z9pPvIHwFgrQSgVZ5lVfFiWJgcisYs+8eNAoPIlE2sKoxF6RPpL5p4
	 +iX2KQ5NW8yP/paCYRyf2WWakeE+gn2PWnbzoJll3NZ5T03nhutzeptEiQik0Y+xgyDKY
	 GlMCxE5GmR7RZCAVbOmPZTtJk1kzDp9G8CqLi/HJRJZ6Qbrct778JdDoT0yBcPFg38JqM
	 tMruZtVFB/NeExloe7bZHfWiN4rBYo0hVmcy+VGMXr8jMwu9l3V2ccGmSgQdkZg7DB7/m
	 VeboFDFr92e/OtG07ZETjd5ABTveOqE6nyrXSZywsS5bFUbdRhRAqflkIbaunyI9dAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903591;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Dfu63juPzmLoP+024PF3l+8+fezJ+49zNVE1GDRvJ3s=;
	b=n/O8xlLVQIk5FvBTgZTKuPBuglEHyY/2386uFbfqq3hfE9iWRNVDplB4KuzKwdZrPti9
	 g3LYXckGAZZ3tqETwb1fOgvoo78Nid4irQw7mSDTQ6PmX3OHK1xU2+jaOziYA0kptYKCz
	 x1SHcZ4qNazZl9poiFEztWLVCgKJHy/4OGyHlJ0Y9GqPKwnjLP0peOrBAiBwoaBKENfpv
	 1doO9TZo2y5FDCnzcXzmyXsLe4Egi8jC4lc2eC1XzzEYKXSdRnu5P+zlATJCuwxkrkP55
	 xs69ishWWznf4nlgfclSYB1EGBl9PorNnAhypxYvgtGFGStNzqsq7WeOp25Ws/MJNfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hXoujxJb;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDD4606A323
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 11:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDD4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hXoujxJb
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707579cab;
	Thu, 10 Dec 2026 19:53:06 +0800 (GMT+08:00)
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
Subject: [PATCH 1/3] dmaengine: bcm2835: Unregister the OF DMA controller on teardown
Date: Thu, 10 Dec 2026 19:52:54 +0800
Message-Id: <20261210115256.122293-2-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25fcccb0503a2kunm06f844f58060d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHkIYVhhCTUsaS0NCGktKSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=hXoujxJbvDPj1Iz+PAOTxwBRgLtElvwSoW1sPzymh2/KPNKMvXgPmDqP1VbfOwbvt+JB40/WVpsKg2U8ehHJSXWsSb39iQHceESRHfSMbfS4e4wwNjJET5xoyLUtCpg4o7j/NpUn/JNiBLNOaJR74rxvA0nSBW8y1b6nQphCmu8=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Dfu63juPzmLoP+024PF3l+8+fezJ+49zNVE1GDRvJ3s=;
	h=date:mime-version:subject:message-id:from;

A failed DMA engine registration and driver removal both leave the OF
controller registered after its channels are freed. Withdraw the
controller before releasing the channels on either path.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 96286b576690 ("dmaengine: Add support for BCM2835")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/bcm2835-dma.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
index d41b0f6ec427..aaf67f97ac6c 100644
--- a/drivers/dma/bcm2835-dma.c
+++ b/drivers/dma/bcm2835-dma.c
@@ -1011,13 +1011,15 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
 	if (rc) {
 		dev_err(&pdev->dev,
 			"Failed to register slave DMA engine device: %d\n", rc);
-		goto err_no_dma;
+		goto err_free_controller;
 	}
 
 	dev_dbg(&pdev->dev, "Load BCM2835 DMA engine driver\n");
 
 	return 0;
 
+err_free_controller:
+	of_dma_controller_free(pdev->dev.of_node);
 err_no_dma:
 	bcm2835_dma_free(od);
 	return rc;
@@ -1027,6 +1029,7 @@ static void bcm2835_dma_remove(struct platform_device *pdev)
 {
 	struct bcm2835_dmadev *od = platform_get_drvdata(pdev);
 
+	of_dma_controller_free(pdev->dev.of_node);
 	dma_async_device_unregister(&od->ddev);
 	bcm2835_dma_free(od);
 }
