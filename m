Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386615;
	b=m19+4+eGoDAT6oTNj+VsgKh3BOMXnOPlv12h0rljio3WqFXHCTfPtNAmyhiw7f+cyT6X
	 ff5DFAXikbCVHJebaGqQPEOUYdClCB8WG0WAvrnL/cRuPaZoILGcrMVqLo6hZzwN10Qmn
	 Q7CkLmNxrDQBP+zm4WIt0hutsFqUi7nEF1jj/8Fy5+CdZi2RzTSzl1xOQBF9heEzIqaOs
	 9hpUxliqE3celGdZ1HFHtSonKSipqpwzd9d7t47Fcc/Z+oX/ZCev0spq0IDrys675drI7
	 UDwXnaEDYlaDQQl7wEC/3Jgqt/LYxmj1H1oVxaKvY83Iqs8Z9Kf4XH7nBrMSCMYtuAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386615;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=I80IF9ch8+0zAY3CikN4Bag65A8vnSyYVP7HGubiKn8=;
	b=4QXnseKiFFymacCu0EhFcgkTrYyucQNpLzRolpJNfa5FfL9Jo7J1KXExba89YzCag78B
	 Bu2c8oHf88ROho16Bob6jnTMoAfX1UIPQIMdBkOTChhLc6BXSR19FgUIEny1yr6VfPr9b
	 V0PEHajylj1s43CjPAv05huWeJlZMhgJVtMJ8HzKr3M1HitB5xSyDZ7U0HruATS7ilOgV
	 p0PzEIfNWLgbf/ro9zXcblNbfbQV5jBtMjrGsteSa0ptYnHDYYQE40uO6hBt/+pe6WjF4
	 VCNyNZyVp4Bre4VE29GIhPpRVOjDrVXuY+3AQ+NuM1isu1d59UyobalcRkJuvqecGWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=beS9GDZm;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0F6606A333
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 12:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0F6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=beS9GDZm
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 572225165;
	Fri, 4 Dec 2026 20:16:51 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	vireshk@kernel.org,
	andriy.shevchenko@linux.intel.com,
	ilpo.jarvinen@linux.intel.com,
	miquel.raynal@bootlin.com
Subject: [PATCH v3 4/7] dmaengine: dw: dmamux: Use managed DMA router registration
Date: Fri,  4 Dec 2026 20:16:27 +0800
Message-Id: <20261204121630.1720746-5-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa240fc5fb803a2kunm1884b72141898
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHhpCVkJKGksdSh5JGh0dH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=beS9GDZmbOLw7dBadr1zaR84oo9AFClRlzpgwh0vjz+jT5weT2xKK07kDKWI7uf7cbybh8nZrcOxzW0qODpSQWRdN1k7o/CWvjARUkj8P9GWT/E3PLHoPHkp0HRE6ZAoe+wmyCeKtUuEkuX40c8LgBci4nrb4dEKj54wy7mwaf8=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=I80IF9ch8+0zAY3CikN4Bag65A8vnSyYVP7HGubiKn8=;
	h=date:mime-version:subject:message-id:from;

The RZ/N1 DMAMUX leaves its router in the OF DMA registry when the
device is detached. The router data is then released by devres.

Register the router with devm_of_dma_router_register() so that its
registry entry is removed before the managed router data is released.

Fixes: 134d9c52fca2 ("dmaengine: dw: dmamux: Introduce RZN1 DMA router support")
Cc: stable+noautosel@kernel.org # relies on new API
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/dw/rzn1-dmamux.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/dw/rzn1-dmamux.c b/drivers/dma/dw/rzn1-dmamux.c
index fb495ee6e..4fed7f40b 100644
--- a/drivers/dma/dw/rzn1-dmamux.c
+++ b/drivers/dma/dw/rzn1-dmamux.c
@@ -145,8 +145,9 @@ static int rzn1_dmamux_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, dmamux);
 
-	return of_dma_router_register(mux_node, rzn1_dmamux_route_allocate,
-				      &dmamux->dmarouter);
+	return devm_of_dma_router_register(&pdev->dev, mux_node,
+					   rzn1_dmamux_route_allocate,
+					   &dmamux->dmarouter);
 }
 
 static const struct of_device_id rzn1_dmamux_match[] = {
