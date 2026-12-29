Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556792;
	b=NMMHzA6HkBY1cfmsoKwBiG+vjwqTrNb3a5ElZffUaLoqlUEwnkIT+QnmmJyuOc39SvDh
	 8aKf5HE8C8pWwvneQjOv0/peXT3pkVtOKy0lswPync4P6t9JVJH409+/xIETVPPz+CamO
	 Btc/MIH2EJNqRPvnE1z86K+pCfNwXZYRfgFbD8XD9IZCDbRAEK/ycS5+2CmfstxuXnt4c
	 H0iyLFMgP9fnv5tVR02XZxPOSZIlKj+n+RNJWXqkgwD1OHolmVCGj/a/wYKj4fKqed/uh
	 uUAP1avuDY23BvHh0fjnDfQWodh8r9niPm4WkCPnhiT87uZ6UIjzObCdepb9T8frc2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uJ6ihkOo8hSrA5cpejOy/aBLrBis0XaRSVTTewECu18=;
	b=ajda8daBTKDwXmYxSsYL3nUkim0SINMhHyOpQmJS0gHfM2LMqCnAjMVbQSinxspJPa3U
	 2jdV4hj5cr4IXWXeMdqkodZUUjog1VZXo8iPPn21RyM8LGJgAsD4ggWSq2AqoaRWABNYH
	 9YHVjcXjXYEF+J/O8HCv6jh0O72NV5K4iZnySHGbnMCcNjW+EuhTW6rMitfDF/USpXxIi
	 EOKbTNSDXzyCgIP5/zRdIajmwwqqL6Qpx53Hv9n0zHX0qhP3YFl+qc/2DLVWdO4bumIa+
	 YdZcbYyOXk1HGWkAl5UFRXUSWC5Kcjk3ODLl7+94+H17xVPBBT0NGwYDdg63G81CG/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pSpncB/B";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9FB606A68C
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9FB606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSpncB/B
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc751eddf25so4609988a12.3
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556792; x=1799161592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uJ6ihkOo8hSrA5cpejOy/aBLrBis0XaRSVTTewECu18=;
        b=pSpncB/Bm2/OQc8u3rrsCwkVShxzWfMMufTw0MtIhDcL4Vs8QefVvgbUeyAUN6j248
         2lIfInN/Z35nn5fS/YPuTpOFa9Pb31tuN8KCVPAhene2RbRS2Pix0QbkAidnWPJWAc92
         e9jKMDjXs9jXEJNOlKn3iNSab6V8YXd26y1J7N1aebVZTtu5cqiPfuEAyctM2eKixu4C
         TmjCTwBkg1lYuyQjJtPbWexnIBefVCBsCFHpmVnnlLqWECkLQDfl1LLjoSRWoFsLolMr
         crDPaM/a5DftOeBHKQCEWgZjMz2DgcpBoux9Ha/h0krcITGk/BK1lRNI19TnpfSOX0t9
         ECAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556792; x=1799161592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uJ6ihkOo8hSrA5cpejOy/aBLrBis0XaRSVTTewECu18=;
        b=gs+QYNIPVAh1op1VHqc+KKs0KgKcQq5t0O+sBH1pQEmvZGzFZIMD50FvYdH5jLMr23
         fJAOVB7XF1t/53iX6dDV0B8YMj4U1C2HioHWOwOOIsSaEQuSuaN4Veu7j+ObRv4VudIl
         YtDQCoDXqg6IYFECMq+P8L2O4MzlgJO3+eR98/zMZhsgJIw9DVbrOyE710WoKid3/vZl
         x7c4yR2udYeIk0QKcGp1dhJZ6XF4wte9FHjAI3jALgjgQ/CgtpWenKpu7yF7FOxGlqOs
         +wqSVK5uTp5aZrFxshodOglniH20jra9YI5/LrKRih7XXjIsosklbpEwUxbBOwwEpbqt
         fw/w==
X-Forwarded-Encrypted: i=1; AL+hErHz15lfwm/ocpV0azxux1LDrs9JYcM96iq5jLNtG//sJJLWC7aYRi/viwxHlJ3xOJpNy51qMD3yGR0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhj5FCFQhFQs0TIBHhaH8r4RffCRxtzG7+O2KOYvJuwoKpfZTv
	ErqMBpypIULwdRN0+E9ri0ICub3hsnDZ2iHsIYf7WpBlpYr3Gw2va+Fz
X-Gm-Gg: AZFdTZdSquCkwdoqenwRzd4e+5nZaeorpIQze27gtiYQqiEQHYFGtaxxaxOAjhKXn5G
	FvvrZLLXWxCayeUkGPcRp4A+K8OBt5epOJot1WjBmczpFH4ju8cfyf4RpCgfKySYCUUqKmrnF3B
	WHHAz/PQ6OwqB/dVKgAYYdX4a7rN/qmey51jspCdLMpzHmT25g1hN3pUvF99F8EE7dIY+4pvBw5
	bufw2KXTmbh0oX3XpxwO4EkXGB5i4ethM59RgUF39fbPn+bKwTFc0MgsRaLqbCbknUTINZhbBgD
	P44UrUy2tBQhIt155if201hIizB+D1ynPruKoKNYP4robHqNeyCYjw1gRC4NoxoWBcE8+Xg/ExZ
	nvM25o5qKISmVdz89i0RroaGyp5H2F+tAN6ej63AMrx8JhD7tsjb/jPL3bu9XFa3kMr82fEbI+M
	IqrBSORpm1Zy2WJQqXPWpcLm/znHk+3XPChhQvrCGjiCn2HEZ6I79wLl4O7JZhImiz3esp/8u6Y
	+W20fCNYv654+s5yWEvsi5TTY0Y04mOYTcTidQTp0B7gl5i29hI5MDidRqCPxqJBehDd462lNyi
	jteCg75D+kGw3fuX1Pyi1HfAMqiZLZmQAiFL9Z1er6RidfKse6iNjdyhqPhBmC+zTh5cyTYXpQ=
	=
X-Received: by 2002:a17:90b:53c8:b0:3bb:da18:3a3 with SMTP id 98e67ed59e1d1-3bbda181159mr17378473a91.49.1798556791876;
        Tue, 29 Dec 2026 07:06:31 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:31 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 24/29] dmaengine: txx9dmac: route callbacks via channel BH
Date: Tue, 29 Dec 2026 07:03:56 -0800
Message-ID: <0cea0628238087f0e56715289f1da0991c128303.1798555165.git.allen.lkml@gmail.com>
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
Reviewed-by: Frank Li <Frank.Li@nxp.com>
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

