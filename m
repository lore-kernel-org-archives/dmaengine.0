Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556741;
	b=POUqeNFq8XyiQzUVIkJxilfgn4SIPN1yYSE+RiB0Y9eUNGICBaVKun5fCv9q2xUsxvqJ
	 6r4tz0yRYtqf8u3HYLP2KiiwyEOHPxKMAICI/cPZ6+NuxWNemLmOowAwim1nk1SDTwjeF
	 B7bveNxl/LUcFA1DrWFs9/1pH2y2OjbXLQbYOpadH+i/vgILOP3DiQ6cFrkZOMs3zNtpH
	 TmQ3Ufh9qHoP0vAwNUwRpEG4y2on1rRkIedAA5d6lPTDmYc/ydm2r8EYk5NDwF6dOWG9L
	 F/ld7b3szyASm2HIjdvkjqs37ESYw6qZxyK5wlTS2UtZAyh3MdRwMhBaDr57BM9A48A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vrjKfE3Y5wpVTnWV5Tsf+Lohx/EKwlCEfXWt/22DBHQ=;
	b=zOqMQU/MkLViU4Ui1j91xYdyYd2Q2uAYGzadyLmEpUkA7LJBy6vkE0QDxJOkqnE5zhdy
	 uUCnPvHde5kdxHbbQkUAAbHOhqRzTvnZzq0wYCrgalkUFBCGAZ1Hq0AtRsgHSB7QSyAHD
	 RtMyhvaP5e91Nqzax85lwKcffHEhnzV7jot/apyYiQzrRS1LpJzrcObA76K8hxuPakfSD
	 apEzqxiMrdH5RMjst03jDQd2TlsbFHkRKg+C8S4NsviL/X/9uB5U9E5cn6WQy3jKEvK7I
	 9ueQaJOiO+8vg/+wHV/H0ngpTfQJ86LJRClFX8y8oH3Z4bYJx7LOZKOX9rNOMx4LreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qatWPM6T;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47043606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47043606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qatWPM6T
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so3035990a91.1
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556741; x=1799161541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrjKfE3Y5wpVTnWV5Tsf+Lohx/EKwlCEfXWt/22DBHQ=;
        b=qatWPM6TDtpnGWbLrYKg7IB5FyN20J1BSS+l/OqKFo0QZevp2v7Gf/mi6w/f7T32Ak
         h61O/AKEGNJbVRWWzuTzvFs7HYuDxujuBjDtOJSret0QJ2nvZvMuXmL8N8W7yJB1e7ku
         xLRDaL9ltqGm1nIbSt8YqHz6Dzj1h4VxCYMPBfc/sfOKpGoPXbNrrDpIPGmrRdeOa1Va
         7/EqeCW2mplUZOcuYIs5pek1maI/D32K/v873J1zBr22bSYQxcz4KjlXAxRQdqG6cR/j
         nOaMRhC773DRE2hsMs7kFTyv0UnnJO2nVyj+MvIEIdJL/cPrUQtOoJv9Kwtq8rJ5hjm2
         x3/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556741; x=1799161541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrjKfE3Y5wpVTnWV5Tsf+Lohx/EKwlCEfXWt/22DBHQ=;
        b=m9RfdJScePYEIGVpsV8DCmcRUkSvE4z7yYk1lWbxNFwq63vdptfYxc+u76M0QeOtWU
         gxPI5atg6kcfGr4AlkcsuuPU9w9xnUGyRuwOXmBRZdpjWA6fNKoZ9kZO9uat3FNH0Mmb
         32p9lyfsZMOfaua0d4LX6BeKxH/WN3UDDiZ3c1tidIZO19M/yS4Qx92f38qgCeuHIcd6
         Se88LHN3JURs/R26yUlQRzBpfDKYGoTleNqhR6T+ZGoSm8EA2APCULTMzTAf/D7BnPdO
         9zjmdYFzE9aCwUe8vnAAGPeyOne00LchSb5tl9njw0tG0EBOYxVXRHXkFOY2TyfdQN3V
         anMg==
X-Forwarded-Encrypted: i=1; AL+hErEy8VXrgpXrrfg74J36HHRuEhtu6FjFZOvMWAtJuJTcmeagnkWACLVNGXeIjXdp+ucuAO0zKRRhsPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQoNeGWJrYAho+2XOnQgidlXwLmveNQy1NdPf9B7R/Mt3bAXiF
	SCa1qyJv0SVyHGlyyLlTJ3OK9m4k8JdZiDRfacnD6WtiSCT5mWVEHB0i
X-Gm-Gg: AZFdTZdwURyykcn8OwBIP7bkGytWrutmxQ/6hxAJzli6UqGnPi41BZJlk5cRZE3NZKl
	YLjFKkJ6c+Nl1JEmPLZu5tMcliOddC51iN4mOTok11aucbdPmMcHiJEeOamFctl5+r0ddquqGsw
	jhuoEUKrlDPjTvm3+Hy3bgkdAafVJcrNqGRvT/L+NLOmYVRx3XVueaSAlTyw9AbDGmfNhcXWMuO
	tLDOgfeo2Mr3q359hMPIW3AheZyLJIzf+Owf+FQuoV2sykEsVil6dmFuuz2gv6fvtcPz5ltqyqi
	Ar4RAoa50By2NU9v84RIsZqzFgfmt3roD//sDD9D/bqQD7jj0dfzQceeMf1tRqql97HQeyiIEkF
	PxuVpS0KBgmY6uH2hZ4QCmpSXBcAbeaZVE9Bqohj7uGXquhjKBo9AOGq+rDLDLkNtWe2JvD4yqD
	xH+hR8blE/OEy5iwDEJ51ubndPpUlII2ZPhs6uFs/mO8bvuqxrtcsLrEeacrFTpW11WlplLPNyU
	QICDGWac1ozhDWdIv5pk/pEx0UcyZk36Fcp2SeXlil+XifI/VIq2K06sPTrk0z8nzuVrZeyipyq
	ZCb2xc5sqS+O6qe54UoAdn94E6Rcg8e2mdJ6+JY6TaWhjR3UhOk=
X-Received: by 2002:a17:90b:4d8c:b0:3bc:d548:6ba7 with SMTP id 98e67ed59e1d1-3bcd5488633mr572935a91.27.1798556740602;
        Tue, 29 Dec 2026 07:05:40 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:40 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 09/29] dmaengine: imx-dma: flip per-chan tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:41 -0800
Message-ID: <5269d4f5a46092019c861182f38b3a101f6a5e5b.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/imx-dma.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
index 81c6276436f81..6b40a88299548 100644
--- a/drivers/dma/imx-dma.c
+++ b/drivers/dma/imx-dma.c
@@ -145,7 +145,6 @@ struct imxdma_channel {
 	struct imxdma_engine		*imxdma;
 	unsigned int			channel;
 
-	struct tasklet_struct		dma_tasklet;
 	struct list_head		ld_free;
 	struct list_head		ld_queue;
 	struct list_head		ld_active;
@@ -344,8 +343,8 @@ static void imxdma_watchdog(struct timer_list *t)
 
 	imx_dmav1_writel(imxdma, 0, DMA_CCR(channel));
 
-	/* Tasklet watchdog error handler */
-	tasklet_schedule(&imxdmac->dma_tasklet);
+	/* BH watchdog error handler */
+	dmaengine_schedule_bh(&imxdmac->chan);
 	dev_dbg(imxdma->dev, "channel %d: watchdog timeout!\n",
 		imxdmac->channel);
 }
@@ -390,8 +389,8 @@ static irqreturn_t imxdma_err_handler(int irq, void *dev_id)
 			imx_dmav1_writel(imxdma, 1 << i, DMA_DBOSR);
 			errcode |= IMX_DMA_ERR_BUFFER;
 		}
-		/* Tasklet error handler */
-		tasklet_schedule(&imxdma->channel[i].dma_tasklet);
+		/* BH error handler */
+		dmaengine_schedule_bh(&imxdma->channel[i].chan);
 
 		dev_warn(imxdma->dev,
 			 "DMA timeout on channel %d -%s%s%s%s\n", i,
@@ -448,8 +447,8 @@ static void dma_irq_handle_channel(struct imxdma_channel *imxdmac)
 			imx_dmav1_writel(imxdma, tmp, DMA_CCR(chno));
 
 			if (imxdma_chan_is_doing_cyclic(imxdmac))
-				/* Tasklet progression */
-				tasklet_schedule(&imxdmac->dma_tasklet);
+				/* BH progression */
+				dmaengine_schedule_bh(&imxdmac->chan);
 
 			return;
 		}
@@ -462,8 +461,8 @@ static void dma_irq_handle_channel(struct imxdma_channel *imxdmac)
 
 out:
 	imx_dmav1_writel(imxdma, 0, DMA_CCR(chno));
-	/* Tasklet irq */
-	tasklet_schedule(&imxdmac->dma_tasklet);
+	/* Schedule the IRQ BH */
+	dmaengine_schedule_bh(&imxdmac->chan);
 }
 
 static irqreturn_t dma_irq_handler(int irq, void *dev_id)
@@ -592,9 +591,9 @@ static int imxdma_xfer_desc(struct imxdma_desc *d)
 	return 0;
 }
 
-static void imxdma_tasklet(struct tasklet_struct *t)
+static void imxdma_tasklet(struct dma_chan *chan)
 {
-	struct imxdma_channel *imxdmac = from_tasklet(imxdmac, t, dma_tasklet);
+	struct imxdma_channel *imxdmac = to_imxdma_chan(chan);
 	struct imxdma_engine *imxdma = imxdmac->imxdma;
 	struct imxdma_desc *desc, *next_desc;
 	unsigned long flags;
@@ -1142,7 +1141,7 @@ static int __init imxdma_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&imxdmac->ld_free);
 		INIT_LIST_HEAD(&imxdmac->ld_active);
 
-		tasklet_setup(&imxdmac->dma_tasklet, imxdma_tasklet);
+		dmaengine_init_bh(&imxdmac->chan, imxdma_tasklet);
 		imxdmac->chan.device = &imxdma->dma_device;
 		dma_cookie_init(&imxdmac->chan);
 		imxdmac->channel = i;
@@ -1211,7 +1210,7 @@ static void imxdma_free_irq(struct platform_device *pdev, struct imxdma_engine *
 		if (!is_imx1_dma(imxdma))
 			disable_irq(imxdmac->irq);
 
-		tasklet_kill(&imxdmac->dma_tasklet);
+		dmaengine_kill_bh(&imxdmac->chan);
 	}
 }
 
-- 
2.43.0

