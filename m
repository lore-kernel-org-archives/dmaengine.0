Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556795;
	b=yK3f54kt1Q3yrUkEnlArfVUavwZXQ7m98rmUdNkR5wzwo/2xU4N3ayBkhVB9VXw4TlI0
	 5+52kQg29banx2t1haCuR7tqLK967GQAh1YUN//7JerS/ZMsTmhXfid6KREsRcN48p4Nc
	 NfvwgcD3f7Q6kszYyds/id+OAMIgQJciMhs8VbGjjQdJvvTBnM3GOxmf8IbR9PfzBa3b8
	 3F1AfiN9uDYYaXxJhj5vFWM0HH1Q2NuDPI25eXgnILEVYJmFVZoaYJ5Vvr7Smv6qxAeil
	 /twXEyitskJEJt2fOhKf2mQ/G74xWc9lMkAj1MEiHgtojBCigG8sQ7x7mWTRC/LMhNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S1UVVFKn5GYH3nAXpZHfxv4vd5mDT6xnYkL7lYrY9+U=;
	b=Yy+7WMC0W/iBg/5s5Z91AdLofXc0fDCGtiyjHRYqA5zr5YnWklmqCcK5qAPPJu7advxd
	 9egnFezng+ajTLoSnRxC2G/SttWCC3uwJ6xhAi1Ir/23KyMSJB2hevlYTvUrLrXPdSKSS
	 6kFdt7tf3IhUUaYcQbOdr/eO0cshyrL2WcOkJ4Oy7qw7gYxNOyNK+Xd/HonQeiocUQ20G
	 nL7/HMGhkxVs5pure5SBjNBhqThjkt+ZOxqEKGRztfeBB3ptSHaRh+CL/+akVIC3Qpda9
	 LsN6xZO7tLrWQvoH+GmCzmoMMrPQfJZbqak/PEucfR7nTq1M6Gf8XM0r3WPZbPm11oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dclcNNuY;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35B3606A687
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35B3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dclcNNuY
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so2974577a91.2
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556794; x=1799161594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S1UVVFKn5GYH3nAXpZHfxv4vd5mDT6xnYkL7lYrY9+U=;
        b=dclcNNuYAucB+PRY8IfdUC7B2HQOPWx3ZnIe66yghImXoiCUO6qTd1O+xIrZe3xb73
         nNubxKyQItPf9FB2POEOtomojZuID5I6GLrtxysJTw0YH8N4xI5n0IM/b43+cHbSf/J5
         f6uByTwrgWUPyrRuJILbY9KWALIhPbo4unGxycBVvPE897tmOKkY62WH7/SQjHIHvflg
         wfS6SQa+6ViNVK6FTYmm3KjOQpSYofBBtdpgj0oItSiWQphyQRgVkeYa8Y3/GtUWTbfa
         ETBnSo7aA2qIPEXKyj3JWStysszVdTGYhLuMqnl8yVxqTpHfw3HFOf2VlVfcgncqVOd6
         I8Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556794; x=1799161594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S1UVVFKn5GYH3nAXpZHfxv4vd5mDT6xnYkL7lYrY9+U=;
        b=wk2o8hN2X7OxdoOzwohwHHdgVnr9218AP11TBfBXd1DBBT92UUHvFJlQ8YQXJ154e+
         DfO4ppHUS57rzaKYQo6kVFmE/OXSqQ4x7RmooFiPrMDPc0CNq9eQ3mvT2V6Q7/NYTnxz
         4wJYnPxL4ciB6FaamMzCyStyEG/5u5CX9xGBU4EbUr6S9cOmVkVHUquW1YZtcdERSAOd
         E5BZgTIK3A4nE9e2Sqj3Znq3oZ0SJi4FrNm9GRrbeUM1bdegNeQLUqr6A4wff5c4Q+ic
         GYIYUcOrcTB9hTBA0m9ldFSpiKfdJYN6EE7w3NXbNgTnmtZ868To+EerQ1hrd4GneUOS
         rDhg==
X-Forwarded-Encrypted: i=1; AL+hErHNxidVQRuFlcArcyE5eGu+dUO2mpJVUKT/wE7eyAfyIIX/AqpNnm9/58d5zhj7j9oiFG9pWKBqZXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuY1+hX3Q0FZKuTY1fiYTdiTun9HE4Pf49zT/CfDMT7IG8aC+p
	OiO9HQehYvQovo8U9XcU7iJs3vU/QHocz9o55LH94xfjh6t3YEIsvjys
X-Gm-Gg: AZFdTZdxTrZUXRoyYJHnjW5ZcK5LuCXq0nUaoKSrZfOp3lH/1q3AJCe6dr2cekYckuA
	haRtC7YS3qATmddG2++G1rEPddQuAORa0okjmPkSu5dCPRGLKOjkMrRZ7PLGVk3XHUtL+RTw5n1
	f/OzuE+u9Qxy+J/lGlcjTo7ZklUA78LUGSo1uYnGX3Ga+3JpYafSBmX3bH36tbarZVolbARE5+S
	XTeRrR4gjAE81LUQX64SrRsgS8fQjQ/uu0Yr8f00RU6G42eXJ55GdZ9eLezVV3wRiMf5Osk8dD5
	93IHpvEvCAQl2vu8OSnDsYR/owcySgnlON9gPsHbq/Vuf7eHC64EPLuF6atca7LH050KydqAE7U
	Rvv15Lj2rlv474o5UjGrOQccAlNszg1eg5nKivBV17f1vbsdE3JnmvVIqQKBsnbrva0SsodFts1
	izfm28Jx52t+r32lnUTyMbXoSV0SvbjGY2X3ajiIcfUdrck53nq+5urJrxVSj9/3uRHjYvOHX3S
	lXO2XQzbLzeyoNsa+eQpKpLPcd0ip9dRu+ep+Lpgqd3+nA2nf4ga2/jht1vOivN2itXdZ910xZ2
	x8JrWPMxPv/4hSory6LaVSkJPtggoLufl17OPqFyzTHg59jeHog=
X-Received: by 2002:a17:90b:52d0:b0:3b9:bdb4:8164 with SMTP id 98e67ed59e1d1-3bbbbbce456mr17208530a91.64.1798556794031;
        Tue, 29 Dec 2026 07:06:34 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:33 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 25/29] dmaengine: mv_xor_v2: use channel BH helpers
Date: Tue, 29 Dec 2026 07:03:57 -0800
Message-ID: <8c9f41783011458f0198d3024b038ba65aa02cd8.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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

Replace the device tasklet with the per-channel BH helper so descriptor
callbacks run through dmaengine_*_bh.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/mv_xor_v2.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/mv_xor_v2.c b/drivers/dma/mv_xor_v2.c
index cad4d4fb51ac3..14d563ec6bf0e 100644
--- a/drivers/dma/mv_xor_v2.c
+++ b/drivers/dma/mv_xor_v2.c
@@ -139,7 +139,6 @@ struct mv_xor_v2_descriptor {
  * @reg_clk: reference to the 'reg' clock
  * @dma_base: memory mapped DMA register base
  * @glob_base: memory mapped global register base
- * @irq_tasklet: tasklet used for IRQ handling call-backs
  * @free_sw_desc: linked list of free SW descriptors
  * @dmadev: dma device
  * @dmachan: dma channel
@@ -158,7 +157,6 @@ struct mv_xor_v2_device {
 	void __iomem *glob_base;
 	struct clk *clk;
 	struct clk *reg_clk;
-	struct tasklet_struct irq_tasklet;
 	struct list_head free_sw_desc;
 	struct dma_device dmadev;
 	struct dma_chan	dmachan;
@@ -290,8 +288,8 @@ static irqreturn_t mv_xor_v2_interrupt_handler(int irq, void *data)
 	if (!ndescs)
 		return IRQ_NONE;
 
-	/* schedule a tasklet to handle descriptors callbacks */
-	tasklet_schedule(&xor_dev->irq_tasklet);
+	/* schedule a bottom half to handle descriptors callbacks */
+	dmaengine_schedule_bh(&xor_dev->dmachan);
 
 	return IRQ_HANDLED;
 }
@@ -346,8 +344,8 @@ mv_xor_v2_prep_sw_desc(struct mv_xor_v2_device *xor_dev)
 
 	if (list_empty(&xor_dev->free_sw_desc)) {
 		spin_unlock_bh(&xor_dev->lock);
-		/* schedule tasklet to free some descriptors */
-		tasklet_schedule(&xor_dev->irq_tasklet);
+		/* schedule bottom half to free some descriptors */
+		dmaengine_schedule_bh(&xor_dev->dmachan);
 		return NULL;
 	}
 
@@ -553,10 +551,10 @@ int mv_xor_v2_get_pending_params(struct mv_xor_v2_device *xor_dev,
 /*
  * handle the descriptors after HW process
  */
-static void mv_xor_v2_tasklet(struct tasklet_struct *t)
+static void mv_xor_v2_tasklet(struct dma_chan *chan)
 {
-	struct mv_xor_v2_device *xor_dev = from_tasklet(xor_dev, t,
-							irq_tasklet);
+	struct mv_xor_v2_device *xor_dev =
+		container_of(chan, struct mv_xor_v2_device, dmachan);
 	int pending_ptr, num_of_pending, i;
 	struct mv_xor_v2_sw_desc *next_pending_sw_desc = NULL;
 
@@ -760,7 +758,7 @@ static int mv_xor_v2_probe(struct platform_device *pdev)
 	if (ret)
 		goto free_msi_irqs;
 
-	tasklet_setup(&xor_dev->irq_tasklet, mv_xor_v2_tasklet);
+	dmaengine_init_bh(&xor_dev->dmachan, mv_xor_v2_tasklet);
 
 	xor_dev->desc_size = mv_xor_v2_set_desc_size(xor_dev);
 
@@ -869,7 +867,7 @@ static void mv_xor_v2_remove(struct platform_device *pdev)
 
 	platform_device_msi_free_irqs_all(&pdev->dev);
 
-	tasklet_kill(&xor_dev->irq_tasklet);
+	dmaengine_kill_bh(&xor_dev->dmachan);
 }
 
 #ifdef CONFIG_OF
-- 
2.43.0

