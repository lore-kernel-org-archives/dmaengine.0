Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679997;
	b=NaL+6/9WrlK+RtPR+wUa09c/O0VE5zpsmEZQ2CRDFby04hLGaVsnxPWgyjpiPkFnRSB0
	 kPNXN28U2I7xKS3dMcTjVyujSiR6pubfeu8hVKJHLPtJ5VmbyGj+pZEq5rIuaPezOKPIG
	 GhTF5zLxqDWEzReWVms+6vFEUJ21H74OyNG67ACyyG+W+6VNg9PcJpziDsi8NjtmGnpf0
	 NdbfTNsS1dw1gdceUwpT3k+Q+sXsyp4m7DbNmv3VNhIfoQHiGcZRMWvTtrshViuMbVa1O
	 E8wdHyRerEwdoRtrT8GMR8YznFZbhJQ0XEt2vqLeVecH3bgz9d+tNl+Zo7VhP0eHYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679997;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Oigxdl01dYkh6llpjN1Ko7sAc8WdWuMsMOJGz3Im9Mk=;
	b=cdEM42bSOgQDp9vIsp/8lJW7ID8PQIFtRS5WxIs9yZ891QoNymwgZyldYEpMxcqw0oST
	 AWd8Mep7sEcGJSlg5VQiSrpK3mF8tEneLiiDM0DN+DtJqQ8B73oaRsErPjLpRCQjTBrBG
	 yvkZUPuPbdMGip0Nl6UbX8i2gbooEj0TjXUavwhAMJeqNTz71AiosKAqx7hkJ1giR2rUL
	 41cktUDOzAdasScOXB4al82Ha2O50rwU0RU03KOzvMGq7Drn/zSCcTtnCzkOsUJCGeSLc
	 0TpQ7dBqnHy/t98z/7+G9mKVvbs5hEceW7ZLCXWMzajvwEfWL911YFz+9jGkdxolJFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=XQI5Aihg;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751A9606A337;
	Sat, 19 Dec 2026 11:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 751A9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=XQI5Aihg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680115;
	bh=Oigxdl01dYkh6llpjN1Ko7sAc8WdWuMsMOJGz3Im9Mk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=XQI5AihgvagrIeN7U9kzT73e+dtVhLrOHgs++37p/N1KQHTQIp0x66MnnqI8b7p0J
	 1hIH4/IMVFy8spFA9uoiCpdncqKW3NbeF9L809ZV3V4xHYov4VNS6wZkcng8xakct7
	 Ss6yEFsVV9fXlddmffUSrSUqFV1RAOGUVjCh5SEfypqZlmx1N30RnfEXnROiND/xRU
	 TuaKaGA5w2BHONXe8xjqJYddqZQp58h7+0hUI/UkeMuj1xcaHYUGAYNU/OXyGNTR5i
	 ZWxjYUpm5xaMwbNduuN9RMwb+l3KVQ3SPX82hPA4EqBWJmqtm+BjRcCl9maGKk/Fed
	 /g57jtVIM+giw==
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
Subject: [PATCH v9 15/15] dmaengine: arm-dma350: Support integration clocks and resets
Date: Sat, 19 Dec 2026 19:31:12 +0800
Message-ID: <20261219113112.2900649-16-Jelly.Jia@cixtech.com>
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
index 8df3b84bafeaae9e05099181534d9272e234b505..421685818d486927bf022505f0460443092b41e9 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -8,6 +8,7 @@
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
 #include <linux/sort.h>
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

