Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946648;
	b=A0PTehjImaMhGtCPV7CDW39z3Vxqn2FNtcU98kdlYel5TTHg6hnctOKKOPyRUbbCRup2
	 tkcaue0h7yk5mDJ32QIKyT1p08mdXtp2wfQcLIENYcpoL6dnr3NvjOxTK89un5LD/4AyU
	 DVJ0qvb61qFlkpm8VQBAcjaPF48GkrvqfuC2loKFVKFIKX0OF3MPEIwkfBED2DS9oRag2
	 znpo9JDvFaO14Qxvi0/bIdKBnvLHRk2V3TagJpeouk11LvjyxtjZCkpPBhph4nfcEaogM
	 BZGDDHLkBzBnCVUs9fZBIVV9c7DZYOJrYR68CkO+ZWI8jqD3CBafMsHqF16jwhepJhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946648;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=tMiPVXEkfBKQQqDgKDqlWBbUdSa7QRP1udGblUH76Gk=;
	b=lIN1keLFikPiOlV4ZWiyRPJ0ZzS2d0EeCQHstwN5/Seonm3re6H8YGod/UPl4BVvLHwX
	 3B/fsMcmZNzeR6SW2SKOF4cRIa8BbHPuj8D2il9mokVxn78gzvd6gw6CZ2Xm5Q0YlqHql
	 eLH8HcdCU1hjUHXfT5ciIco5L8VaRnGvVupR6eZq9tlOQ7B8XFBOKechrzBF/L0RChELm
	 gVV6qQ0nHJckwF2ezcaxVUTyZA4YhYb96Ll6ByJKnCNOrgwlcdnM/uhYYqWo0L5QplqL8
	 8bM2AUPj/RbfyB6h2OW9zFDpWL2UZgx2bp+nyOfMcu4f0uAomu2sb6UDTca2glwSyRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bjbEG7Do;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E2C606A336
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 13:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E2C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bjbEG7Do
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71da8da5c;
	Tue, 22 Dec 2026 21:37:15 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	dmaengine@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] dmaengine: bcm2835: Use managed DMA registration APIs
Date: Tue, 22 Dec 2026 21:37:15 +0800
Message-Id: <20261222133715.3587181-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa29df8758f03a2kunmc0d905cf11c52d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkkfVkIZGE8dGR9MQ0hNGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=bjbEG7DoONRjctnxGczRNrn5BC4KRFMGqgodTm/jnxEz8V+Gn3SRhj4f212wtRZsW0dbYxj7FsE51OzQwGFJmO9iVlQ6Ua0AiydYPN1L+KKlXePtBXUrDRoN5NZuFMwPfJONLtBs99pmeFLky8Iq4aJCXGLkvbDD3ackzRffiyU=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=tMiPVXEkfBKQQqDgKDqlWBbUdSa7QRP1udGblUH76Gk=;
	h=date:mime-version:subject:message-id:from;

The BCM2835 driver leaves the OF DMA controller registered if DMA
engine registration fails or the driver is unbound. A later lookup
can then pass a stale pointer to bcm2835_dma_xlate().

Register the DMA engine before publishing the OF controller and use
managed helpers for both. Install a cleanup action after allocating
the channels so that devres removes the OF controller, unregisters
the DMA engine and only then releases the channel resources and
unmaps the zero page.

Fixes: 96286b576690 ("dmaengine: Add support for BCM2835")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
Changes in v2:
- Use managed registration helpers and drop the static analysis
  paragraph as suggested by Frank Li.
- Send the BCM2835 fix separately from the other two drivers in v1.

v1: https://lore.kernel.org/r/20261210115256.122293-2-202300460064@mail.sdu.edu.cn/
Cross-built bcm2835-dma.o with arm64 defconfig and W=1.
No hardware testing.

 drivers/dma/bcm2835-dma.c | 37 ++++++++++++++-----------------------
 1 file changed, 14 insertions(+), 23 deletions(-)

diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
index d41b0f6ec427..2c13000face1 100644
--- a/drivers/dma/bcm2835-dma.c
+++ b/drivers/dma/bcm2835-dma.c
@@ -822,8 +822,9 @@ static int bcm2835_dma_chan_init(struct bcm2835_dmadev *d, int chan_id,
 	return 0;
 }
 
-static void bcm2835_dma_free(struct bcm2835_dmadev *od)
+static void bcm2835_dma_free(void *data)
 {
+	struct bcm2835_dmadev *od = data;
 	struct bcm2835_chan *c, *next;
 
 	list_for_each_entry_safe(c, next, &od->ddev.channels,
@@ -999,20 +1000,19 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
 
 	dev_dbg(&pdev->dev, "Initialized %i DMA channels\n", i);
 
-	/* Device-tree DMA controller registration */
-	rc = of_dma_controller_register(pdev->dev.of_node,
-			bcm2835_dma_xlate, od);
-	if (rc) {
-		dev_err(&pdev->dev, "Failed to register DMA controller\n");
-		goto err_no_dma;
-	}
+	/* Release the channels after both registrations have been undone. */
+	rc = devm_add_action_or_reset(&pdev->dev, bcm2835_dma_free, od);
+	if (rc)
+		return rc;
 
-	rc = dma_async_device_register(&od->ddev);
-	if (rc) {
-		dev_err(&pdev->dev,
-			"Failed to register slave DMA engine device: %d\n", rc);
-		goto err_no_dma;
-	}
+	rc = dmaenginem_async_device_register(&od->ddev);
+	if (rc)
+		return dev_err_probe(&pdev->dev, rc, "Failed to register DMA engine\n");
+
+	rc = devm_of_dma_controller_register(&pdev->dev, pdev->dev.of_node,
+					     bcm2835_dma_xlate, od);
+	if (rc)
+		return dev_err_probe(&pdev->dev, rc, "Failed to register DMA controller\n");
 
 	dev_dbg(&pdev->dev, "Load BCM2835 DMA engine driver\n");
 
@@ -1023,17 +1023,8 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
 	return rc;
 }
 
-static void bcm2835_dma_remove(struct platform_device *pdev)
-{
-	struct bcm2835_dmadev *od = platform_get_drvdata(pdev);
-
-	dma_async_device_unregister(&od->ddev);
-	bcm2835_dma_free(od);
-}
-
 static struct platform_driver bcm2835_dma_driver = {
 	.probe	= bcm2835_dma_probe,
-	.remove = bcm2835_dma_remove,
 	.driver = {
 		.name = "bcm2835-dma",
 		.of_match_table = of_match_ptr(bcm2835_dma_of_match),

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.34.1

