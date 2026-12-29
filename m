Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556733;
	b=d+VeN1Wg+h8XIbXs6KRYlwftygb3vPGx9uUOK/Gqt13nUr8vhy2tL+ZtR5pTWP/ovF0c
	 yUUrtQ4k4ibkh0RAZ9M9sXUTpoluFYEllPiphSC210lisr8tVHupOJKoGRUQ6yrMj3OON
	 DcBHuj0cCB+Dkgp48IHMb1o3VqILko76C8kVAb+8uXt70agZCfD9hZ5eYiqec2lce62Hq
	 8eVgmi+PDWlv1eRFoRmQtA4lpXF7fc/M8Dc2riMLRm7hCYM3XW2Qq4SX+EY7C1aC+uBTa
	 lZHKMbrU+0zqFOS0Xqoae63FCRlSOz/StMYss2ODVqaxTXIb93cvjfVJMQQzZiL2EXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6tsJuE+iMmSgFwZNjj10TDPXWO7Iq9JW/E6jRdbaSbk=;
	b=c9TjU2pNR5Lzc6zdwVfY40YQPUF0N1/hxo7s4AvSqozs0VS34WppHp0kwAjdOwZMGsRK
	 RfHU/kgP1Rwox9T6k0Y0Rtrfw45lP5DFKXrkGEncJTQ7YlGK6XyoqDqyrs7hxvWTVzlMI
	 vMtOlJLiOj+zESwn3MsuuNYCJqC3rFsixUoD6edWhOL9GRTWWGyx2Sz+Wli+6sp2B/tHY
	 Bru98DsCNOdc8E3KZ6laCxnfEfHIDXi2Hzkpk3KMMB30JuTP2rkJQTXnJc1w/3B/sYUUx
	 Gge/mUj741YJv56YLhwJ2sH2nluW9RSZrgYWhj7/PxwACrTs53tC77EogOQdueU7/hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+xrLR8B;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78250606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78250606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+xrLR8B
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso2831421a91.2
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556733; x=1799161533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6tsJuE+iMmSgFwZNjj10TDPXWO7Iq9JW/E6jRdbaSbk=;
        b=K+xrLR8BwEBvjY7wS84RK73w8dSZrWFAxgWUfL12UlJY81Ko3AbPbMUBptQKTU2wWm
         wwvjlfXLYp2O7zN3W1vlzQz/GKxvo6AEv1nzKx1AhOJgYp/DV9W5oL33X8l/Bw7r97yN
         CfNefUIFmT8v8imn3OkDOhi7BWG83CeQsmY9zMekqWW6ltDlXDivq1RaY4iqCwAGhsph
         /jMeb1p2RxRnJiT5SR5xTTzbR2j9wxmkteovIm90g3k+7mDBoN9SJYC/U8vbdCS7ili1
         a48Rg6lfgnMNT4il/uywqlexhNp9rBWnnuhQS3khYo7p1qm10wAl6lC7Ku4gjhpquPX4
         djnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556733; x=1799161533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6tsJuE+iMmSgFwZNjj10TDPXWO7Iq9JW/E6jRdbaSbk=;
        b=Fy6Fy/iykQyHlaakf27WOFsDJgfqUicIlyoEEy3+4ZZvHUeljC08nYl3c8LVyKlPRb
         EI3PACdLIt9qK5xvOWARmRfNoDWP5NKFZGqITMmseH8npJcIyZc/2hfbmxPi34sWeRAn
         AO88sS8bA1WLY+BQYUX312MuXlGAxWlyoB7daD/lBfhkvrph5TDp5ZGUGnvFTG9BH6Wn
         MoCqtIBRXRNM6t3NYSl72Quu9mQJYgGOY0lkYl0qSjKHhXU0qmWdh4YNiPtlLZw8iB8c
         /S6zbZWAZTJYsxCA1sY70ej8T14uXqObANBvXKCgSbSIXfFzyQfIIBpN6+xsAfIS4QDW
         Lv5A==
X-Forwarded-Encrypted: i=1; AL+hErGbfOMRxmJnudzhaOmyN3HD7yoNx8inftAeXhA6ssz3IqVeRxNQLifw2z5LcQmXHPNPMDF62VMKMf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVqKxbzNPv9sqBlpZ38xhqIoFWsgP4/js4rNnIixkgRoNVYAWB
	0vBQjtfnsPvk10QIdeJSbuxJf+z0wjIACtSzaX+cbFJnY1GHaLe/Rxee
X-Gm-Gg: AZFdTZcFSIg9Ml6/rnXiLFAMn8zOzPXNY1OJmwOhG0rRmnAYCXzwG9L62nbuv0a38/m
	WVOcyLeDRMqicQcPUWuoNuJduq1/lpYYMjIHG7Y4JWYbYXu4H9fPECJr/rKXnA4Gw5723T4zJQr
	xTowDqS+vvV0HDUFs0U0jXM9/PCf1HLe+JtlCo25wg5DaCUchD6sGZxOBIKRrYp9RIO0N1h3xBR
	5sC+HEH6MwP8NwTvXdoLDuE3qgArJvOgic/a2LgnZiNz4EsjcjYrg/3ykpVUmSuuITMtxSBr0FI
	T/Hi9rtIXrFbNENWaX5u5f4ZNQpCybYZ+NiZMbSzJ6RvT//MedveAdL10qZMoyYwNAAim5DwNbv
	TpjVJ3r6cAXLFJuvTPvTzGz/wbt7YUGN4okChLItQE0930U8PVTclIoqMcGAyaet+E+3xDKw34b
	kdvIfoH43RpdX9yi5YB38afPBXF1eLE2oU7uTJ5YlhfF4fu/OKs0/Z7BLt4Wmz16CBoOlHxIepA
	rTwlkuevmxD3Rnt41hJcc4sjfnnNJzgs35Yk5YqI34U6kp5H9Z2b5Oa21qeTMJochKCt8p+EYBU
	A5wQoAzu1zT8T2cXk0Kh+GsoM0Y+LOHI0YpX7fDVlQb7qDRw5dU=
X-Received: by 2002:a17:90b:3b46:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3bbbb7e3741mr18370347a91.46.1798556732847;
        Tue, 29 Dec 2026 07:05:32 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:32 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 06/29] dmaengine: ep93xx: hook callbacks via dmaengine BH
Date: Tue, 29 Dec 2026 07:03:38 -0800
Message-ID: <2fb49bd0c3a5f1b86987e40833412e862abfd7b0.1798555165.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/ep93xx_dma.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/ep93xx_dma.c b/drivers/dma/ep93xx_dma.c
index cbfe74fc8d71e..89439a58cf104 100644
--- a/drivers/dma/ep93xx_dma.c
+++ b/drivers/dma/ep93xx_dma.c
@@ -167,7 +167,6 @@ struct ep93xx_dma_chan_cfg {
  * @dma_cfg: channel number, direction
  * @irq: interrupt number of the channel
  * @clk: clock used by this channel
- * @tasklet: channel specific tasklet used for callbacks
  * @lock: lock protecting the fields following
  * @flags: flags for the channel
  * @buffer: which buffer to use next (0/1)
@@ -196,7 +195,6 @@ struct ep93xx_dma_chan {
 	struct ep93xx_dma_chan_cfg	dma_cfg;
 	int				irq;
 	struct clk			*clk;
-	struct tasklet_struct		tasklet;
 	/* protects the fields following */
 	spinlock_t			lock;
 	unsigned long			flags;
@@ -796,9 +794,9 @@ static void ep93xx_dma_advance_work(struct ep93xx_dma_chan *edmac)
 	spin_unlock_irqrestore(&edmac->lock, flags);
 }
 
-static void ep93xx_dma_tasklet(struct tasklet_struct *t)
+static void ep93xx_dma_tasklet(struct dma_chan *chan)
 {
-	struct ep93xx_dma_chan *edmac = from_tasklet(edmac, t, tasklet);
+	struct ep93xx_dma_chan *edmac = to_ep93xx_dma_chan(chan);
 	struct ep93xx_dma_desc *desc, *d;
 	struct dmaengine_desc_callback cb;
 	LIST_HEAD(list);
@@ -853,12 +851,12 @@ static irqreturn_t ep93xx_dma_interrupt(int irq, void *dev_id)
 	switch (edmac->edma->hw_interrupt(edmac)) {
 	case INTERRUPT_DONE:
 		desc->complete = true;
-		tasklet_schedule(&edmac->tasklet);
+		dmaengine_schedule_bh(&edmac->chan);
 		break;
 
 	case INTERRUPT_NEXT_BUFFER:
 		if (test_bit(EP93XX_DMA_IS_CYCLIC, &edmac->flags))
-			tasklet_schedule(&edmac->tasklet);
+			dmaengine_schedule_bh(&edmac->chan);
 		break;
 
 	default:
@@ -1415,7 +1413,7 @@ static struct ep93xx_dma_engine *ep93xx_dma_of_probe(struct platform_device *pde
 		INIT_LIST_HEAD(&edmac->active);
 		INIT_LIST_HEAD(&edmac->queue);
 		INIT_LIST_HEAD(&edmac->free_list);
-		tasklet_setup(&edmac->tasklet, ep93xx_dma_tasklet);
+		dmaengine_init_bh(&edmac->chan, ep93xx_dma_tasklet);
 
 		list_add_tail(&edmac->chan.device_node,
 			      &dma_dev->channels);
-- 
2.43.0

