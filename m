Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743334;
	b=4vHgpcTLCFF0amYsaxaFCsEnBC6L+Cp2+ofqxu/govwesQOIB/fOnw7YS1J+UFhSYIlD
	 iIk/b9ezk6eSMr4mczUyNfpN6uzxYVAT3jiduTRzo20ZCQQqqFfEyeerCnPemb7fxI2Gn
	 IXTL0+ghWBwKAfOJFsjzWfUftAacxZChR+VV7U/v82Sg0fSXxh6lnUOCWC/kCorPqHsU6
	 KTuvp7aC7QHj73jqJbxUqzvWjQ47hCaAKHqAiqNgl9KxBuh8jSGi0+3RDH73r8iCK6E+n
	 iB7MnKqaCCwmB9xHtdjttMgrUzs5sAbqRVBAEn+XUzjJu8xq1awWzB1uv+ZhX5D5E5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uNSPCKG+sTSm3O+11tmnMi4I7ju6o/ZURGmAul+Eez0=;
	b=cZLBVRE0+o8A9U25azS2yNRpAxKHNHfMPnjFSc/ghvfqpc3D20ZICiLm8qCUx7fUtjOe
	 h/3j3uDQevoARZX3QwESHOBe5FA1+wk8Z/+qAtCC01P8v7AI9+fOMcex0jrg//C4L/dsG
	 9o41nPeqjCKjK54+B+yoB2o9v9L496/gPxTAoumwx4HDDNKOM9DRz2ik2rusuSPEdAvj8
	 g9nl0DBYEi/0d/Orce7UXEEUbZtlhnOSklgHoEGCP+bQaRIfpcf8KDJ1WBSXpghjo1WBO
	 IHp5mrjwNfg9W1tTbPhNB61FHwL6250dbkQyo/Qp4ftELxxxpQe4upeCvF045sP/VdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxYrQPVD;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8A8606A31D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B8A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxYrQPVD
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso489671a91.2
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743334; x=1797348134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNSPCKG+sTSm3O+11tmnMi4I7ju6o/ZURGmAul+Eez0=;
        b=nxYrQPVD/ttb1daevnEn/lw1mxEXQXNMPdxzWDBvI0302Wc+jR9s6cqXyCLxz/KZkI
         y5SZ08bK87BAeFZHHkAiTLQYBqyOnMmzcDs93V3y3JBtgDTsSZUn0Y7PoEwO+RGxMJB4
         ZmgHJepvUBl2W4ZO1cSKWqD00fCcgkdU4Dbie/klr9F1a5nNb7mJlledxgbHufs0TQa/
         f31ep9COfV3Y5k8HZNTcUg5xwkPXfj+fgDTRvVUba4AqLaDtWgdFopweFFOhmnRNDWOQ
         4X/fj0QbbR+hnTrY97qVaBP13fDbDqYd+1BzY1WZiOMh3Eb5JnvAMUwqY1AsF20oVLq/
         WTeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743334; x=1797348134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNSPCKG+sTSm3O+11tmnMi4I7ju6o/ZURGmAul+Eez0=;
        b=RaQ252UVZlDSIRCouEok91WH/3JEcaceQW8krCgCp241wl/bw3NuAFdYS5avw/r9nW
         mpIds5ptj/deaRJQCWlTd3uZEiEqaCPjnQXyzuKEjf/TNICFVSa/kGxAp6mT9suTDXko
         YrgSJmDYuQtQheTMixeDezbqqmUcAjF5hIl6Nfjhh7lkvsY+zA8wk0w7Kk/y9NsQ3nhq
         xTfbwJZUHsqWfxf+hzw/TvP3Pt0uudYoI7UYz2yoXt2ZXUXc1sYf+fGFuNxHFFfdzWr6
         krNsSN8kwi7q/X/z0AQSCi2yNX89sX7+i30XCu8q2covZniXpAT1pzl2T6vHIgLAwjJC
         UwAA==
X-Forwarded-Encrypted: i=1; AL+hErGaYztz7PUgJTrvSLZ0NlSgvoN7m/8ouzeWb9yscZTXQGLa6srjslUHGU1I2D0xGV2fpeOGAtnxuNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5ZkPq9aZBBl35nvviMFA85HDRyPMqee9sEs+yeEZ6u23Xfoji
	hPGVWydujfSvlHovryRLTQSa1vaSDwQoc4XfuQMK1640CpUBxbQWwli1
X-Gm-Gg: AZFdTZc5QYG3iWyAsqzHPM7GveWWvOpABGZPSEnzizx5FOy3OCEcwa/D6O3wClbit31
	fo/dCjh8r0WXdoqLn12/eBCQArpg+hadGWkNTEIV+5C1YG24nHUJ6LuXMOjsdHg2ZKAC1PRnjkp
	NCXKyMAZMDK2xtwyb0tFg42MzgY7zJl5KDUXD2NS/6kNvnhu8O+2QpLvl8z20cBkBz4bvy8s1t4
	lP5SRp+Mzuyg2v/uHuTKHSvOvKfNSgXz4s+ESJJvXAo2ynUBMuwV9oi3VuvOHbucyyHkz1kjPGy
	uMn5wSSabtLk4d1ptFvXeBn4EoAr3TKVCAymYVU+feqrv7lGiJ/YyLOYZfskNzQ/w9f44ZT/ubi
	HQ58LtyU5mWy7pAdTwkWl4rSBlMNEwMiTwGpTBP7E7zrVRYBnM73ky4RVp3K2OXNQgHATAs4tW0
	9RKSF8AvRSRnl1RDcojMAM8g5zKkd+gGf+Q4e2bP02Cr1a2Kr2Wcor0rUorWK9rSf+0NbUa51JT
	tSxyIuGSdiqVAgp34cAwwofyqPB1KozzsNo0eSpR33Z0eU2HWQfG+w0o+1/s3NFU+BHAAccxmPb
	VBbMnK7RPwx8e04TGUrgnT0PZGhx4RU=
X-Received: by 2002:a17:90b:4c50:b0:3ad:eb38:9778 with SMTP id 98e67ed59e1d1-3b5e06d58c2mr12542976a91.48.1796743333671;
        Tue, 08 Dec 2026 07:22:13 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:13 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 16/30] dmaengine: pch_dma: convert tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:33 -0800
Message-ID: <5b54600354d5358cbe3cfbcb0e26737eaab38916.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/pch_dma.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/pch_dma.c b/drivers/dma/pch_dma.c
index 88baf7ffec375..28d5e25d904ba 100644
--- a/drivers/dma/pch_dma.c
+++ b/drivers/dma/pch_dma.c
@@ -91,7 +91,6 @@ struct pch_dma_chan {
 	struct dma_chan		chan;
 	void __iomem *membase;
 	enum dma_transfer_direction dir;
-	struct tasklet_struct	tasklet;
 	unsigned long		err_status;
 
 	spinlock_t		lock;
@@ -660,9 +659,10 @@ static int pd_device_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
-static void pdc_tasklet(struct tasklet_struct *t)
+static void pdc_tasklet(struct dma_chan *c)
 {
-	struct pch_dma_chan *pd_chan = from_tasklet(pd_chan, t, tasklet);
+	struct pch_dma_chan *pd_chan = container_of(c, struct pch_dma_chan,
+						    chan);
 	unsigned long flags;
 
 	if (!pdc_is_idle(pd_chan)) {
@@ -702,7 +702,7 @@ static irqreturn_t pd_irq(int irq, void *devid)
 				if (sts0 & DMA_STATUS0_ERR(i))
 					set_bit(0, &pd_chan->err_status);
 
-				tasklet_schedule(&pd_chan->tasklet);
+				dmaengine_schedule_bh(&pd_chan->chan);
 				ret0 = IRQ_HANDLED;
 			}
 		} else {
@@ -710,7 +710,7 @@ static irqreturn_t pd_irq(int irq, void *devid)
 				if (sts2 & DMA_STATUS2_ERR(i))
 					set_bit(0, &pd_chan->err_status);
 
-				tasklet_schedule(&pd_chan->tasklet);
+				dmaengine_schedule_bh(&pd_chan->chan);
 				ret2 = IRQ_HANDLED;
 			}
 		}
@@ -872,7 +872,7 @@ static int pch_dma_probe(struct pci_dev *pdev,
 		INIT_LIST_HEAD(&pd_chan->queue);
 		INIT_LIST_HEAD(&pd_chan->free_list);
 
-		tasklet_setup(&pd_chan->tasklet, pdc_tasklet);
+		dmaengine_init_bh(&pd_chan->chan, pdc_tasklet);
 		list_add_tail(&pd_chan->chan.device_node, &pd->dma.channels);
 	}
 
@@ -925,7 +925,7 @@ static void pch_dma_remove(struct pci_dev *pdev)
 					 device_node) {
 			pd_chan = to_pd_chan(chan);
 
-			tasklet_kill(&pd_chan->tasklet);
+			dmaengine_kill_bh(&pd_chan->chan);
 		}
 
 		dma_pool_destroy(pd->pool);
-- 
2.43.0

