Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556738;
	b=KVynfNmIy6V/Bw6bBYT/0TYQQIhiISYxEZamyHXlOooiI1NDvD65gyVFoFwSwWNBCaVc
	 FEaW3ySrPl3JiIlgMIyMXSwXAQH/yqFRVGbuKaUJME1PJdlZ53FZwDrpUH3ezfRxi+TD0
	 4JoR+Q08cuY8LYA04SnmcFMhSK6FrUCvVinR4CdImiD++DSIvgIc2CY2KZ9HZpzj76/8/
	 /Q2spV2GyAWJdyhDeoFipvAlBuC6EOYVOOy0z108huGhzdYtOFMIiO67/0F2gfMc5ZxFH
	 BYHZJGVm+IHX3G8byeTo8pfg0axkByQe0NDOB9iQO6D6Dau1bfO/ksMDj+aCud1n2Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VViwHhQ63QPxUVcFQQYMQaiP3yEwMUWpVC/iOQwYUDs=;
	b=iJ/bU8xZMV1sGAxvZQ6MmZDQyaPzBq2RAE7cNqoNgZ43Y43ZyWUsNpUQnrbUJLwGF28R
	 hTdQ8tavt1MsRQgx5V27E0xUTxQqswTdMxahIaEe6J9zjKZjcXdPn2WzD/x3PUsJ6df2o
	 EmBl/V+hRi/LOeQK+Fj/FObvJ5t/HbSo/dQKxRSX2N15XHdiLvNo+wzCgQlwi/kz3QQM9
	 ER56ozxe3hU49g5R9zmLIdZ4bDrx+1alYlPg+Zip6ZVoP8ee25ZzM8O8pxbiuUYc9/N9M
	 hDxQZry3Jbxgb5knJTsdLFv2nt2C7+txC3pKcoAJxGzu4fuPJW/eazZn0M4mGMirzBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDL7b4gx;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF44606A687
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF44606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDL7b4gx
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so4205801a91.3
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556738; x=1799161538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VViwHhQ63QPxUVcFQQYMQaiP3yEwMUWpVC/iOQwYUDs=;
        b=eDL7b4gxu1TUG2aE0z5jrSgwZwmadKzMj83TPvDjMTqLSE5Up2ALz8YRMvnpo3wYDY
         IqRxX6mziSsoAt0EvzNjXs2R3fj6XFR+cIjvhjQOCwsjg2gIQPM+VIJTmgtEGmYCTgDz
         InTtl1FsHgfA1AraxE2I8uii70V2vEnaKPPk/WZBqLv9sr7ZYVFufk8Erbq0e57t3e86
         d4k3AWQSA34XMu7Y80DL72o/4CwWWP8R0ue69E/RQw7XobgHM718c3NAetW4aN6k54Qa
         xOj4RuqpPrvIrLr80ADopouzyue5U3qDFO6T+ogYi5uOXhIhw5YStE3gyXChhoU+Dxio
         /4fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556738; x=1799161538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VViwHhQ63QPxUVcFQQYMQaiP3yEwMUWpVC/iOQwYUDs=;
        b=ZD3W1PtHo9jAQmbWq4iga+rWqGV6/tPZQ4vsLf1bQv0bC78/krkTFgGluZCWfIm5qM
         ft732UC/Lsn8pJA5bRZznieJdR7JzrhGFIz3z7RjNPLJQ0ZAk5sIEhK/3QusRVZIxVT2
         bVC60f+Kg285nRfOF76gRz0VsSQmXs+CfuuEMp3she+HtfdsqpgTNU4x9ew4bI6/TZ+I
         Okp5i1RLBvhtGQUsni4lYAK+NsLjecV/bSJjIFRPRD2DVaC27441Z85B2fCuZHab2DdY
         M8sNashjvDwLZBRwmSFo6VFFL0BJpBUVa7NMnjcnv6cIS2WPf9XjbBAukO12KZtPpRo2
         egCg==
X-Forwarded-Encrypted: i=1; AL+hErE76pTLM9q0J7swFJc4dZ0xvSCN0CcdnU3lSBdYoempMxfltgpkWofDT9P3jAyqWVd6b6EYbHJ2lEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoSZyUTYHD2rbhxD5sXomoIo2HmSl9p69KhyTdSYHpho3SwKZo
	xMwwiTFVAuhJ66SLcYM9OumvvBn6nc/jyX7z1aoFz9i/daYAY1oMu0w/
X-Gm-Gg: AZFdTZeRM7SH1aBT0U+avLzwMLkPA00V/Fsc/n4w427nfq2ruiqgS7Sui/QLjvSCA1L
	NbmXvScVTrszP/YGsBNV4kyQ/UqRqFCXX5y27grzhkiN4Ce7BEjZvvOb9A6STRRVSEz53TPf8is
	bDXiCQ9N4qpvXxgSeKUDeFKBfa7xMgeCGenyJgXGbTJvBA1dJPnpRkXmV8uFDOCQGyBnM+3meTc
	h1bBRLo/eSfwKSkHxfFDdchI8om/YsVzFuWGLCtX/s35tm7xHo6uHd80T3tMnUAwc43rlTKLlOr
	K0FH60qDnx40hno2J0Ii2QeLnwLfr88wh8WesV6q52i0oaz7iYu4SUqO4XN8UrPqMcVpf2vS3iH
	vbR/Qhm8Wdq5guq2GeDCMmCxffTJCqf9W0mBTPDxOaK33q0sibREDyCPth5k/I5zbBW2pN9U/s2
	XESajuhOeSJ/d6DkZyz2LTh7hyyobqtWFkMTSOmfivDGBm/1ZLZ2y7bDyo9i76QVNRqvuThLIIc
	RSOQEKnS6S5lBDZYVF+hA/HAi09fRy8FXjo4uxvioFF9iJSno6Jt4LYZh4Di3DqWuw9MO3ZSoh2
	2gZDudqDrt6qaPZxLg0kxvrvpsF+TEMTHPZ072XYbo9Y30Zrr0ig
X-Received: by 2002:a17:90b:55c8:b0:3b9:4248:3847 with SMTP id 98e67ed59e1d1-3bbbbbc902amr17536408a91.62.1798556737837;
        Tue, 29 Dec 2026 07:05:37 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:37 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 08/29] dmaengine: fsl_raid: run completions via dmaengine BH
Date: Tue, 29 Dec 2026 07:03:40 -0800
Message-ID: <525522782237e51d5fffbe1f844d2c8b2d73d661.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/fsl_raid.c | 11 ++++++-----
 drivers/dma/fsl_raid.h |  1 -
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/fsl_raid.c b/drivers/dma/fsl_raid.c
index 9cc289f7129ed..e843f029ad054 100644
--- a/drivers/dma/fsl_raid.c
+++ b/drivers/dma/fsl_raid.c
@@ -155,9 +155,10 @@ static void fsl_re_cleanup_descs(struct fsl_re_chan *re_chan)
 	fsl_re_issue_pending(&re_chan->chan);
 }
 
-static void fsl_re_dequeue(struct tasklet_struct *t)
+static void fsl_re_dequeue(struct dma_chan *chan)
 {
-	struct fsl_re_chan *re_chan = from_tasklet(re_chan, t, irqtask);
+	struct fsl_re_chan *re_chan = container_of(chan, struct fsl_re_chan,
+						   chan);
 	struct fsl_re_desc *desc, *_desc;
 	struct fsl_re_hw_desc *hwdesc;
 	unsigned long flags;
@@ -235,7 +236,7 @@ static irqreturn_t fsl_re_isr(int irq, void *data)
 	/* Clear interrupt */
 	out_be32(&re_chan->jrregs->jr_interrupt_status, FSL_RE_CLR_INTR);
 
-	tasklet_schedule(&re_chan->irqtask);
+	dmaengine_schedule_bh(&re_chan->chan);
 
 	return IRQ_HANDLED;
 }
@@ -678,7 +679,7 @@ static int fsl_re_chan_probe(struct platform_device *ofdev,
 	snprintf(chan->name, sizeof(chan->name), "re_jr%02d", q);
 
 	chandev = &chan_ofdev->dev;
-	tasklet_setup(&chan->irqtask, fsl_re_dequeue);
+	dmaengine_init_bh(&chan->chan, fsl_re_dequeue);
 
 	ret = request_irq(chan->irq, fsl_re_isr, 0, chan->name, chandev);
 	if (ret) {
@@ -852,7 +853,7 @@ static int fsl_re_probe(struct platform_device *ofdev)
 
 static void fsl_re_remove_chan(struct fsl_re_chan *chan)
 {
-	tasklet_kill(&chan->irqtask);
+	dmaengine_kill_bh(&chan->chan);
 
 	dma_pool_free(chan->re_dev->hw_desc_pool, chan->inb_ring_virt_addr,
 		      chan->inb_phys_addr);
diff --git a/drivers/dma/fsl_raid.h b/drivers/dma/fsl_raid.h
index adbfede330a77..3bc11b12fa37a 100644
--- a/drivers/dma/fsl_raid.h
+++ b/drivers/dma/fsl_raid.h
@@ -275,7 +275,6 @@ struct fsl_re_chan {
 	struct dma_chan chan;
 	struct fsl_re_chan_cfg __iomem *jrregs;
 	int irq;
-	struct tasklet_struct irqtask;
 	u32 alloc_count;
 
 	/* hw descriptor ring for inbound queue*/
-- 
2.43.0

