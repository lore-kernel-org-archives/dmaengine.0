Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903595;
	b=Y3QYMDjJFyV2et5RZZG/WBykDqw9+Zr8lGXA5/82Gc1BQJeV1r2ohUeZ2XI686Fdpw7E
	 hh9fQOlYXdx7q5fjLM7Q7aRvrP/oViqlQp+jgT1I/Xxp6ez1v0KwqChicvO1UBt59D2Nj
	 jmStW+psTAuApl/xw6CEGojiNeADpoSC8dx/Kim0IxSZPqZA8PK8j4CrQ8FyGaCqyyGJ7
	 rNeAHV2uQcw3QAGF2/WU7QPFre25MA0+HtGSMIkzOqbHqgJnJOZ7fRju2w/I6yantI+IP
	 e6RWEmilNJ84qSHz0Ihhd8t2SLKpH+ANoq+CBBdzNe6OP0qXUti4iW+1NbmRvkKL+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903595;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=cw2RyapV+prVEY4OH9ecmSc7CvRKjtFbpNNiL1nPzhs=;
	b=iENLxW0H2HoZ+QSvFwhA11R87VddI0j3Hsl6v0A9mRxPdjcmZCkjl0PTKKna1OC+usMd
	 vN/oeVSIc3ls8wE3rTHAdIVX9IQK+iBCBZxOBlYK2gE8heQ+9KUTAyAXBlLN64JQiSfFP
	 07bzLT6i5ybUeG4VYkNzhIavR/c465Q7dgqswXphtS2hP+ZAIW46hmZm5D+PCgllndvrF
	 IDOLerQx1lBVCsHFmk7NAVnPp8/cN/P9hEp9wGX9AM6HZwpqBHIojGT92r/vWlOuwLRv+
	 XSgs8WYBlryWqERqOA6P4OxRaLjmM/ZvNrpBZ0M5RgRYRqWbaZJg4z6lg34l30dx8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=UqjmuHUU;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BF9606A336
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 11:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BF9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=UqjmuHUU
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70757a34f;
	Thu, 10 Dec 2026 19:53:11 +0800 (GMT+08:00)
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
Subject: [PATCH 3/3] dmaengine: stm32-dma3: Unregister the OF DMA controller on removal
Date: Thu, 10 Dec 2026 19:52:56 +0800
Message-Id: <20261210115256.122293-4-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25fccdd6c03a2kunm06f844f580613
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGU1CVkpPTk8YSEhKSxkfGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NCSlVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=UqjmuHUU1JENIXF9v7mOkRuHO9KvEeyNVvh0ES63eEDot2pS9so7xBbOnhgs6VCd3Kiv5XodgClf98X6lxoS2mRVmJWvSwG/xabiN6xCbOs5hiiQXoLG7QZYZ3iz3VQi2DDh3XLStmXqxP7EWwZ0nOqIGs9/nV2t/YrsuSn8s/U=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=cw2RyapV+prVEY4OH9ecmSc7CvRKjtFbpNNiL1nPzhs=;
	h=date:mime-version:subject:message-id:from;

The OF controller retains a pointer to the channel data after device
removal. Unregister it before disabling runtime PM and releasing the
managed DMA engine and channels.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: f561ec8b2b33 ("dmaengine: Add STM32 DMA3 support")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/stm32/stm32-dma3.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/stm32/stm32-dma3.c b/drivers/dma/stm32/stm32-dma3.c
index 34d913b09453..2612f2134b28 100644
--- a/drivers/dma/stm32/stm32-dma3.c
+++ b/drivers/dma/stm32/stm32-dma3.c
@@ -1921,6 +1921,7 @@ static int stm32_dma3_probe(struct platform_device *pdev)
 
 static void stm32_dma3_remove(struct platform_device *pdev)
 {
+	of_dma_controller_free(pdev->dev.of_node);
 	pm_runtime_disable(&pdev->dev);
 }
 
