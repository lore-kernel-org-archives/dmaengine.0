Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743299;
	b=tvKCqjI+D25Ht7FGpJQN/mJP2VajJ+jC1rEEuJhShwKd45rN2Oxz05WFpUL6WcKMd1nd
	 XaPunbwaqSTxEKaa15U+g0HGse3//RmLsYFh72au3ZCQKuWfAsIx46m1EcLFdtDHmRQ7u
	 qsy4Xmhqd+d3+2LNiW0T4TXruYZ7Cg7XGtDmSSLFwRXOpxCR6hLafu5o7qT4K8ftaM7Ra
	 3yFxlj1eIacS6MLEiO6ZSyl6GQL6tm2GrGDswlSLPVz1VMJv+F0FzO8u+LCZe6xxD4B2D
	 fA0f/rHY9vLLiJhPy1mSW8ZsHoeHm1TZFVw1lIqKpa+Z5K9us/YmiqsQoUspT97z7yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SArbwS8Zn5oDKh44003LHbGMffAJYbncHQJiDJOuMXc=;
	b=tUA0BdM0ge0pYB+GkOM8tZ9D9Ng/wShPIZ0cIx62qadQMdCaPBIm2sZPNvjhFmgQ5O4Z
	 Z2tcKKxn20HildaAgYoW77Q5HLNUdtqclVhE4JDzuMIXpmfIW523Gy+gM10HZRLEs9iqa
	 Kl6kVDQYB2mRjC8c9CVRXpuY37zdFYClRf1WoNbgb29Hi6eRwD4SxOzKTMSI5vjmLDKW7
	 WD0CURDmYLZD6nrsEu+r8Pi8NZ/rjvkUrFA36gonRQlgXlU9CRU2eCCIxce8SqBrRQdvL
	 j37fIzoY8iFA2qBGbCzThuAosSLWSu7JVpvmtnK3UOe1NbrswTerP5BRAUl7QMRVefA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIVWWt0g;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80027606A334
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80027606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIVWWt0g
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so2853351a91.2
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743299; x=1797348099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SArbwS8Zn5oDKh44003LHbGMffAJYbncHQJiDJOuMXc=;
        b=AIVWWt0gCxloMO1oU3MCzmicWRHTg8h+PvUnPaT8mR4zLaiXTdApk55DPjduOjX9bs
         +O8cku/AQe8uOjF103JI1QNxRqnRxseygmQvl9plLG4AaZCsnLKsrlBktBxkgssGPpKq
         bsFGYit7P+rphBWXsAvnBsKJ4nPrQT75MErAKeAF7SskgdjeqisNIlT1HlKT6PJSfjKB
         zuW0ThsD/kx3+ztEzdzwtDhbrHbjb6b6483dZY0aEhsSUCIDBRjkdMzIiOWA93JPgwXD
         Q/jV7gM8nSCrLlu2rIpgkjf4Vym2ISNo18Q4uok4wuMYDA4b9VWRaq9bByNmRy63wHcN
         N94Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743299; x=1797348099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SArbwS8Zn5oDKh44003LHbGMffAJYbncHQJiDJOuMXc=;
        b=S4pwuoZMCnVGJj+qbK9eQU/+b42K10ZDi3P8bqhtQRKV+qquP9yOFXD02O4NgcNXAA
         T4X5o3fS7lPwjnPjzes1cWw6N2ijPOLQKwiZinI7JUQkfTDqTOfcvtDyHKZIpjfBb39q
         QvgCYnmshC4uRsID5pdqPFLSI9rDZgISpKqhkPlYWk2o796vyxANaWOtKBjcdJrmvcnK
         UjYbrmcOw0R1cLyOs78yesfx9glPiHspSr0TvfR3c5h6bhzrJ9wPBjPdzFcqKHIDzxTa
         yaNUapC3Hz000Vvx/QdJwHl8FwPulTYqVqWVLY7Wevlz3HcX3wq2loKLRRnhYZ+zBaXI
         KaXg==
X-Forwarded-Encrypted: i=1; AL+hErFm2KKUg1k7g0j1T5WCoB/4a+X3mAHievEY06sjb14usWzLwZrkJFi7qKPwWyMF5A9s0G+2YcdM55k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqadqHAS4lzBc7ZSo8/fO3YMUeg1JAJUL5JwukgbgWZKc/XicN
	R9lTx3jJYdsrb9DDfTELIS59z6eBl6SoeHcAXP0GfAg50RKX/u1Ebl0R
X-Gm-Gg: AZFdTZe2LYYFwxeBcwg609HZU4mBswgphHd/0P5Fte6U61wq3I/fyykmFcgIQ+gENkL
	Y1MCLoD4sd5JRDvpddMgu1qqKo95DQe2/Q5LM26B2AmRneWF9duZKFUAaiOmoVgOqMk3t7Ja1Sa
	cxnQznhetT6OwxNAfqbFOv2yFvKCga+h3nB3Tv1D0hBte94Mp/SaM6zwAHJZcmmxWi9dhn34z3i
	Q7/L3LcrlW14IpnZHCFJ2RBkwwj4Vt7C7q/GLxZ9a7BYil4owItCeZyNrMWYOtbyUICiU24EEtT
	RAJ64GePxxSPGmZhiHFhdGJTWCLVDIwpjLFP7JLeGm/4hMJQY/htbpnTVhvXPTUBhBTztCRC45X
	WuYGL+OOpXarRk85qpxxRmHCLpTwoSmks2ftWXGzWNZiLlapFyq+qrKLI0xVYUC+8PySXzIhqRm
	hTvH+8IjcoVjeyuu+KBHFEvgJFFUv98fieRHCgJS8V6gfhN4BkuZJvd1AMG4KXOlq7JJD+tKzNG
	EiONaj+XBHtSjIrxJ80WBDRMm/3AOPM5SawLTesCb+TZIpI4vxbybo6tfdBYVR5BrHK4O3a+xrG
	POMevILqhIct2hVTfizxPb0p9+DeEw8=
X-Received: by 2002:a17:90b:1652:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b5e05531d2mr13464832a91.6.1796743297850;
        Tue, 08 Dec 2026 07:21:37 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:37 -0800 (PST)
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
Subject: [PATCH v5 05/30] dmaengine: at_xdmac: move irq bottom half to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:22 -0800
Message-ID: <4470920b923f3379ac1e2aa64107dfeea713ec6f.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/at_xdmac.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/at_xdmac.c b/drivers/dma/at_xdmac.c
index d40a8b40dddc3..bc36d98df2e86 100644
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

