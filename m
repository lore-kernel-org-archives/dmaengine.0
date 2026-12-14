Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245809;
	b=chrQ4f1htJYnLlwmDuTQnPojP6LfbfWqKxrJX+mYjFdi5UH4xope+r5urrcHlY6Kg6Ek
	 PcRXAbgu5kriOjXhVihOw922MdY7+eGrHba102s2wgRD8KMXiJFPWMfLCwl4FwXlMTcmd
	 p1RzxM+vg8OxmGDTELWHcEyO1dYUUlHij5FCxoUNNrALOn10ggiNxb1tuJmOzMIh3k5Fn
	 97DjsAgJd3X89q/0PuwHqf5fD4XQKHD2v7ZFQsRD4fO+OFKWz6TXYvE/MJnn468JNBA7Y
	 eJbG/87l+aFdYPiFWd/BY4mG43hfMyddOpBxqdynRnhZZPaRWX8TCn+IybvXg9YOs1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245809;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FEvCtoB7+CqKbP0+2+7xfSTvs4NN2vaYWWY9fMa/XLA=;
	b=dfhO+XorHKoIwK7eDe5+PNb0KGpUCshCL9kHSFSOipFGcNRc0qvBw5ieBSnywDOlEitK
	 DzuzQJcbtqPSgwJutEJOqeOEjyLrHRJmdecI7pNohZ5s4/QI6f3dt2nzp6rIukYHx4uln
	 nkbgyx6cs5hqR9jSELTtk3MxXOJGymWp/UhynMPubPuAbbgNKTHiqCCdUH/xQiolg7Wkb
	 64MGycTJ1w7stWHCj2AHKx7PjbIxA5LRf5EPeaoiuGBO3CHliNJQnPFi417iVBUYLD9UM
	 YI+m8mOb0vEuEEKuazuz97W3JRp3lOy34sqHSReKKDwQ4G1I45nfxHdUtJT37V8TzNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=L+cRK0mS;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F831606A327;
	Mon, 14 Dec 2026 10:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F831606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=L+cRK0mS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245913;
	bh=FEvCtoB7+CqKbP0+2+7xfSTvs4NN2vaYWWY9fMa/XLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=L+cRK0mSuQ9LpJm4JxUMnyvMFjaCqtLys19OQvyjLziqyYLWOCwJDCUvQnsYb7geN
	 G2zSg4bjj9ED+JsFieb10unURs5dnJ6FQS+vth1za0I+JpF+izuk53cPGvQtZN4DFy
	 F6jJzwR2uFm2hrhlEzGkvbgDSOx32QG1e7pMDyFgQOJvS5Yz3VJtcYYm7xh5UL6uSO
	 OK3UQtBslGrVxelZmcqMtrwmrW3m7S7ResbSdTUnIz5noz9AjLrdlUj0rNu1fHuDwD
	 9LXKoOdsDWGEGE7p+CY67Nr1F28Ncw6ko/0j3ZtDFDXlc3KCq+9eYpIKs676K8FSzJ
	 dQ0LzvP+ZgTjA==
From: Jelly Jia <jelly.jia@cixtech.com>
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
	jelly.jia@cixtech.com
Subject: [PATCH v8 01/15] dmaengine: arm-dma350: Use managed device registration
Date: Mon, 14 Dec 2026 18:56:18 +0800
Message-ID: <20261214105632.1938335-2-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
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

From: Jelly Jia <Jelly.Jia@cixtech.com>

Use managed DMA device registration so probe unwind and device removal
unregister the DMA device before its managed resources are released. Drop
the explicit remove callback.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 52f5242ea332..ef305a61de36 100644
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

