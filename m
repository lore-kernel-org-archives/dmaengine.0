Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743301;
	b=oq54hTIf65NL92CaT/bDkxH3Ik4G3m6UOvdDZkCntr77lExEaus0+tOEp2heuH7VX5Kn
	 z3OD07J5N6UvEKZ9gtDaMu76W4ztBEqeRfrSORxo9P1y2gtngEuClqZIFAZaxQDGzhvL7
	 yjJLiW9v+ImWIlO/O7/kIV1lS702xt6R3mGeiV9Fprisoh3yeXGfss1IapGxGgxqLAE+N
	 J7F82QKBelueArhpJf3XNNlfV11ADUi7FiokPIsyaJxmKre2fjTOGh39JDWai0KBe68TP
	 8Hf73W6KBssbGHA3NbcFpZR2YxjrRqdRCcGAlsViwj+Io4PPA1epqcehjYCoD5sA0CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6tsJuE+iMmSgFwZNjj10TDPXWO7Iq9JW/E6jRdbaSbk=;
	b=t3kmlEY/VHgPve72VdFopGofc9Y+zpqbHkgIxVoXy4j6c0hvafXkVEwcf+07lfZRg/OA
	 49a/2ohhtpLX0XyH9+jrFpTlQXVDwhHOAqX9sNTdVJzgOtN4pOl9V5f06WcPXaUIerO3F
	 OXXi06i/FJ4EwvrcUN0hLcHkRkZW/gpJFb3QdxykmagEd2PRGXp7xGJvLwjf/hAJ/vwSr
	 /Dkv44cwLGUYf4W3iIXaUZrvizCI5IfScVdXOkwED8Rs9JTmFf2aiTLq+zG16edB1sBhd
	 /AaRq4meZ5vZSIIDydWoW0yCpsmQSwolH8K9vTLvT64D4xcsA3Cv2NigmICDEKKFjUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QwFOHteu;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94CE606A68B
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E94CE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QwFOHteu
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso2886227a91.2
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743300; x=1797348100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6tsJuE+iMmSgFwZNjj10TDPXWO7Iq9JW/E6jRdbaSbk=;
        b=QwFOHteuxwv2oyC290UAYVL6QCDBlXnpni5nEkFG0WNqSpQ6NBZ7Fdijt9xmgZ2SZA
         GjHatWACUvS3fDr7n1txh/Zaf4F4OxWaF8Qo+URMYp9tBvyi4/Q1KVZoCEwTfqVcWWAM
         o5yryaoIB8v3ifoVQaZ3sD71jJEm3yXLVGgeVeHIOzzO9CuEdmOAqCA1c3SKYyoq0eGy
         ayVEhOvYGhhDHYQ0HvHCVgsDsN/d8WdcX8a9eLwTWQcoeCq60L5FCJRH0KelNhE+ixRi
         WhUjBZ73DamgfcKyMsbmHNbRLv7C/wNhKgKUrYa0Hfq/A+OPaUrjbPdnSv20fYeQdGpI
         YZqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743300; x=1797348100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6tsJuE+iMmSgFwZNjj10TDPXWO7Iq9JW/E6jRdbaSbk=;
        b=E41S8eQydWIOaK6plPvA+ru8amYZ+bMUYGzg06gnSWrthCW2LlvGIL9oX3/ojehiXD
         6KUwgwaVLYV5Imly5XJ+noytqvrvxE2XhBguHsrlF6Aqvf5syvbZPR5juiHbI9zsCZtJ
         2RWzUROxDr2IzM6gXsmaQO03+pVBZlCbor5SCEr20JpUEbZhzOVFTUddZLS8jtLYeI0v
         nu9e5YS5y1CjwStu/f2pnbJfhVRoVwmcgRQ0n9fAJM1KmNuZMDKdaGbX8Vm7aqnhdbxw
         IgqPDaSuqOkqM7RcYJlCdLIfr9WVIfsp84HLDOWI3/xRl72V2MhKPR8DP/LlbOKQok29
         O38A==
X-Forwarded-Encrypted: i=1; AL+hErFj5vS/2DeGRd85zzFvoPjpF7dSD/H6j2MtRdg9XMUqBdHQHYGp+a6flDchgSiBqHIfMo3ZGphL/+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw3jEPytTPzqUDIIxGp4XH90pq+kDO0DPKJGdQ2nmuUGPJh0AN
	XEI4I9IOcNkXOV1w9LDVQpFAAxiRMWjA0hJHPFG7T6poABCKzl45DxK2
X-Gm-Gg: AZFdTZeSNjplCnoLzicb+SbzctLixOYQWpVjWSLF/Z0f3KJlRNUzNzNAj1/Ov1fQKCr
	/bFIXEQX6fJ0chhmp++dkQo/+TPwSI2hINrGCyjtnq4jSI0/fWO85cCwKBM8T9NhuEQwrBjxKx8
	4nTYFVkn77rKvQxogilm3E8BDgGo7ciV2WaGNKZ8fAlSaesYFUouW21IBMpIuaZJ2Ct6jMx1zjY
	QIdadcoXVMCBEWmOH+ln6tT8UUMveV587QFKrtPLpB3BrDhgonNxntqHIBlZ5Axdcvs3HCC7t3f
	wD7zmI8SMXGwqglWzS7P//XUHty5GTjwm5qyPPs3iXJXQ6zr9FVvCWeVyjzwntQ3+VMzDRB4r7U
	5yB2ZoMu0jMidmAdj2mH+fZy+vPgp5EDN4Ngfsl0Enmm8MAYXbMDmP04R3sOu0hLHE7DhQjr/rP
	pOqp3dYdET0AC+/+ajLpVyljnvp8Z8SyVhaD7SjKfy+cVwEWX8wLuekLM6hGe4Xt16a36T8vzro
	wLeaec9kPIqyWjU90tqcxoRPJDr6lRF38/fEGcihifzEKeomAiE1FY7gzxkXyBPc9a3fBvFcNqR
	tvHok04SEsliaxDjVekLfbgEvipnMJjT
X-Received: by 2002:a17:90b:288c:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b7e5929832mr8109260a91.34.1796743300250;
        Tue, 08 Dec 2026 07:21:40 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:39 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 06/30] dmaengine: ep93xx: hook callbacks via dmaengine BH
Date: Tue,  8 Dec 2026 07:19:23 -0800
Message-ID: <7114c56bee73b2068affd9443bcd7ea04f3cf74b.1796741956.git.allen.lkml@gmail.com>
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

