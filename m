Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743361;
	b=czuyeishv76MPFErDm03hU+ycYAWjct7/zpe505gII45jTinoj17fQhEVMdNCDVIzHhd
	 DV2kIX4ZFjWI/DJZfu9604JYJ6TwHLPO6y2VBRaMVvBJrUQFTG6QEEwvVD7MVOChA4a2x
	 nt+Jg4Ut5eztI7un0gQJzsJsvth/2aEnjym+Yo+2clA/m6kJ/qz3XZTIQ2LttU5ZEtv7Q
	 y9In3m/Zrl3IA31nSwQmJP5R+jHlBfhsAM3zgcVHcnWFDQ1w/cNyN0sjFLJ8XquArSjtc
	 k1YDshBVwzeZAOaR4cQt6KuWxYtvSkvbVjEdiUlMlHfTeD+hdiZUDgJAwnFoHumBa6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FxtLarD16vZv1nE2j2eAZRkmlSyCJmU27DVOXIerUIY=;
	b=2DKzcidZU8hPu1/TGu93Ygn7uhpFqRMSfGKEw3ptL9wrMsJ+1zpyIe4B7YMh004N33wW
	 6CgMD880rzjrsFicE7P4VBO5vPgYdb1VnO7DB9z0wVPhu79aaciOp48TSXHOf2XiUaVC8
	 494b6kdjAiO3ZCI8Nl3kqmwWDi3OsWoAWFHPqSmw+uMZYIieyj6RSlw9hLmku53ALbPtX
	 nXBaCJVgCvVMpPHcc5/hlY389/zSeogGIkOpY2Etkn+MIweJfVkTQwBtTgKF6v+vk1M3T
	 /INqjoFI1e2EEegFMM1CrCSslF39hWBbyJvnuGBxmR/cCjvgn1N4j+9GeEaXcmcRjDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5RDZzs4;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617F1606A32F
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 617F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5RDZzs4
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2650783b3a.3
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743361; x=1797348161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxtLarD16vZv1nE2j2eAZRkmlSyCJmU27DVOXIerUIY=;
        b=n5RDZzs4z9oVPr18rKWdMfH450Do2NmJ/923p3PKteTGfPHJ6chd4bbnBkd6dn7VUc
         /2XejnFdwe1/S09seAbq0MbaeiTwI3yy9iBXrijC3IgXY0rnVCl9z/aPMaj+TNddZuUG
         chm4gvyAStt10ZwTeqnS/QOelags+7noUCw8FKvJ1UiF5g4miK9XhRu3JPle5fqpXahu
         59k9ocFvCnebrcBXF1aw5zm33aE2x2G1K5PHMGV2DQpzVpGPfzzSmdNxJH0Jztrpyewh
         wbIxh3w337ePhS/ANL6+4Kv7tfnmlOUlxlPHoD2YZQWGwJMiiwsWfDBEyvvqyQlnnBEw
         D6kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743361; x=1797348161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FxtLarD16vZv1nE2j2eAZRkmlSyCJmU27DVOXIerUIY=;
        b=PnbEQ7L8wVjiXx1fb3Bca57MGXT4tSwUJWpMDQBqqKErUz5JAQ/lzyxsGIhzGcBya6
         qTL/y53PjWtZnGjtZMfZLjwiRj5yrgLJLE2dZRU8ugDFUNEOFwksW7qLvUPOiJ/a7Vib
         O7ryAVg9G17iOKf5eHnMLLZo9UMF1qgkPeZmDQQaTnmCAB4YP/vCbr/DnvJJtUqv4z68
         US6ixhxapvUQ1DMzCrhCmKiteKGWj2Wq8AY2dScD8OlJSQgATCYRMlnJl5Cy4fcZ6CRW
         MXYtXyrYqVHaKhjGUGAerCjIm4tuJ0qMtrJ0HpBbKP+VLrT2IwOtfV1EVRPnPhEWuDD2
         a+WQ==
X-Forwarded-Encrypted: i=1; AL+hErFuxGu9lco7zsyWhpM287Q4cJyNINrh2IRXUJ4WE5LKJU2Hdp67pzV6K+MrS0LP5GZK+8IApghUvjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+/SWDKIwHmap7b+M1iqMwd1LHQThA34AknBeKoQKAYW7Nb5VW
	Cla6ecjSnQQPN8sXYNSSt4iuCz8xRtgnnwI7WcEQPEXutuTrBngE0QAF
X-Gm-Gg: AZFdTZcd8E53bmvJ3+IILlnhO5GbtZo5qI/MZJ+ohC1OpPaREj8t1D186DV3IjWCQeU
	nKWNPAKQBvXw3q1kQehU+OVMN4BC1dpF/WjvZdRTcy4a1nP1lvQhTdDvbGGmlIRkcFMxY7GekW1
	FCb3i3hNWAlapZWfwIc9NnQffl05DW3XCR74BUH067RNbCAmcd1YXvlbPfwJPILNXInG69dXDde
	0oyT0OhM5Z3go6oZFYQQ+rh55UtAaGtZAmS4N+fJHvxHi4Q1TER7QB/TJDO9wRKRMdXd2/j02oq
	ceUKv0NYKuUDLXW3o70qIlp+yY96lgqSNARqdkA7UmM+maNkPt0jGEmnxYfeqRZrXwBXnnETDDl
	lMdzMMrSuTRHiDALvRclSyBJo3EkOng5KNzT3HEM8ZDjykwj2VPKFFUJke4i2tbSNuNIuYE7TQ9
	Z6v3cmyFaq/kwk0sbDAozaNbZGwhJGl6+q6fS+VREdc+m4Wj1mBAhN+JbJ5m3uI8kmNRL8kter/
	ucd51yFpCfiksqBNEkWQV9jvHJgphLjtz9eb60PkCK87pp2bdNF9t83q8gOMBpZ2nYMQq41hh0/
	+1Rr0wEvkHoDRrnC1KXGXVn6uS0FIAXu
X-Received: by 2002:a17:90b:2804:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b5e063ecadmr13885025a91.56.1796743360733;
        Tue, 08 Dec 2026 07:22:40 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:40 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 24/30] dmaengine: txx9dmac: route callbacks via channel BH
Date: Tue,  8 Dec 2026 07:19:41 -0800
Message-ID: <b1a552be53a287846e2f047102441f1c5d8f3cf2.1796741956.git.allen.lkml@gmail.com>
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

Use the per-channel BH helpers for descriptor completion handling on
channels that own an interrupt line. The channel interrupt schedules the
BH, which scans the descriptors and re-enables the interrupt, exactly as
the per-channel tasklet did.

Channels served by the shared controller interrupt do not initialize a
channel BH, so the controller tasklet keeps scanning their descriptors
directly, as before. Routing that path through a BH that was never set
up would trip the WARN_ON() in dmaengine_schedule_bh() and stall the
channel.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/txx9dmac.c | 10 +++++-----
 drivers/dma/txx9dmac.h |  1 -
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/txx9dmac.c b/drivers/dma/txx9dmac.c
index ecfaa6a765167..bbcc4a767a648 100644
--- a/drivers/dma/txx9dmac.c
+++ b/drivers/dma/txx9dmac.c
@@ -596,13 +596,13 @@ static void txx9dmac_scan_descriptors(struct txx9dmac_chan *dc)
 	}
 }
 
-static void txx9dmac_chan_tasklet(struct tasklet_struct *t)
+static void txx9dmac_chan_tasklet(struct dma_chan *chan)
 {
 	int irq;
 	u32 csr;
 	struct txx9dmac_chan *dc;
 
-	dc = from_tasklet(dc, t, tasklet);
+	dc = container_of(chan, struct txx9dmac_chan, chan);
 	csr = channel_readl(dc, CSR);
 	dev_vdbg(dmaengine_chan_dev(&dc->chan), "tasklet: status=%x\n", csr);
 
@@ -623,7 +623,7 @@ static irqreturn_t txx9dmac_chan_interrupt(int irq, void *dev_id)
 	dev_vdbg(dmaengine_chan_dev(&dc->chan), "interrupt: status=%#x\n",
 			channel_readl(dc, CSR));
 
-	tasklet_schedule(&dc->tasklet);
+	dmaengine_schedule_bh(&dc->chan);
 	/*
 	 * Just disable the interrupts. We'll turn them back on in the
 	 * softirq handler.
@@ -1108,7 +1108,7 @@ static int __init txx9dmac_chan_probe(struct platform_device *pdev)
 		irq = platform_get_irq(pdev, 0);
 		if (irq < 0)
 			return irq;
-		tasklet_setup(&dc->tasklet, txx9dmac_chan_tasklet);
+		dmaengine_init_bh(&dc->chan, txx9dmac_chan_tasklet);
 		dc->irq = irq;
 		err = devm_request_irq(&pdev->dev, dc->irq,
 			txx9dmac_chan_interrupt, 0, dev_name(&pdev->dev), dc);
@@ -1154,7 +1154,7 @@ static void txx9dmac_chan_remove(struct platform_device *pdev)
 	dma_async_device_unregister(&dc->dma);
 	if (dc->irq >= 0) {
 		devm_free_irq(&pdev->dev, dc->irq, dc);
-		tasklet_kill(&dc->tasklet);
+		dmaengine_kill_bh(&dc->chan);
 	}
 	dc->ddev->chan[pdev->id % TXX9_DMA_MAX_NR_CHANNELS] = NULL;
 }
diff --git a/drivers/dma/txx9dmac.h b/drivers/dma/txx9dmac.h
index aa53eafb15195..f2abedb73d493 100644
--- a/drivers/dma/txx9dmac.h
+++ b/drivers/dma/txx9dmac.h
@@ -162,7 +162,6 @@ struct txx9dmac_chan {
 	struct dma_device	dma;
 	struct txx9dmac_dev	*ddev;
 	void __iomem		*ch_regs;
-	struct tasklet_struct	tasklet;
 	int			irq;
 	u32			ccr;
 
-- 
2.43.0

