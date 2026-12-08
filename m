Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743347;
	b=Qsssk8kQAabB8VAnohMi83ekcXNkbefzsiGrv8OorydZPqnnGX0DbKXa1/U5xvm7z1R8
	 34QGLhTOqEOda5dMBjjay7j59UXtGVZCMwnrg5OSQ1nqTcXz4T7u2oza1wN+W6NF8eIZ6
	 LFL7DfRx6GkCe6MlV4tDs7eXm32RlI49bs5aFAfKL/ukTA8F7mZUXaSYWg23jMDfBJqo3
	 WisETUSmnTlmM/vXvQUndXyDtCURYy8GrOAc/QZNyA5PefRCfu2Sql8TpaK1ORGrmnGEZ
	 jiinCow1+BUHvwmNoKD/7syzNljeg0OXx33CAhQGm7Je6nv4blIsmyYdX0D6Z62FQ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y6pA1MwIjAdDl1PIjiz662IeQkYz008VW5zq4qiQJB0=;
	b=IZCh7ML2or6NNsOWJCdPEGppy5PsyYQePrx/CUpripbVj47bMX+TX3sXTDli+hLN6hWa
	 mp6tSI4IxqaW1mWMQ2eGS6CFsdKsvizuMq0e/wICEkLbejRDBEeC4EUyj5k2vObddJ/YW
	 bQBjAf1IWGprjUZUuE2+lm4bdfPTo/NTCU+mcuDtgULrAF8J/KKSvfjSfYQvIRahAy/DF
	 YxOpd0qMED6Asj1vjAv4GnMT0Q6v8NMUQ90ZNk+M9h0S5fiSmecLkXttM/e7hNQ4gDFLm
	 S2qvM4ojNlLnYPv8V0/bE/OCZaPCDY1fDqweO5HyUuePdEdUTk40TIqRIfB480enesg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuTzBa8j;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF439606A69E
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF439606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuTzBa8j
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so633091a91.0
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743346; x=1797348146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6pA1MwIjAdDl1PIjiz662IeQkYz008VW5zq4qiQJB0=;
        b=VuTzBa8jqqrqHbr/p09cn35Z25mydKO7ERp+Fj3E/EhZWATf83rorbYdmt209AYkUB
         HErH0G8kl/oSDu0fcYZnBLZc0jxte2CbaMYoGeGOIyskv5HHmWFDmp3yO8WcR/HIk+Ch
         AA1ZDfDqy4jSqZzZsirxVvTyT4Q8lrT+MboTRk45owA3XIrgX8MgcMddke4f7iExtNS8
         tosN7y8X76HGTs1tad6NvIoOrdWiMXm3palfQKwqKGWdiaQ8ARu0T5WqVp68aYb22p/c
         Q+ccMY6iv8suvmFNOypD+O+6m7v6plyV4b7hP5zoTWl+U5zzgDN/vGHwItVRvFWE8/6O
         7Xlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743346; x=1797348146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6pA1MwIjAdDl1PIjiz662IeQkYz008VW5zq4qiQJB0=;
        b=Bw08iFVuaoDgiZSHRVuI5jJ/xZOjqcvUKIvzuAN5tYwoy4gzD1lqpI53/+NfLnvvbr
         6t4e51Mgt1uQtxuh36igIIbrRtUu1UeOZV89PTUbt1OQuqvV8bN0e3BJHMBxThaKgElL
         vTP7ephTd8L4A1wZMItO8Kg0c6nonh9Tl6AicZe2gupNP0qPPBWnI3/FgGAXLC7Hot8u
         ugL0uWeYVowtgmV1n5z13F8d/JZkBCHBcwYgJsMXeSM8skCeLohiu7QC6Ve1livUR1PB
         ewkih46UccXtYyE3GEzUS3T0eS7JGauNui1aYKx7t2TMMBFxqzXwCWCtPZ0oPCWJX6+p
         JT2A==
X-Forwarded-Encrypted: i=1; AL+hErFPdNebV42Wc2rOsJUab9nU3xZbyV1Z6PswguS3O2U/CNfAOhLyLr6X1A8BMvnOSIYkEcvg8qbOy4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1lxiSB9D0g+arcKUel7A3hS8UZ1F9TRsBuPc86pKLaW4AJ8Ky
	XE6dQ2SGguyZsnARDenOdhTccLcOqrRJVKjBEfx1h5KhAKDE/663yicW
X-Gm-Gg: AZFdTZcYH7+ZDJCe8JWmW0yqk62HLLOCpy0AWZDXeQPSyx2+icBry++cLaspHw+9ZeL
	Ig3UmsDmlZFDaH5QB7iluDNwbdaFWrg3sW/M81CUcUzsVZbhtRXzumgjz3Y+KeyY+IBpewyV8Ck
	12n9L+Gvddp4dw+VeqnRLqOWhOxppV60S74p4jeh6Ucs0xoYnNvF64RSDlwkAmD9K55b9ZkQWa6
	uq1EDHcRHvuCaay7hy3n2eJZ4Im/EPJgJIKwjWekRaDme15aBvxa7Bq1Gr1/9oaUAaiBi0KkN0E
	ohdcetIgUzpPJG0qosTMgmth2nwE6w85G4hWlPzDCm3bXxIxxwKQsB8hIFRS8n/vRMFwS9Lo9Tc
	d3NT0EUeWsUAcscA4uFKzfZcf2/wDObL5k6OPezKY7k2g1ZacVhG+C7cHtY0nvGo97B2fVEQ3BR
	VMJu6zAk5HH5T+IsGkXxBWTfPS+3MlKkRWTu7d2HdilHFFY8ko+DZEGl3ofd9UjsI7YNi6Ad/vf
	5KdXyNb97P+4X0PEucrcSQqDti3WxYH/UNVERXM0W4gPK78RPqWhxlCNXdQC9EQaw8cIbZXnPbX
	kEoTeuQQGr1Pi6/1bZNOwFAMvWI90lSqitEMyMrEs2lDpZ2ENmxa
X-Received: by 2002:a17:90b:586f:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b5e06e30e3mr13443036a91.55.1796743346069;
        Tue, 08 Dec 2026 07:22:26 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:25 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 19/30] dmaengine: xgene-dma: wire descriptor cleanup to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:36 -0800
Message-ID: <9c85b38708398205d29e957e007b56cd2168da3a.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/xgene-dma.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/xgene-dma.c b/drivers/dma/xgene-dma.c
index 8d1c58ca0d48f..36224e5893738 100644
--- a/drivers/dma/xgene-dma.c
+++ b/drivers/dma/xgene-dma.c
@@ -260,7 +260,6 @@ struct xgene_dma_desc_sw {
  *	These descriptors have already had their cleanup actions run. They
  *	are waiting for the ACK bit to be set by the async tx API.
  * @desc_pool: descriptor pool for DMA operations
- * @tasklet: bottom half where all completed descriptors cleans
  * @tx_ring: transmit ring descriptor that we use to prepare actual
  *	descriptors for further executions
  * @rx_ring: receive ring descriptor that we use to get completed DMA
@@ -280,7 +279,6 @@ struct xgene_dma_chan {
 	struct list_head ld_running;
 	struct list_head ld_completed;
 	struct dma_pool *desc_pool;
-	struct tasklet_struct tasklet;
 	struct xgene_dma_ring tx_ring;
 	struct xgene_dma_ring rx_ring;
 };
@@ -975,9 +973,10 @@ static enum dma_status xgene_dma_tx_status(struct dma_chan *dchan,
 	return dma_cookie_status(dchan, cookie, txstate);
 }
 
-static void xgene_dma_tasklet_cb(struct tasklet_struct *t)
+static void xgene_dma_tasklet_cb(struct dma_chan *c)
 {
-	struct xgene_dma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct xgene_dma_chan *chan = container_of(c, struct xgene_dma_chan,
+						   dma_chan);
 
 	/* Run all cleanup for descriptors which have been completed */
 	xgene_dma_cleanup_descriptors(chan);
@@ -999,11 +998,11 @@ static irqreturn_t xgene_dma_chan_ring_isr(int irq, void *id)
 	disable_irq_nosync(chan->rx_irq);
 
 	/*
-	 * Schedule the tasklet to handle all cleanup of the current
+	 * Schedule the bottom half to handle all cleanup of the current
 	 * transaction. It will start a new transaction if there is
 	 * one pending.
 	 */
-	tasklet_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->dma_chan);
 
 	return IRQ_HANDLED;
 }
@@ -1539,7 +1538,7 @@ static int xgene_dma_async_register(struct xgene_dma *pdma, int id)
 	INIT_LIST_HEAD(&chan->ld_pending);
 	INIT_LIST_HEAD(&chan->ld_running);
 	INIT_LIST_HEAD(&chan->ld_completed);
-	tasklet_setup(&chan->tasklet, xgene_dma_tasklet_cb);
+	dmaengine_init_bh(&chan->dma_chan, xgene_dma_tasklet_cb);
 
 	chan->pending = 0;
 	chan->desc_pool = NULL;
@@ -1556,7 +1555,7 @@ static int xgene_dma_async_register(struct xgene_dma *pdma, int id)
 	ret = dma_async_device_register(dma_dev);
 	if (ret) {
 		chan_err(chan, "Failed to register async device %d", ret);
-		tasklet_kill(&chan->tasklet);
+		dmaengine_kill_bh(&chan->dma_chan);
 
 		return ret;
 	}
@@ -1579,7 +1578,7 @@ static int xgene_dma_init_async(struct xgene_dma *pdma)
 		if (ret) {
 			for (j = 0; j < i; j++) {
 				dma_async_device_unregister(&pdma->dma_dev[j]);
-				tasklet_kill(&pdma->chan[j].tasklet);
+				dmaengine_kill_bh(&pdma->chan[j].dma_chan);
 			}
 
 			return ret;
@@ -1790,7 +1789,7 @@ static void xgene_dma_remove(struct platform_device *pdev)
 
 	for (i = 0; i < XGENE_DMA_MAX_CHANNEL; i++) {
 		chan = &pdma->chan[i];
-		tasklet_kill(&chan->tasklet);
+		dmaengine_kill_bh(&chan->dma_chan);
 		xgene_dma_delete_chan_rings(chan);
 	}
 
-- 
2.43.0

