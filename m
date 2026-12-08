Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743363;
	b=OwhXCyPPeznvT+2T42ojbwWLJxIo+cUVVONpFNYub92h986/eLt5RDJHcAE/5UvWwZEf
	 r+70Gf5henIFHa7GNKjinJ668jjqVOVdngKJ4QjqEsD4g4xhSRIyWQLyeLvcY+t38WiW7
	 PUcs56bqgwNJR7yuhccYpE+62E2evziuVE+1ItLd+GVcSQEv8QlPap+syfXKy+cEpO5iM
	 xBr5GxEDc+0tSnSMrRs3xkXjyiAnxsg9aBx63YglM5hPEzat/YrR9FyGSK01izPmwn7HF
	 XUJ3hpbdPJhnWSe/hELxIzCSbsejCGAvS6LedYzprOj5oo2JSw7G8xcEj2K1nS3q6Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S1UVVFKn5GYH3nAXpZHfxv4vd5mDT6xnYkL7lYrY9+U=;
	b=Sx+7fQKtn4jy4RHsKrBqOJ7OvtHCHgVXMRRGmnrHQJ/BACxhhR6fQKd6pkYOcCztTDLa
	 9pArognBvI16jSjB/ZjfrY0ytWkagm0u0TrhrdJPeTTQ4AC0DOnidl0/Sg1aedJkdT0dA
	 iCpPRQk2uJSYmhjCFz2N71I/peapLtMKVtoJH0Z6daYiymUHzYvn+ddhg9rgDndS8+Ad+
	 qGLb0PBVTVKjd3RIZwBd2cekIb822/M6tCn7jsIxMdaLx4DpvUS/ah2GhUjO5leWss7MB
	 uj8IrbZTC1KWNOm5NZZvRYb4rpD0QuThUSe6fCsQYK2YDG3I/nIvMt7yRfpcdDRI+lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/5lmcey";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC1D606A6B4
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC1D606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/5lmcey
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so633281a91.0
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743363; x=1797348163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S1UVVFKn5GYH3nAXpZHfxv4vd5mDT6xnYkL7lYrY9+U=;
        b=O/5lmcey31VPGxAwPjT7ESatuUBN1D5DYSvPvsXd3b6z/Rw9+mjlfmvyAOvpPbw2jc
         VtnHS85F2ycPr25WBE4rgJreUes+TSaQ+ROeW0lfoW4CcFucKcy6bhtAn+5/RgoC/ebt
         4Ah0nnkWIC5XAP5SmLZoaVhYk3WU72Vde2ikLavo1wd+ya4iS4OLu4Q4dqnT8dnMrAMY
         JROMI/efahLO5+M8d/H9bvx9xZlQWmPjVyd/kWTpq35OCQaLkupP0ko+Bn033uIiUN3i
         vV62wqT1xXS6nw/StWjnw6TgdwX6axsHdGeSZTyiFCy0EAYo+vo/N0ez8rJlDwwWLLPB
         Oi7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743363; x=1797348163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S1UVVFKn5GYH3nAXpZHfxv4vd5mDT6xnYkL7lYrY9+U=;
        b=hxNfydsSZnfup+X8SQFgcR8siyPBlFZIgswlnvR8XSQrYRh4taSqnDZvSaKA0UTk1Y
         OI3L3upSemSYzNz4KF36AiSGdkCdc63QaNMvtVUCmnNtnOhKsj31hygtvuOed8RJB4lQ
         gD/SXGYnr2tQ2/aCXusN2Y4k6vU3NJMl9yYFJqw3DNV574LqpaAbKPfpfq4xxIc9VeEd
         EWefzLqDu0j1FT3pk9AnW7nWQjJ8dbbBf9MqGpn/GAJtofmz5Xk6ubkwCEZXlLzQfzO7
         jl5v+riTiIOEOPhLXbsVgTJKrCUh4FIwqCJUW1v3SlNycWfHAZhbmBTVo9peW5a2c+w6
         3i1Q==
X-Forwarded-Encrypted: i=1; AL+hErEawY12ZQDeSlndHNzg77OIKxARyrSD7Hi2qIog1JE0ZZoPlBebXqhsGHiWzp2cxts+d2PLeeFi4bc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxqwO8ujsy+3pIIpSDAx4ap9R5jUTZ+QEYQmI3mxT/GCUaaERf
	K6wOPxn0a2ABbcP2hFjlySxP6gcZGKePbf9G+3JxgB/TRaA8BoMj8Gz6
X-Gm-Gg: AZFdTZdyfowT+Ds8qFKLCqZWHSMx2cMsvU7hCbMx6WvxR4m7zPDYpaDm8A/FMOc5GH2
	E3ZS15pElWwWzbB24sAofGtUZYM10O1yHoAA9gjf5QeECHOIaQMyRXbJfxNch62xkM/ld5Rap4P
	XNjB+lBOhO4+H1BbjTkfDw70yEZ3MuO+4NUAalg0k96gQlB1ZtfrwClrH0pY2sjEY1i66Rp21cK
	TdN934tFKxbSsM0I9w4TKNd0pSXqKRtoDQYhoqBcU0/HXHQDmNgwqlDYc/tnFUBq2h3YgGaQF6C
	rXR34wL9hfjXP6joaQADufkqyrH2Z1LyA7TQu6p5JjAIrwHkHoIkHMG5THQop5eOdSlk4OHeYLm
	ALPoXDJ+Cd1LUnnW4jV9N91R56unWMlqTS83j2zYHjmvELfY4nH3o21wcrHGdUz4rTrvNSeUIKM
	I5a8XUinbvbyl41r8U57VM7XLTNxKJp73qSkNgxg2ivo+8aSWChhpEyCm3R+d3dMBg9igvQzuZl
	GGNcCH6R832b0xD11ZY3dHf0zkbuuEUpacKSLtoKvP+UpjuC6HVi1OYkswpvneElBAfOBplMn0X
	ll1rgtKpeYQZZwQqAX7dBldcm8EsOWw=
X-Received: by 2002:a17:90b:58c6:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b5e06a0844mr11719726a91.27.1796743362973;
        Tue, 08 Dec 2026 07:22:42 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:42 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 25/30] dmaengine: mv_xor_v2: use channel BH helpers
Date: Tue,  8 Dec 2026 07:19:42 -0800
Message-ID: <46a1b04ca3f2fd039b39109e842d5678bdd2b77d.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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

