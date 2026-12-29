Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556778;
	b=vTm6VKbEtVGdUKgvFNy+5QdR+wiqbm3n4NY6EuiaGb++85KtiJ9MMIDFY/wz8v1sO+qr
	 f12eJ7IFMpgotCG1M44q9LuYaft8dEGjaW8RTFYWg4w0CYHZfGpLAuTuHVW0aCudmb8s2
	 oOlWt3tYvRYfwVY5PL6ZztRJgdXutszi9VBYNi9E0eXYfxDdFvO99UVADQJUmlFVWrahB
	 QhQUsBk3K4QCfE/4dvMCKBexsNORrThE7RWfaaUK/AUSKIDvjRJ2UXhJk/bBfTN+uko7p
	 dDwO7VffDvnfnTCBcgu0D3kyDyVWeVpLQLKln21cOTv2gcCG43FAmv9/QgEYcGrFcMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y6pA1MwIjAdDl1PIjiz662IeQkYz008VW5zq4qiQJB0=;
	b=4kGK8OrfVD/nG25AiCcw0CuyYkT12ASve847zl+qTjXW15+rxc1Pd5/RoOaeG8fpmazS
	 S9dBXpcBykO26OXzt5kRmcDwfu2ZY3eiWiro3n5svYQtk09oVCM5Bb2fB3wpr7tkAv20g
	 cNo5zpztq0ObD60lk3U2mVh+Z/NdMD/sNdVQnJU91ry3pD2E+iMVMVFbXjbRDmUSb4jwb
	 qM5FUooorlS4b+6zP3H7gk6a3XoSdnT/4Qg76KTZkgR8FI+MlbBqrBUtB0GJBQeO1FB5Z
	 CS3St1WNsk6sjpUQoiC4EKYSfZOUQzHFuUenHbzXWeIJaPE0aECb4q3sMBN28AOkZxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ebcm/mxW";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2B4606A335
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC2B4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebcm/mxW
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so6718204b3a.0
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556777; x=1799161577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6pA1MwIjAdDl1PIjiz662IeQkYz008VW5zq4qiQJB0=;
        b=Ebcm/mxWI1kRM8lsxdf/9WI+5brpPko5IQyUjuzoTi+wPwWhn/q6soZdV9mko8RR9Z
         yWPVE01m0DrWs5+mpjZw7rAyy2Q7XOXsR7UyBb6xNfrHuYIqm2poZN/s++T/csxQ31aw
         PK+P6PRiBQ9t7dqqCd/hiOr3czaEk6pI6qmjZEBHwobJhE3/8bo7S4f5nQiAOUajTFXF
         1HdD1fSENZKGJBwEL6J2mHGtKlWQdDP/FyokzxtYlx03VhY3yZ2K2uAQ4Qvm/K1iCn4H
         cb5I/vVYQZ91tskQUmpEyzaF5rBAo3OY1xx6m+XzFc6T6nlegvnVQaYb2wHXCYXYxQv/
         27mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556777; x=1799161577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6pA1MwIjAdDl1PIjiz662IeQkYz008VW5zq4qiQJB0=;
        b=1GAf3Xb3DXxXxBAxa7PSPY4pb9D9iThlQSspb2SUFMOs6i43hqWEeuiF4FAzf+oJWt
         KZ3FZWeL9s0NLSwMP9+ELmaolwoxJeB4Pe4FcH7BNoOGGq/pASZX1z5ts4oGYk50QByb
         QrwypAVPn40F/eTYFx2TiUtRMMMeg7ccMHSEjHVQtAju7pG3P8vGxS/AmFGuvKkUQ27l
         F1G3TPnagqqhfpRSuBLEMq7wcpIegndMQOlFqqSfxvqVfpvmYT/aspjT86ZBvk7Ylu97
         bsxDLV6+BHeAbdKlQh1kXWVwieNL+lk39amX675DmRT2wgX9dK/W+qRbU9HkeszmbzBc
         l8+A==
X-Forwarded-Encrypted: i=1; AL+hErF8/djvcAhLNXfEm/DUtjNqbxASwTlvI5blNBmUYIKb5anQ4gjfWo004svFEifmFy+wn4dSMW09QmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6gVsUdm9rgdz7QdB3hIRwMWwNfBTH1Ldp5kYUN9H17u32LoAU
	B3JRt5B8El29AKW905nrrdW+R7stqWBzNzR339yagvDw+7TZV5jqlrmn
X-Gm-Gg: AZFdTZd5R7W12yrOklJpzBRaQaztSBUknzmalrPOX59G3BfLwEdpOqNxbIvWAbCeODJ
	gp0MdGX9vXpx/uu4VZrIiiA1BigkO7l0hzvbkIVvFgZ9qv5Rbv7hAHuiRFAaEKNBM7EDqLUTLfW
	/Su6yJt0P0q1DW9W5uC2tTWzjEXHFDDIbBrvl9ErcJe0b0LZ/BK+08EVYeTju04cvkjFLcVdf7g
	jQJo6F5owlrYGwP6gN1MEnCxXAg5Gv29MwchH1dT9CicHkozbAnI1az68bSyGnBNfSSH5zCUIBV
	cWJJdet1ZV2+OYCAp4gco7AC458QQrnZP1Z2ZQZFIFYlC1rqER2X0NXc4l+13oqOLg642D7YOOC
	DrFZO1DmCcxByWTf80Fk5JGsEWsVVy2DHn/oeP4w17eeSmfNG8cgBFUA2r02AwCEr4emRD8QKCj
	qBq0NHtRavtWORLj/tS74tdQNboSVYI304uTZKoQe7kOHObyuJ93Sshz8b//8kzeCidxhhc+vz5
	hF05pZydfcx/h47YovPV9nbK6eSb3nnlb4smkMBCLwMDPOTjIHErTFo8J8vniusJYgyC29cGLj3
	3GZEVpLFkHZ11iiipPHvqbR/7Yeb08W9q8Vs3TFgqQKznscgaQE=
X-Received: by 2002:a17:90b:590d:b0:3bc:b16e:1bc9 with SMTP id 98e67ed59e1d1-3bcb16e1cc4mr2522002a91.25.1798556777048;
        Tue, 29 Dec 2026 07:06:17 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:16 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 19/29] dmaengine: xgene-dma: wire descriptor cleanup to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:51 -0800
Message-ID: <d07093483ff55a7166c9820c238342bfd3f473aa.1798555165.git.allen.lkml@gmail.com>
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

