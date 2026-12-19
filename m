Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679896;
	b=WDpjfVk/kAwzPxPXpsY6iVM7juLfQBAwhASeJ75ZmyAInNvOspEbUJYgW5yRuuIkYzIR
	 ekOKDEg0a622sdL9dc6FuRUmk1p4AfiSygg8VVAO3+MxPBBwPYL1MtIhqVdk2/YrQzuM7
	 QYS8JndXQKtS1bi7VCKA/2xVJeRwv+R4Gg7Y0VGcK21KjnwlDmntu4bl2svrR/qVXnSL6
	 Jdjd1vEmEuNrwmJIcdsmVrsmtCYmZL3Bxjjx4INJtd8T2jCe6j+iYd4SM+RspeiybQYVa
	 rVLUN0hVnq1/6iAC5T5HNJ8XwNWO5MV9AUh9o2jsWVf7pKhzrjk//B99bLX19qIi9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679896;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rdxlim0HmdUBdCmeF6Bc+fWx7JoVNY07AvwMWiZRsgA=;
	b=3/uSKpvxKiXqI/ZxZaqifwP0JYVJWaV17mn7QaEBuf7pMgi4vJjnAss/3l/tW0x+scCn
	 u2ek1QscaelSkFHhHRgH1tYbGwJMqtIh88EjZmc/v+1SvYxi5y/gACcWlVccPwNamddty
	 Z3K7iaDmHRobSAyMz0xe11fxk+TAzbLrkvwmxCBAaS2BEsLFWvkdDkqd0a/1pZxiIfHbB
	 3aq/sjsRCNbqRp4dp3wvza/KSfPXQm2anxKSW26yUKzDcgL9gjdzlOdj8OcZoNCRt42RB
	 EIY+EIrgfuPAqpRBZ3ORrsUXH73CylS3Q7Oao4m1JxU/9lN2E2rGNu+gY3gxhLfpqsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=GPhGntBh;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B290606A339;
	Sat, 19 Dec 2026 11:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B290606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=GPhGntBh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680013;
	bh=Rdxlim0HmdUBdCmeF6Bc+fWx7JoVNY07AvwMWiZRsgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GPhGntBhOamuD6bPlvvlS+p+hY+9x4s06JSLLtYLU2z8+qQRKdHJdd0+u9IQ4s4wu
	 4bas8MLzaa4p34iRwODFMlGItd/92TjsvUwtmK2yjOvwwZJsD4x1NfAHfJOOO9G45U
	 5J+1YCyLDcMohedc1ou7BnsKl4EM6DVOB80ZdtYq13dyC/p96bEqbGv2DPd7Kh7KK2
	 eZ30MrCx4YkHqKFRGa1ovIbZSxmEIdjfCVQ6ZpfBpugCXamUdpyXgkCM1XaRO+1xSL
	 rnmy0Q3sZbZpUimo2NgFTFufIFpwaU0BWYgiqNvW0+vzyoRuVfUs56yoN8oxrbRh7x
	 SPfOKF5HgkUGg==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 01/15] dmaengine: arm-dma350: Use managed device registration
Date: Sat, 19 Dec 2026 19:30:58 +0800
Message-ID: <20261219113112.2900649-2-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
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

Use managed DMA device registration so probe unwind and device removal
unregister the DMA device before its managed resources are released. Drop
the explicit remove callback.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 52f5242ea33270902d5d70695d2fb87a3b79345a..ef305a61de3628eb617b2ff584317c65c50426dd 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -634,20 +634,13 @@ static int d350_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, dmac);
 
-	ret = dma_async_device_register(&dmac->dma);
+	ret = dmaenginem_async_device_register(&dmac->dma);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to register DMA device\n");
 
 	return 0;
 }
 
-static void d350_remove(struct platform_device *pdev)
-{
-	struct d350 *dmac = platform_get_drvdata(pdev);
-
-	dma_async_device_unregister(&dmac->dma);
-}
-
 static const struct of_device_id d350_of_match[] __maybe_unused = {
 	{ .compatible = "arm,dma-350" },
 	{}
@@ -660,7 +653,6 @@ static struct platform_driver d350_driver = {
 		.of_match_table = of_match_ptr(d350_of_match),
 	},
 	.probe = d350_probe,
-	.remove = d350_remove,
 };
 module_platform_driver(d350_driver);
 
-- 
2.54.0

