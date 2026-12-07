Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654545;
	b=kFgVPbb4qFFmDpwGi63QiRk2SSDlPwA7PNQs48oNgSZicCM6NBoa8irnreSU1ZCJY8YC
	 VLZmfs95rB9YhDHI1AhaAHighXCiYyDEmvw1IHqSkJgUd2+wPCN67REwxWzSfbo/nsxQp
	 9GUsnyD1U1cCBNuV86vSGg4XEwmbkE4IYc4bHlaAzSjC20mzF7H9Ym4u6mOyJmqFJSD1b
	 1Dbhhsjk0/kTBpc9KpvsVfClC4mbBGz8oZEAZk7eGMkp3Q+Oa4p0KNutJVTaRAQ0x6Nta
	 I77Ka308+poImlY2lbc6aUfsIHQlk1CqRmOG9rBRuaNj2gTXvL2ct/F7eH9U0QJQxVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654545;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=U08hg/k4llVEBZ/PdOFodEUk7E071VarVRZGTcCkh+U=;
	b=k4Ojy0hEQ7c8sMvYb+COVaH3a5CziS09g4Nl/vO2rbJtTfBvq1Jh2SjsGVegB+CtXQ9l
	 SAeoRphDsXc/s29O8+HNGtQOzCyBwjCUboJslv8Fl6xHWpKz6TGPpveQ1Va2zF0lbe0AD
	 lsRtKE1Gb7VzLUBRMbSRY7vNvIdW32nz8p2752LDeiaYPgbKeG12TZHrixdIzQpzVa7lo
	 RGGx3ulzCJvfOi3Y4+lGeSmKr5FJZjsmeO5PlEwSt/GETtOQUTRP4Btm3ujRDWxzOJ3sF
	 EIcLiMVS8OtH3JaefDAgqx96wfPQy85H2tqoqZznXvBJFElBlQjhnqX5rvkaZuastdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=JJlb582k;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D2F606A339
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 14:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D2F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=JJlb582k
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700582903;
	Mon, 7 Dec 2026 22:42:19 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	vireshk@kernel.org,
	andriy.shevchenko@linux.intel.com,
	ilpo.jarvinen@linux.intel.com,
	miquel.raynal@bootlin.com
Subject: [PATCH v4 4/6] dmaengine: dw: dmamux: Use managed DMA router registration
Date: Mon,  7 Dec 2026 22:42:14 +0800
Message-Id: <20261207144216.935649-5-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa250f4a3c603a2kunmad5d328bf6c07
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQ0kfVhpISUJJTU1CGE4ZQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=JJlb582kI5aH+LNJqCWxBP1PK3+H/w6htXk1QbhYk3gURP0o0k6E20kX67KuHzf0b+1L25PH6IjJWpylIzInZXPSbhwoVK6CVQX2MZ6ZTg7weiAdrC3yZgZpGDr5HpiPbhdh7FIm0O2h4QYU9cyBf8VeAgYvRVxLIz3Y8uXpSJQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=U08hg/k4llVEBZ/PdOFodEUk7E071VarVRZGTcCkh+U=;
	h=date:mime-version:subject:message-id:from;

The RZ/N1 DMAMUX leaves its router in the OF DMA registry when the
device is detached. The router data is then released by devres.

Register the router with devm_of_dma_router_register() so that its
registry entry is removed before the managed router data is released.

Fixes: 134d9c52fca2 ("dmaengine: dw: dmamux: Introduce RZN1 DMA router support")
Cc: stable+noautosel@kernel.org # relies on new API
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/dw/rzn1-dmamux.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/dw/rzn1-dmamux.c b/drivers/dma/dw/rzn1-dmamux.c
index fb495ee6edfc..4fed7f40b1b7 100644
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
