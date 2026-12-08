Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743304;
	b=vd0ve5+JQhJ6u+hTFf+PXUlmk/QsGsgvSSXRTEwlb9vlKOix1Frlw1SeBqdtydpL5uBq
	 PPhKHntFAalYO8v4a2SEkeEyuiN5p4KhMSBCyj7I3g3ZqWtqDJL/ZEPZsBQfhJwMKJbqe
	 ek2a8i9H80GAwzqHT+/18cx5qIdynG0jW5UH9ffCytMDNerpAALfIiCfctSM18l+vOS9w
	 +FPEFdjntceNH+u6DX0k4ENgq1r41IXJpxHBAiR+0wnkAVlW0ZXTK01Ebzigk2uK4QFjh
	 ZyCF3xKzNAVf736MII7DG1JMYHtC5RBSK/tp1Xd5STLUfKzJBttjEd164U5YO9kqYDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
	b=bjGwyrIKPpRjCvAddfxAsPxwe/WV8Oa8vIQcgQtwY/p6XzgP/J9IF1yaIDCu2WcL/Jgx
	 YKMjCD7ljqZNY4TgaPnFEVYQ8veqRXs6JMPDtN1uru2cga+woelDXjNjQKs2b4eWakbtr
	 IPB8XxVt59CZlovBjz87oyJPTxup90v0B4h0kMb6ji2/vqZ1fjI1RKyLO+WMYNtfJ4FPB
	 SC2CjJ/k6O471TtfLKwha/oB4HSH4xlp2PBfvkelJO2Z+Usnc11IwxuvD69RlybEYnLyd
	 GTH7SpmEs1mATUKGfieh40TSdDbfb7J7cU0LO+ew6naBEHhlMf0nJnWp1fXP5r5eeeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5cJKP0f;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E30606A698
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E30606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5cJKP0f
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so1044844b3a.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743303; x=1797348103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
        b=F5cJKP0f9+T3rhV4mAAGTmbsaND8jvA7fl5nd89E1YIhzwnMbuZZDgb3BEXrLRotaQ
         kb2H/8PiLrBI0iNlZPwAILPFlZLDbQfttoMIH2PKgVovaYEgsEq4JyxFg8SfV+YCFUHN
         sLOzV4hNWWlaZoqyPIcdMr/CMXCJimBwO/bm74eOsuBGBOvyOkNQmzM+r6WrCltIb7ja
         hkAit7VGkh7BNQYa1+Fo0k3bVGERN79v2xmNl169ZZL6wHGy2baWngNk/189GBBP6ZAX
         4poWjDpRVih7Bd9AoFUBvk8lUQuVNLsd/Fqs0HDKzXlQLuGEBc9lGkf4FJn4iZLVMk+W
         nhkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743303; x=1797348103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
        b=OEb828ORMS1WdobAz9OUh+jCzTbZ71PXr7wBB2ktPhqiy3ARhZwG4+zVat7ElRjb6f
         sNLMlkzvdSHBzjARxccjxy0w4SVs/Bq+gFqJLFxnNlIeTWQhWfZW+Hc0yQhQTO9R5I9r
         7INzUbs2AQ62keJinMJa7tUfIm1Vbkqb9kAyLklhGMPEi7Ze5i6mihKZct5afpVwSiiJ
         5jhH2Hja2mXVxNb9T4GGHfttyGniGp4hkPg7q8+KJLM79UD7bu2lC2U9bzpxOPZ9AnOs
         6NktceBBOKYjLlwLHiZH/Ewsh6J83Ca6WrjGwqABlIADxREeR6wdwQdk3xaZc/OFBff1
         lYAQ==
X-Forwarded-Encrypted: i=1; AL+hErFMULcUVzoXnVsnEmrurVtZ5nRDc9GBncPqC8+Re1Db40732G3Mc9Y195dh2ENbeKDv7bhrBx33ljQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqnt44rgHECdQFz61f8YGWemvXfW6aXWL/EQv+V4xTEcrl5j/T
	von43TDZ8wHyRcSPV2EYifgHr46Sm5T7KPE9Bo2VuNlMxAbwLgdqvqHP
X-Gm-Gg: AZFdTZfxDfDxXRAI1tlkK0Kr0cLCxsHql636EbfX4GEXQs9fshB9Z9yED0PFnhOzb5/
	Y6l9R1cKzJyLubXjxrXOAZSPaCehKwLScudCaim64MZfBgaaycn51CjxjnJ1fcOivCZk3o7L76j
	zViE4g6D/jquujz1Koz3gceDwsBR4N/gyKkkAS0eQWPwtUP9IuuxFx4qB8bjaWUKCv4BJD1ltv0
	p9Elhas6Kk43GFd82aV+amP+Ht1ZsF0S1jOTz2tzXI91srY4l0afqCugMe4Xt2A1RNi1nNKb9lq
	/RKUX4wWKzh4d0Jr1H2n7KPTm4HAcUFXInPST2d88OZcwIdGK49HBl0kHxvBgfSCs8Znkh2DHQB
	gUutBI4Bbn7wMu6XwlEPnQsBSFRgsNYGcdgzLe/t2EMRv9KvXJcg6Pzhd/kB+lQJtXtueny/i6i
	VAsJQXupX+1V5Euij4iFkeqD2kqaufdgPsV5haEpiKXpQfD7LTT76g7s0agopbmQeOFXJkBdc3a
	DZlVF8YyyY3nlU4G8mVOPIpUjBe8n61ildAeA1crzIp9wv7RkCYrYypDVphch6rvxe1g105mdbJ
	O7fSMg/fCkJTqIapajENHuZDILfZSlE=
X-Received: by 2002:a17:90b:4ec6:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b5e066c4fdmr12233890a91.60.1796743303074;
        Tue, 08 Dec 2026 07:21:43 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:42 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhang Wei <zw@zh-kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v5 07/30] dmaengine: fsldma: migrate tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:24 -0800
Message-ID: <424962aa6379ebef8147255916fefdc47e36497f.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/fsldma.c | 12 ++++++------
 drivers/dma/fsldma.h |  1 -
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/fsldma.c b/drivers/dma/fsldma.c
index 99a878ed14445..f069d1bbff17c 100644
--- a/drivers/dma/fsldma.c
+++ b/drivers/dma/fsldma.c
@@ -970,18 +970,18 @@ static irqreturn_t fsldma_chan_irq(int irq, void *data)
 		chan_err(chan, "irq: unhandled sr 0x%08x\n", stat);
 
 	/*
-	 * Schedule the tasklet to handle all cleanup of the current
+	 * Queue the BH worker to handle all cleanup of the current
 	 * transaction. It will start a new transaction if there is
 	 * one pending.
 	 */
-	tasklet_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	chan_dbg(chan, "irq: Exit\n");
 	return IRQ_HANDLED;
 }
 
-static void dma_do_tasklet(struct tasklet_struct *t)
+static void dma_do_tasklet(struct dma_chan *c)
 {
-	struct fsldma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct fsldma_chan *chan = to_fsl_chan(c);
 
 	chan_dbg(chan, "tasklet entry\n");
 
@@ -1154,7 +1154,7 @@ static int fsl_dma_chan_probe(struct fsldma_device *fdev,
 	}
 
 	fdev->chan[chan->id] = chan;
-	tasklet_setup(&chan->tasklet, dma_do_tasklet);
+	dmaengine_init_bh(&chan->common, dma_do_tasklet);
 	snprintf(chan->name, sizeof(chan->name), "chan%d", chan->id);
 
 	/* Initialize the channel */
@@ -1207,7 +1207,7 @@ static int fsl_dma_chan_probe(struct fsldma_device *fdev,
 
 static void fsl_dma_chan_remove(struct fsldma_chan *chan)
 {
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 	irq_dispose_mapping(chan->irq);
 	list_del(&chan->common.device_node);
 	iounmap(chan->regs);
diff --git a/drivers/dma/fsldma.h b/drivers/dma/fsldma.h
index d7b7a3138b85c..cab33d010d516 100644
--- a/drivers/dma/fsldma.h
+++ b/drivers/dma/fsldma.h
@@ -173,7 +173,6 @@ struct fsldma_chan {
 	struct device *dev;		/* Channel device */
 	int irq;			/* Channel IRQ */
 	int id;				/* Raw id of this channel */
-	struct tasklet_struct tasklet;
 	u32 feature;
 	bool idle;			/* DMA controller is idle */
 #ifdef CONFIG_PM
-- 
2.43.0

