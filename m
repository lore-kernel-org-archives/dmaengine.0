Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945671;
	b=e+uuJ6FdbwL+TIFyV5K4SCW8kkPfoWIxpjMfFuB+GrZmsLY4Bav7BQeNvm2BsdN+bIR6
	 IMr5JuFkNGu6hSYLFfw4/C71gjNzW1C3Uw1hHit/A2esGooJd2lJWfUT1AptWwQuSX3QR
	 XLprPm6OkWKQ9HofywG3h0ETNP1ga2K8CR17+9LUEiD2+1Zk2XG9ClROSdYNMSC/NT4z8
	 5LtaGp8rjmtItpJOU8fOMuZuPTy7FWPq+Rflr87H/gESpp9mDN3X2UmLi/wTF4FsExxUa
	 Lq+MDGxvsUYJIqQ4b+8a67avkIpp8RoztSYmWKG9QL4BixhuLf0zsA7g5qUpWaNEMgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945671;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=tds4tD9n4tzZ5rQsPtOzhgMCHCMUv0r4XuA3s9QiuLQ=;
	b=G17pfFZdHTSCuwakWmxkMaYR+HXUuzlO4/D97WQuvl6yjdxR3moCCgNLy5JHLgXeFUss
	 quHHEaFcuQvnyj/G64JkmLHy4+pQSJ8G0+sxvqpb7//21XspOwO9xrMYh8QnKhVxTnuvM
	 g52VAk3jywthmIzUzE7UrZDlthvTYgrb62GmKoZGW7qo7i9FrJ5e2wRaPI9Am/3Nb7jQ8
	 NrmL70YsnCh42VYSoPwvG1CECCj3xilRlUKDlICYGGOHJLESstN2sKDWV4HE9oF72qFp0
	 r1+6JtqlwXZacYfOP+JEoObIodEV37fLfDZNK9DsABFUM/cIQpDHgkCsbaR5fEUDOJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FIdJkbVL;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38CE606A335
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 09:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F38CE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FIdJkbVL
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f96;
	Sun, 29 Nov 2026 17:47:42 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org,
	mallikarjunax.reddy@linux.intel.com
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH] dmaengine: lgm: Withdraw the DMA providers on removal
Date: Sun, 29 Nov 2026 17:47:41 +0800
Message-Id: <20261129094741.1691754-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa226b406e403a2kunmfb963ee23ff274
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHh0ZVh5LHRlIGhoYSU9NTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=FIdJkbVLjLBNpy60P63dcuQI/6mpAARiKs0d0o2IHLqaCmVqAL7dfbxpkKb+D2nGe6ynvuGMS35JduGP5KdzzF4gLBhsoc5iLaG5Re7V9m/LZ4+zXhyDQ91iQBxlwvYMjvrrMReJF8HJs375hap8sIurESMGINMbxuWJZ6ovO7w=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=tds4tD9n4tzZ5rQsPtOzhgMCHCMUv0r4XuA3s9QiuLQ=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The OF controller and DMA engine retain the device's channel data
after unbind. Use managed registrations so the controller and then
the DMA engine are removed before devres frees that data.

This issue was found by our static analysis tool under development.

Fixes: 32d31c79a1a4 ("dmaengine: Add Intel LGM SoC DMA support.")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/lgm/lgm-dma.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/lgm/lgm-dma.c b/drivers/dma/lgm/lgm-dma.c
index fb024946c8cf..5a35ae820761 100644
--- a/drivers/dma/lgm/lgm-dma.c
+++ b/drivers/dma/lgm/lgm-dma.c
@@ -1694,16 +1694,15 @@ static int intel_ldma_probe(struct platform_device *pdev)
 
 	ldma_dev_init(d);
 
-	ret = dma_async_device_register(dma_dev);
+	ret = dmaenginem_async_device_register(dma_dev);
 	if (ret) {
 		dev_err(dev, "Failed to register slave DMA engine device\n");
 		return ret;
 	}
 
-	ret = of_dma_controller_register(pdev->dev.of_node, ldma_xlate, d);
+	ret = devm_of_dma_controller_register(dev, dev->of_node, ldma_xlate, d);
 	if (ret) {
 		dev_err(dev, "Failed to register of DMA controller\n");
-		dma_async_device_unregister(dma_dev);
 		return ret;
 	}
 

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
-- 
2.43.0

