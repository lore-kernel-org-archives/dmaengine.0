Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556731;
	b=CHMmr9NhdQ6aMpKqgfjwReVzR1iCPrs3TDkQpCJOaHtpH5Om8/B7nm+GFbf4AAnfzHkO
	 6rwC8hUg4YYams2oUvJKLy57+gZn2hFt6KuJvI55QglkTBoLzqyY0aPrN9eFlcPqixVFx
	 DdLk5C7SiCQFIpWqS7OmQgfAg2r9pX4ewpLK1M3eZ6E4BMEdYaUYNu6wnfutxxpGo/p5I
	 eF7STe2qQYpKeBMEOsybjhEthWurr1tvkwcG2RlvEzX3CA6gCDloT52TcGsXK87WUjHvZ
	 XsIGicILqgnzCooFjl83XK2khWFGn0L+8y5pjGr4wdSZ/BnQooZY6r+zVePBXpwoiuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KY5V4aGoT3XKWU9v6PWbEd3qINYhab6KWcWCHkLNqts=;
	b=3x7whM5MNk93+UgKDM4C09PtV/JATsDXoJrjyFIOycYioC9UCLJTiS2nAnTMVL9ZmieW
	 vRqsR4bVgrkbLORMSd1S+1xRQqoAIS5GNeeB3b357fgn4/JNu9AkyiKjnFtSswgBOWsyr
	 pY8H+Ho/wJfNHs910K6kY34Jnv5+TCWXAgAE/kPU8EfiDtJcRNu8GZGUNInjfBSCaMhL9
	 frv0qjSJfD1XWJPODUC49V3iZa7pLaZSqMI3UhEKrWcjunqnmYvdUGvxLHUobn3rAlmyE
	 aw8yzZ3GLsvJDpuchLRGqugxMIjvHfMPV7vpE4GUX3stbKnpZ6sF80oNdo7bz6SUXPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwweebiZ;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E572606A691
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E572606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwweebiZ
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso3476507b3a.1
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556731; x=1799161531; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KY5V4aGoT3XKWU9v6PWbEd3qINYhab6KWcWCHkLNqts=;
        b=wwweebiZVq+9DeE5UlG+9d1E211VziYdGV3kSxS3F5pDFZSUj1ke8+Oh5SH5cTCFSN
         9jU1ks/++0KpNVDgVAqGP3veFBB/Q8/rQUCwGevDZtrB5AB2VeFZwNS7Js5DHTi+R4AY
         q4m/i6PAonYuuR/EzgfdGLqkgdS4MLmaT9fGndhH7iXCoHnpqMusfOyFwvK6+D8vlvbU
         7udgMxmk2fSG2MbGx6or+i2WFbgvCKIPN6fumJE9Q21jay3S4W/Zlcra6p6ngwuI1T1J
         eop/T6XlmsdtBGIC1AlnUgAWqTPF9gZEtMS7Uvh6slfiC6qadXdH0f9Fwp0McaDks6+Q
         kd6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556731; x=1799161531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KY5V4aGoT3XKWU9v6PWbEd3qINYhab6KWcWCHkLNqts=;
        b=05XyFPwy2w0sljLYwh+9tKoIoc3luAYYKYPT8J8EYR1odj/hCPthFX6HTYLgwubUj5
         9J8EY0c2MMD45SsqOZMYlLq3vJMmdx27Ltf+FiBD2V/kNvAf+UcWc3pUO/f+8Cv1WE3q
         vR6rbgZWjHTmbEkhwxtxK2F9ZKKZThkMnx8KuzKII0YJQJJ+QbSwzZIn8pscE6WjDhNh
         82imrc0i4+uEByAPkAbS4DZU0s5bWa5DEvbVI6b/2wmBM5IPzLyrCxAu/gzBtyV8Tlt7
         6rV8ob5PWESDuX2m5L9tqkPI0xz8uuSY7BFc1qPIAGUkoB6PJYJf/TBQP5xB/TKbwAA1
         nnaw==
X-Forwarded-Encrypted: i=1; AL+hErEIXrPed/XhTmT5G3vWMZc+RmfQ+MfLM401cfYJqsdyzKpXncMj2eJlcJQXl47sDwl2hJjp3Q0l/V8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaW/BQtotrRVXdvI31zm0GX8jGM5Rso8oi2fDmLhik1LBbf9JO
	5Uoqw1CdUNn/Md6u7qHnuiZamlvFPxWKev8xI4zmtJSRisbHeUbHdb2g
X-Gm-Gg: AZFdTZeAv76DaKvnhRbZLDu7XEBmdcujP/j23eaobbyy7S2RGiORrQWmuDba6bonpmb
	R0LiQbxFzZvUyPFbdQa4bSvAz22dClaz6qWiR+qknziVkTP3rT8YdunzL8MhJJ3qJjiAgd+u7yT
	KtS6IvBVfzu5CDXnY3VY5k+Vg3oQtlZlo5nLDWsrjxbKR7Ds/QztSEXHkMjP02UFE21IU6BWXeZ
	DEpaJI9stuny9QyGRMoolIUW45ByXOHeRce9yRNJXSjlwGz8KuGZBsUxxCuEl2bSY73p09nchem
	W54mpLv+NTrAIwNYAe1tBNcy4Ja1Ng2MryvUPN/I7bCFxOyOUFM7Q1SePd45UkuRzKBC6zjBcDP
	UogLUg8rGh6xbcNnmStLBuqxJisdbRqhLCOK/M9ZCx/SR0O3pdycMNIbjniOCDXKy1Z6W0RiH1/
	U0QE9TGLv3P9LDVpe7JxITtBUrRXQYcodeMD5bemon3GVuhib8AsUh1V4rFg6hQKCjpY4cEdGYD
	vp9IhccdAclt7MBjVVTj3lxkKLce8ziX/K2Js6BScdqhvutu0Lu/d1CrV8FxpAPW+FXZZmvh61r
	mubCtawE4VkH5wMEry4CtnyF9LETDMzCJhK3jdFH3NJWgj1FvW4=
X-Received: by 2002:a17:90b:28c6:b0:3bb:97b9:9834 with SMTP id 98e67ed59e1d1-3bbbb44362amr11047995a91.7.1798556730544;
        Tue, 29 Dec 2026 07:05:30 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:30 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ludovic Desroches <ludovic.desroches@microchip.com>,
	Frank Li <Frank.Li@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 05/29] dmaengine: at_xdmac: move irq bottom half to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:37 -0800
Message-ID: <c6268e796f7f9db36318c964adec623d9084b4f2.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/at_xdmac.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/at_xdmac.c b/drivers/dma/at_xdmac.c
index 3e83883cc17de..8d742101586f9 100644
--- a/drivers/dma/at_xdmac.c
+++ b/drivers/dma/at_xdmac.c
@@ -228,7 +228,6 @@ struct at_xdmac_chan {
 	u32				save_cndc;
 	u32				irq_status;
 	unsigned long			status;
-	struct tasklet_struct		tasklet;
 	struct dma_slave_config		sconfig;
 
 	spinlock_t			lock;
@@ -1754,9 +1753,9 @@ static void at_xdmac_handle_error(struct at_xdmac_chan *atchan)
 	/* Then continue with usual descriptor management */
 }
 
-static void at_xdmac_tasklet(struct tasklet_struct *t)
+static void at_xdmac_tasklet(struct dma_chan *chan)
 {
-	struct at_xdmac_chan	*atchan = from_tasklet(atchan, t, tasklet);
+	struct at_xdmac_chan	*atchan = to_at_xdmac_chan(chan);
 	struct at_xdmac		*atxdmac = to_at_xdmac(atchan->chan.device);
 	struct at_xdmac_desc	*desc;
 	struct dma_async_tx_descriptor *txd;
@@ -1860,7 +1859,7 @@ static irqreturn_t at_xdmac_interrupt(int irq, void *dev_id)
 			if (atchan->irq_status & (AT_XDMAC_CIS_RBEIS | AT_XDMAC_CIS_WBEIS))
 				at_xdmac_write(atxdmac, AT_XDMAC_GD, atchan->mask);
 
-			tasklet_schedule(&atchan->tasklet);
+			dmaengine_schedule_bh(&atchan->chan);
 			ret = IRQ_HANDLED;
 		}
 
@@ -2312,7 +2311,7 @@ static int at_xdmac_probe(struct platform_device *pdev)
 		return PTR_ERR(atxdmac->clk);
 	}
 
-	/* Do not use dev res to prevent races with tasklet */
+	/* Do not use devm resources to prevent races with the BH worker */
 	ret = request_irq(atxdmac->irq, at_xdmac_interrupt, 0, "at_xdmac", atxdmac);
 	if (ret) {
 		dev_err(&pdev->dev, "can't request irq\n");
@@ -2392,7 +2391,7 @@ static int at_xdmac_probe(struct platform_device *pdev)
 		spin_lock_init(&atchan->lock);
 		INIT_LIST_HEAD(&atchan->xfers_list);
 		INIT_LIST_HEAD(&atchan->free_descs_list);
-		tasklet_setup(&atchan->tasklet, at_xdmac_tasklet);
+		dmaengine_init_bh(&atchan->chan, at_xdmac_tasklet);
 
 		/* Clear pending interrupts. */
 		while (at_xdmac_chan_read(atchan, AT_XDMAC_CIS))
@@ -2453,7 +2452,7 @@ static void at_xdmac_remove(struct platform_device *pdev)
 	for (i = 0; i < atxdmac->dma.chancnt; i++) {
 		struct at_xdmac_chan *atchan = &atxdmac->chan[i];
 
-		tasklet_kill(&atchan->tasklet);
+		dmaengine_kill_bh(&atchan->chan);
 		at_xdmac_free_chan_resources(&atchan->chan);
 	}
 }
-- 
2.43.0

