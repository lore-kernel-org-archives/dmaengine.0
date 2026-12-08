Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743310;
	b=poPUllAWA30dX60PxnFxN34Xx1POCKnJfgi2eeDa5PrSTPo98dC5BjV82RMC3vijM+51
	 Wn0awGhsAOEXf/H57RToraFrbCsBd7rxUaKQQhj6B/zD5ILYvcM4bbydsUDl8XZJOZGo+
	 FTNFJnXOUWajq6NItNj8PdHqO+L8Ef8wNIhSzmFTTzrOAJrXVoSOBDyw/EvF74EHmHlDV
	 0wk1aZq7f+bvdZkS1I6ktuissJFWdxyL1ZWJnzi5PejimWyHdwck6bN93PBg2T5Xn8vdU
	 GodOd96/y41c9eisZFB+FwTLX530+MBgnfNswFBsE8gYsRK997Pl/ghFNAAriYpWtrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gNpkYJkZTPQZggtqiwpGRGg1uzVN/U2KlOWXFnkFyP0=;
	b=lKi0B/nsT09kXqxr/SVDBdfu4xIwvuP6bI2zE0ecINJr3zUAzBpH/9XbqH9ytek//rH2
	 JE0gzvQTW4mv8i+NF0wNYxWzce6Vd73jOiIkdTwjvnW/ICWRGMazS0uDfVJKi3QGuozug
	 fZIpU3OtJNv5qKT2Lu73/BS/7fh4C4raMNgOYr1dwxZoJV8yJagm3CvObpUhxpEdCDRZK
	 50jO4scCgPGLJBkgLFScBYGDH5kOXtHAcGVUkJ/NQssYW2WJbSislRmHhnFdlxvk1xWRB
	 /xxk7NnHRvXJNQgnWMztx1IejtIdwOJijZIxPHZks725mnxAoeVu+5j+EFRtuKhtRxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNbcH8us;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42994606A33C
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42994606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNbcH8us
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso2107013a91.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743310; x=1797348110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gNpkYJkZTPQZggtqiwpGRGg1uzVN/U2KlOWXFnkFyP0=;
        b=LNbcH8usP+vzDG0b4gyh9Nw7giEMYo47ncy71UDOyBR8GM3D34yLHBqmTHRmOq65tX
         5ANM4q8Y8vmXV1a18Q+kDv1MaeOPFGJYn1pX4ldNsyvu5eTJuXGPPjCnyq03ohxbiepc
         TuRX6C8o8xOPtrJ6A7CNk1Ddk4iQIWkvvIdcM7Gp8aN32hcjHdBYvSNgSvVDSvQBOW/X
         vsGfx0Ww2AsndtNFdTRz5KjGOHn0ie/qfIeS6FO+gJPFaiYRxZFMw1k8+jC730DJcYuy
         Nig3JIiZkxyecmdYhNigaE+6C6Do/rzX6PqPn3MUFAkBS7pW0XXhbR7Sxv6/8dMAMum3
         pv1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743310; x=1797348110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gNpkYJkZTPQZggtqiwpGRGg1uzVN/U2KlOWXFnkFyP0=;
        b=l3IsR1OOYDeARwMOUvkl4qdKAR9SVc6jXHaGd1CIBipFD1h70tBTsJ6Socz5ICs/Gh
         EYeI5k3eCh9DOuXKeV9fYp2uN368CST3lY7aWuVF+Lw9PPg60Uw4MZkHOYf4w1J3mT6Q
         r9oDml4Z5XRekl30WXbjj8GbXWJdJty/lugSbMcsYeW8BT8vjpnqI074tn2vf6EBS4I1
         eGDX+OwnweATGW8sB+/nW/GGI6NxlK9HxmcCIDUFLa4EXK4h20S3yZeN256h7U6rlwyR
         LFA3lwr+mFqYFZtPl3XCC6z253zJlcuGvhaZ20gSr7jJu4eRqUVJBcQRkhy4veQtsaU6
         o9Kg==
X-Forwarded-Encrypted: i=1; AL+hErFnd8RPioY1Evz+MFSDCHsPrnIfaL5r/oFoyJjd4lEYXU6hnV2zWpuIcgEX/XF63AgVb2iiCpyKaaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHij1LjjH9yC4QIHjgaBvTzM4JEFmb5jOczs8YLXI1WqseE2cov
	CTWkfx7oRR6DioHeIU2MvZfZvGkRrW6WZMbVz2qnd6GCTeX4mHwt0HHx
X-Gm-Gg: AZFdTZcT6QZgrjqNym+fr0awkbxwQhBvXgQMUhV7DcUIYUcyz01qi1qeyj2/e2Niw01
	w1js1V4PxeV3Mz0Lr+YiUc6yYzpQeEcErWOhSsh4EcEIpfYREKNl66AeKzdEyywHXPP4L5jz7jc
	TVvIlFKRnlJaudbZpjcDY9hbbn8MOGMyPrlfu3p1OuGIngbDjhE1RlKroLf+jPIf1addGNQXCOZ
	pxl15tgXzftts85lpOxxx8wpo4RAuJm4fKumqXFDB/OaVa/Fl22y/4W/mRtcSrZqE7xxSAzz1Xo
	CvA0prdZN/+/HOBwU2wqUTQjelu7FiSd8JbbM8aNmFoyFWO3J+GM5+Np34QLdSQkkIfCExg83GH
	tyPCCbzUCG5AJAp+RbKi0CR/a784FLxGt1JQ6/EwS+vLITc6iJ0CFPhNPvNMKhE+ozQCgretD6h
	iaozmh5UF4miKttO0WSdnj2xHveCn8AjfV5f9ox1OIrsXqSjqYoRmjI+tvldzWB/YQvEcd+4qaZ
	/Ykys4+mxHK559wBbxSh/NRuelj9+5r+DSnZavNkFjjDj57TU64RRgn4qRlDvybrxnRiVJ2047s
	MfJp7xWCWCdn9zm6RQLmimpIFhfi0iWPWMbR83xq52bfHf1X76f61w==
X-Received: by 2002:a17:90b:28cb:b0:3b5:f366:ad72 with SMTP id 98e67ed59e1d1-3b5f366c518mr10832825a91.6.1796743309548;
        Tue, 08 Dec 2026 07:21:49 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:49 -0800 (PST)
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
Subject: [PATCH v5 09/30] dmaengine: imx-dma: flip per-chan tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:26 -0800
Message-ID: <763838c7a347989abac3c47358b5ec3050d470c5.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/imx-dma.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
index 81c6276436f81..308fe407fe161 100644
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
@@ -592,9 +591,10 @@ static int imxdma_xfer_desc(struct imxdma_desc *d)
 	return 0;
 }
 
-static void imxdma_tasklet(struct tasklet_struct *t)
+static void imxdma_tasklet(struct dma_chan *chan)
 {
-	struct imxdma_channel *imxdmac = from_tasklet(imxdmac, t, dma_tasklet);
+	struct imxdma_channel *imxdmac = container_of(chan, struct imxdma_channel,
+						      chan);
 	struct imxdma_engine *imxdma = imxdmac->imxdma;
 	struct imxdma_desc *desc, *next_desc;
 	unsigned long flags;
@@ -1142,7 +1142,7 @@ static int __init imxdma_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&imxdmac->ld_free);
 		INIT_LIST_HEAD(&imxdmac->ld_active);
 
-		tasklet_setup(&imxdmac->dma_tasklet, imxdma_tasklet);
+		dmaengine_init_bh(&imxdmac->chan, imxdma_tasklet);
 		imxdmac->chan.device = &imxdma->dma_device;
 		dma_cookie_init(&imxdmac->chan);
 		imxdmac->channel = i;
@@ -1211,7 +1211,7 @@ static void imxdma_free_irq(struct platform_device *pdev, struct imxdma_engine *
 		if (!is_imx1_dma(imxdma))
 			disable_irq(imxdmac->irq);
 
-		tasklet_kill(&imxdmac->dma_tasklet);
+		dmaengine_kill_bh(&imxdmac->chan);
 	}
 }
 
-- 
2.43.0

