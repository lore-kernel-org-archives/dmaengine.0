Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945667;
	b=1vgQ7dlxvIqxOPltEuDRy6bDo+w8p/c+Wv5fJomk6HEeit9vZCk5zvnkeJ8z1Aj4wk7N
	 veFil5CRAzTLBD61v9zeGymHVqafkMzh2K66PTE/OAY4D99WUwdtX2VcJZrDj7NbW3bk5
	 WSeSPWV9ydXARufRXofVZTGGbB5U1D0nefXdgpA6tYSW0ELlRd1vJ78gBYrPP6f1VPC/k
	 XxX2WhSLGtCo88dRRhJ60qtmoJTodwgSnm2chMNYfooWHwFNkMhZAXu5XVay3DUpfVZpH
	 YMfPQHviCOj2+ju3ER8KzmLteyQDFpq0swLRJ1tG84+o5ip8INUmEJGyfpjksSqFUBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945667;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=/7Pdjnc/IUz/5qJKa5ZELhl7BD9znH434XKAS1YshPM=;
	b=AaGabkGp3XaXao81dSVA/XT6flpGIe7HwitOQ5nQntcZmG7xzU8xpAqcvFxmNwsmko9b
	 C6yiRjkV2C2Sswm+Yse7veydsKU9TEL8aIpEWhIPxtazc1WProfHnr0jtXAkGFD/JHzyu
	 QKiWQYtTH2Z3oqgM8WDdKtE6fUr2bm0ePSUdXGo0i/zli5pVERLIoNBXhRl2Nx5kij2Zn
	 KmTE8DUM3V4DcvIXck8lBLtSFbRdWqG664Lr8zBPWCCPfVDeaQen6ixsClm2KgIRv32VF
	 YfuQNgsEdHB3zHpucP5A+K2G5Vh6gYWzVPIyeHM+vNo74fa/zEUebW3+MeVT/lOu5Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FoAE4WTc;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8000606A325
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 09:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8000606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FoAE4WTc
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f98;
	Sun, 29 Nov 2026 17:47:43 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vireshk@kernel.org,
	vkoul@kernel.org,
	miquel.raynal@bootlin.com,
	ilpo.jarvinen@linux.intel.com,
	andriy.shevchenko@linux.intel.com
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH] dmaengine: dw: dmamux: Unregister the RZ/N1 DMA router on removal
Date: Sun, 29 Nov 2026 17:47:43 +0800
Message-Id: <20261129094743.1691766-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa226b40c4703a2kunmcab2314c3ff276
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHktKVhhOTx4eTkwZS00eHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=FoAE4WTcSTxuTNDmrhs1ff2IvcHe/TntSMWUDGwlcRNxtTZjiNsPz9Sc6ptWHdOsjtitYI03534y8P5101SNuYvLwGmyiv9w2IoWJqBlf7L+sXJ5nDP9EYgooYQ7WbN4+lHhp+7xMgqTX3OO9SKWZaxyi5gCR+rymVcLS5lS2Eo=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=/7Pdjnc/IUz/5qJKa5ZELhl7BD9znH434XKAS1YshPM=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The RZ/N1 driver leaves its router in the OF DMA registry when the
device is unbound. Unregister the router before devres releases the
router data.

This issue was found by our static analysis tool under development.

Fixes: 134d9c52fca2 ("dmaengine: dw: dmamux: Introduce RZN1 DMA router support")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/dw/rzn1-dmamux.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/dw/rzn1-dmamux.c b/drivers/dma/dw/rzn1-dmamux.c
index ddcd111d57ee..a2b106eb27d5 100644
--- a/drivers/dma/dw/rzn1-dmamux.c
+++ b/drivers/dma/dw/rzn1-dmamux.c
@@ -149,6 +149,11 @@ static int rzn1_dmamux_probe(struct platform_device *pdev)
 				      &dmamux->dmarouter);
 }
 
+static void rzn1_dmamux_remove(struct platform_device *pdev)
+{
+	of_dma_router_free(pdev->dev.of_node);
+}
+
 static const struct of_device_id rzn1_dmamux_match[] = {
 	{ .compatible = "renesas,rzn1-dmamux" },
 	{}
@@ -161,6 +166,7 @@ static struct platform_driver rzn1_dmamux_driver = {
 		.of_match_table = rzn1_dmamux_match,
 	},
 	.probe	= rzn1_dmamux_probe,
+	.remove	= rzn1_dmamux_remove,
 };
 module_platform_driver(rzn1_dmamux_driver);
 

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
-- 
2.43.0

