Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743342;
	b=KhVrk9HzkwWC1reTab92hkTjCvQJyh6dVB3KzjKwe+th1oaYChFsR4KoxQziLaA+i9R3
	 ecpcKvlQMvN+SrWJ7nhLIYIL9Izmiawvxzj43UZa+vuJSImK0Dgy2KA/H5EDsg4vK5rRY
	 p1+cl4Rz1AEHOczH+fyq4h2LcG0gS9jjBd0JfuuRVMk+l54SDuCS1/3WFPCXDRimrVUnL
	 X0BHh5cmdkneerQR0U/nUWfCQQpEKeozdkLyqtKzkCLal1ou3b+kruNX1RhjhLNFf02pC
	 2YgwoPxW7N3TKn/3tkZESwHa+y820BrE0jQVW0wVvsoVl1Kj/V0cBm1xQ76jcIkZplg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4mBA3yUF5wWFjqjn73dCq06kOHhgiPQBdz80TiVnOXs=;
	b=D6FYIhwc2XLXt/fXvdjzESsJpZ07JlhZ/s3ew/4kuhV5ATqVs28PjoMxFwE2oO0ujk0+
	 EGAqb6rK1voRPBwWMq53KWfTarEs5W7+J9nr+9NYw8vw/fQE1L/QiormtyqDoY3aBXEf2
	 rH7rbw23TbX+z+gCWLtk3rcaLq8DHbpZVlEmZXmgZPlCTzgS/qUpHYHHcPc4Tf2gmAzeE
	 TsPUGS95oKY41X9U67CSlWIwxTNhZhUOCwnQxBG60fSb+y80mQQK5XWOSSMKy8iDkpJEk
	 0xqCN3c3E6yCWE8vTNwxXEp1rrq/6Z5/KAAAiIgwK2VXFEeMR9syfdwTEzDTVd3YzSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8LePzp6;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27FA606A32F
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E27FA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8LePzp6
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so3245069a91.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743341; x=1797348141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4mBA3yUF5wWFjqjn73dCq06kOHhgiPQBdz80TiVnOXs=;
        b=g8LePzp6lEh12oLSKaJ0sP/nR+ADRqKvV2KMBCcR1jOW32lpd4AcBiR8Qrx4l5a8bB
         M8ZovPwGwCfskhFgrkPqqWdmfbnCKfbfpyXd+ZEKa1OPSv9oVSAtbD1ICfzEmoilBdWN
         /2vqKotSElnKNFWnowp5OFxODyk4v5n4rHadcoJa3Tq/aOlhQEQegTtxzx2kHtin+lr6
         Wbq/ibZpqnR78dGzcJ4QYz7h/MKzhvodc4B4+s6iCEwx+T7DUlUkL8INc5xoGTzavwyt
         oyG6pc3j975kj7TaeHN2X+XT0R4AVOHACCzhxfh0cCw0kTlfsSvrWl1bMGhDY6Q1Rw+u
         UStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743341; x=1797348141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4mBA3yUF5wWFjqjn73dCq06kOHhgiPQBdz80TiVnOXs=;
        b=GIPXmeJWcix5wKpPFfVgmZBRY8uHzJ6Nbde6Ry+6S49qMih0guQOgwkrXra2mTmf+N
         LvF0WoyX2HMHEy3kOfFkLKPrVukJUr53ay+k3818jKnoligNW6clu3U8Xxuyf9h5Iw1h
         vKhls8/BP8uGql2eaeTGJokHHISIAUVDPMPJO5DbpcWNWnu0dr8kotHMRqiDXyPKkR1O
         R08OnPcyJre+B6qB75kMkKVwlgiC4REM06P6gTAcrlr30+pYoGwmRsHXCypcThHXEA5H
         5oI8kfiW02vgASNvtGo1m87K9XTRo1skz/NGGDFOvgWJAP6PhujS5W8MxOebjxztR6KF
         5R2Q==
X-Forwarded-Encrypted: i=1; AL+hErHobgpheN98fWP9gR6L1RrEdMw7HPfN9eqUoZ1mJc3hKseHF9rnMz1EHdddaB2CXK3OSKJQW75WZno=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/XZOqo/eZBn+FML9ANcCp90LOfeTiXfHj2weLODd9TxckOi2L
	6rexbLFBHwFNfx8dW3Utk0LbcFAEX2vH9OqQom9Xw9a9uyt6j5epmXiA
X-Gm-Gg: AZFdTZfROiOcgmo59Q85ZpUIYB1WeICLamWnprNLBmVuIzT9KiXq6hBPJdtIjYwsKHM
	JRNTvyorrkUeXwwmdAKo+InYwWXaA6ySTlKWrx5jWU5WsWr4bcE7ecxROpRBVVjI3py2cR7h5Pe
	q+RXYBh6p8h8ANop4E8zoVDccGIox0xQSPc9NKqicl7ITNbCgSDWBchofqH4dGRKXlpnlIeR45y
	H615y8iE9MTfbqlpAEG4IrnoTIGl7ETsy4KiyoFLkKmSSKkJPts1coX/05lOHH+DHs0g1fINp/7
	AEn0qKadDFO1YUsNJwClinyIKbNJyVZh/YSQe5jMmKYQukVWTkI8jxae+2aeuHgA3Ofj5PnnwyO
	souOhX5OkLvAKP+5IZEvGz2pyBxXZHAGX5FyZkSjVUVTvZCJ+oQ2EyRpc97jXjbA9AMKrdfImKw
	gk9imrwrbypX16IttetY1+V0/6SflGhSsbg54BElDISyQbdX9JVl21Ni2Lu9zNIBGz0EwuHssHP
	9vC3C2w3zXes4x+TSvyT6gLbuc70x2rllbYvNa9XtkgeNc4/QmOoqVmUwl0D84JZekE2QiCfrXV
	AKyj5N3VVz6RcEw96r5rNvS3AQptNcE=
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b5e046a36cmr12617046a91.0.1796743341123;
        Tue, 08 Dec 2026 07:22:21 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:20 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Peng Fan <peng.fan@nxp.com>
Subject: [PATCH v5 17/30] dmaengine: ppc4xx: replace irq tasklet with dmaengine BH
Date: Tue,  8 Dec 2026 07:19:34 -0800
Message-ID: <f74bd6260392fb41768b47ce637fb34c3a57f9e2.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/ppc4xx/adma.c | 14 +++++++-------
 drivers/dma/ppc4xx/adma.h |  2 --
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/ppc4xx/adma.c b/drivers/dma/ppc4xx/adma.c
index 9e8b3e2956b4a..4252fa3cf4e6c 100644
--- a/drivers/dma/ppc4xx/adma.c
+++ b/drivers/dma/ppc4xx/adma.c
@@ -1653,9 +1653,9 @@ static void __ppc440spe_adma_slot_cleanup(struct ppc440spe_adma_chan *chan)
 /**
  * ppc440spe_adma_tasklet - clean up watch-dog initiator
  */
-static void ppc440spe_adma_tasklet(struct tasklet_struct *t)
+static void ppc440spe_adma_tasklet(struct dma_chan *c)
 {
-	struct ppc440spe_adma_chan *chan = from_tasklet(chan, t, irq_tasklet);
+	struct ppc440spe_adma_chan *chan = to_ppc440spe_adma_chan(c);
 
 	spin_lock_nested(&chan->lock, SINGLE_DEPTH_NESTING);
 	__ppc440spe_adma_slot_cleanup(chan);
@@ -1749,7 +1749,7 @@ static struct ppc440spe_adma_desc_slot *ppc440spe_adma_alloc_slots(
 		goto retry;
 
 	/* try to free some slots if the allocation fails */
-	tasklet_schedule(&chan->irq_tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	return NULL;
 }
 
@@ -3584,7 +3584,7 @@ static irqreturn_t ppc440spe_adma_eot_handler(int irq, void *data)
 	dev_dbg(chan->device->common.dev,
 		"ppc440spe adma%d: %s\n", chan->device->id, __func__);
 
-	tasklet_schedule(&chan->irq_tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	ppc440spe_adma_device_clear_eot_status(chan);
 
 	return IRQ_HANDLED;
@@ -3601,7 +3601,7 @@ static irqreturn_t ppc440spe_adma_err_handler(int irq, void *data)
 	dev_dbg(chan->device->common.dev,
 		"ppc440spe adma%d: %s\n", chan->device->id, __func__);
 
-	tasklet_schedule(&chan->irq_tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	ppc440spe_adma_device_clear_eot_status(chan);
 
 	return IRQ_HANDLED;
@@ -4126,7 +4126,7 @@ static int ppc440spe_adma_probe(struct platform_device *ofdev)
 	chan->common.device = &adev->common;
 	dma_cookie_init(&chan->common);
 	list_add_tail(&chan->common.device_node, &adev->common.channels);
-	tasklet_setup(&chan->irq_tasklet, ppc440spe_adma_tasklet);
+	dmaengine_init_bh(&chan->common, ppc440spe_adma_tasklet);
 
 	/* allocate and map helper pages for async validation or
 	 * async_mult/async_sum_product operations on DMA0/1.
@@ -4236,7 +4236,7 @@ static void ppc440spe_adma_remove(struct platform_device *ofdev)
 				 device_node) {
 		ppc440spe_chan = to_ppc440spe_adma_chan(chan);
 		ppc440spe_adma_release_irqs(adev, ppc440spe_chan);
-		tasklet_kill(&ppc440spe_chan->irq_tasklet);
+		dmaengine_kill_bh(&ppc440spe_chan->common);
 		if (adev->id != PPC440SPE_XOR_ID) {
 			dma_unmap_page(&ofdev->dev, ppc440spe_chan->pdest,
 					PAGE_SIZE, DMA_BIDIRECTIONAL);
diff --git a/drivers/dma/ppc4xx/adma.h b/drivers/dma/ppc4xx/adma.h
index f8a5d7c1fb400..9af1feaf0b9a8 100644
--- a/drivers/dma/ppc4xx/adma.h
+++ b/drivers/dma/ppc4xx/adma.h
@@ -80,7 +80,6 @@ struct ppc440spe_adma_device {
  * @pending: allows batching of hardware operations
  * @slots_allocated: records the actual size of the descriptor slot pool
  * @hw_chain_inited: h/w descriptor chain initialization flag
- * @irq_tasklet: bottom half where ppc440spe_adma_slot_cleanup runs
  * @needs_unmap: if buffers should not be unmapped upon final processing
  * @pdest_page: P destination page for async validate operation
  * @qdest_page: Q destination page for async validate operation
@@ -97,7 +96,6 @@ struct ppc440spe_adma_chan {
 	int pending;
 	int slots_allocated;
 	int hw_chain_inited;
-	struct tasklet_struct irq_tasklet;
 	u8 needs_unmap;
 	struct page *pdest_page;
 	struct page *qdest_page;
-- 
2.43.0

