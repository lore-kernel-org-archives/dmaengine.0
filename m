Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245819;
	b=L8kYbklj/ytyJHnwRSFDhkpoXClssUfC5jLE90GNVg9Ij6vTquDoVUVRRNKYhMhXpOsC
	 hMIEBrmnCxCLMlSc8sFIMyn86QEZYu1YeA7LG5Zo0Tf8P1+UYCL0qzIfI2xjPjZsKi3gG
	 L21dByxNRapnye0wceezCzFgOqY7HkuxQEGwnmUMaR+vu1kKqWX0BRIcCPDda4VzJjMa0
	 /+Mz6Y/g3p5d8GM192j4MkD4rnb9zNsAxeWLtn1y61P6z/EIW0FvQ4/y4Eb7oi8vNgzdU
	 XdN62m0CPFa2bJPV2pZSk/muiSnzSQGi5mW2xecChGeJlVjRF+TeN3aVdFCM0v9ekfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245819;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cDkzCmRZUoPr/BZuMQjTu9Lcpt4dCut7O6oeQXR4rl8=;
	b=eaznAqZJvJ8LjgXF1CeUlU76IsGWLOYSw50pQG5L5aUrER8fjhs64wCY8WFkYHuTs/U6
	 VgGHoTFizNNWB6t5n5LpQeuk68zKCFdzjm5yOb2/UMjuUgpY3YPZGGAhKj44FkRgqwOVc
	 ll8dam0qaVzxp7Q2Sy37NIPU4EBn2bOMP7XA0qLmYcy8jwf/rhVxY6rJL0HDi1YIwEL37
	 Vi+sGC3cMJQlgRfocK6V2FkB4kpxwdzbdGFgMaWtg5dTPdFqlEAcVLZrCr4npFCZMecvS
	 oBSaRmmJers3yliUOu0eRIBC85O77YQohwvuiyD6a5P0vwsKLNguNrmi9+IJbWUThOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=XbIqGZ9c;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D295606A6A1;
	Mon, 14 Dec 2026 10:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D295606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=XbIqGZ9c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245932;
	bh=cDkzCmRZUoPr/BZuMQjTu9Lcpt4dCut7O6oeQXR4rl8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=XbIqGZ9cjHVOfWtzMBbRYWRxif5caZ/wybmr48hshQACtBRMDvYwvxcxKxDbob6Oh
	 nZ/EYJAwWFgujLl0Rp3fqPgPck517Hoo3u6fcvcDit9iOcMXRW1ZcDHWnrNJ/p2MWH
	 psW4kXZm8X8yg+l+AA5r4JylFPayTKVGmR9jgvtG01iSsHFGMqXv76G2l8450QR3av
	 7+Tmja9/pql0jo1AvTTvg3GJqmxsfTqgT3qXXxQ7+9zlkx4rUXQdskeV22jScWD2LM
	 X7oQk3xEGs0lhWG9FFEP+b7iuZMLI4AZXYlbflbThthl2s+d1Ye5HIVHWW/gUdyeYc
	 wm6iIZVWtBsjA==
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
Subject: [PATCH v8 15/15] dmaengine: arm-dma350: Support integration clocks and resets
Date: Mon, 14 Dec 2026 18:56:32 +0800
Message-ID: <20261214105632.1938335-16-jelly.jia@cixtech.com>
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

DMA-350 integrations may gate the controller with a clock or hold it in
reset. Enable an optional clock and deassert an optional reset before
accessing the controller registers.

Use the deasserted reset helper rather than requesting a reset pulse.
This also supports reset controllers that only implement assert and
deassert operations.

Both resources remain optional, so existing integrations without them
are unchanged.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 2baa6b7a1dee..e11c7c86f5df 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -7,6 +7,7 @@
 #include <linux/byteorder/generic.h>
 #include <linux/cache.h>
 #include <linux/cleanup.h>
+#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/dmaengine.h>
 #include <linux/dmapool.h>
@@ -19,6 +20,7 @@
 #include <linux/of_dma.h>
 #include <linux/overflow.h>
 #include <linux/platform_device.h>
+#include <linux/reset.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
 
@@ -1267,12 +1269,24 @@ static void d350_free_chan_resources(struct dma_chan *chan)
 static int d350_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct reset_control *reset;
+	struct clk *clk;
 	struct d350 *dmac;
 	void __iomem *base;
 	u32 reg;
 	int ret, nchan, dw, aw, r, p;
 	bool coherent, memset;
 
+	clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "failed to enable clock\n");
+
+	reset = devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset),
+				     "failed to deassert reset\n");
+
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base))
 		return PTR_ERR(base);
-- 
2.54.0

