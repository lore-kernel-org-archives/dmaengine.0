Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743366;
	b=msGoC2d39Q7G2B63zDSW1+tmESCWzjZmAe72jcIJTjU89cyFaup0GaqHVGXGULLjwQUM
	 KaQc93IEP8ztQUTm64V59nHnm+5oUT+fiiWxQlgS85l1wkaLlrvGVD7OOUBEP16FuDnT/
	 u4Veefr9lp5gUcx19m1AXanYzXiRwprkMnjFrG55vEjREXLSyCn+Nx/x+3JMOFzubOTeB
	 Y8iJxanXfZFLTZdwfshwcgYDsavg6EG+R4YGIMb4D+L7x+PAopSWJkfC2ZrIScrLf5qLX
	 0TQsetbzJUoZWAkz9qCjHKVrDC3O5mMtoyv1dBhmGzeLD3kE59SYsZeuqAtikUvYKmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HoJOev8uThJlvuExCK9y5u/kekwRVrzpbUEEb7Kf9WA=;
	b=krkTP3M7uDd1SAxEZB0m6R/z2wo2iFhKOkdkN9sYBXD8lVljBk2QDelLgBsBPOa1f1zW
	 5Bzk/P/CN6VL82NbMtCJAngjs7rLRFK/afYpTYhTAJJgtjMS+Nb9FO7Um+BTotXjHzKOi
	 Xkk29WeYXZzVdQ4YuAzgidssP0cFPTt14X/JZqxxRfu5Q3AFmgq1DwLQjbjCHsvOv8OdL
	 xSfRYY7Cfjc40XYop7L8sOohIfN6WGspA4H1DQQH5lyvLEd7EhxLosRkcruHTscnDNs4Q
	 1aHtmPo8Sy67n4LxngMTbaFceJ9MhUOSuIzFtIBr4SLczxWZyjeShIxf5P6d8aRZPuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfFGBFSI;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4877D60A2613
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4877D60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfFGBFSI
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so633389a91.0
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743365; x=1797348165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HoJOev8uThJlvuExCK9y5u/kekwRVrzpbUEEb7Kf9WA=;
        b=jfFGBFSIPondp/UAQqg10q8A94si1PuRQpfc6JvN8EaYEARgDosae6u4iBWmGf8NrY
         G1NfMkX5FC1nDUbZTN/b+CDq8tOEpPP5w1PmfgjFfDeg/8eMqSsoTP5JZa2ElFpToxvU
         MgnyL4UrhnQ/GQqIUmsvsR0BgH0HOYlLgYrsaEpdOotXNJ4G5IvOb+oNzh/BnqTADwDq
         kBXo5el+2xPXlttiUCCt8NteWxLDXaCGAQdykuGke+Vpe3A6Jv6IrUI8UE2AfP1/SWzj
         JTgEsfPJlpdgWMMgcYGOH/1o79LngQGcFj1cgg3X8rwlbyBvmDqzwL9oNguYmWHtlZ/V
         ZUPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743366; x=1797348166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HoJOev8uThJlvuExCK9y5u/kekwRVrzpbUEEb7Kf9WA=;
        b=1V8YgbQR8idfWwFcM9JYz+3of8AEV3KOlHClA9NgL/18r3Tna8yEKU7ozuhT8ptqGS
         R3CYY/D9QKWO8MZfvPwXcP/s++C3cjZ9LJ5+oe1EjvYthuQOyDnMvwM8SxajABaHQv9+
         uQSYNv1Ap3zHv65AcyIKbW7JOKtndybCrmRq2Ms+oDTmBMDaLoyxnFwVu6E6aUVmfhW2
         cXYhqwV7vCIpjn6cOo9Y9s717MNjhXi8/172vERTrUMqxuqnBr6+ZNTb6u39AXfI7aBX
         L28664pzNRvsideBjF2bLvMnl2TyO7Fa9hlGuYNKKbsP1niSFxpuNasNfWgwiXg6QzCq
         j5pw==
X-Forwarded-Encrypted: i=1; AL+hErHAcwtg17UcPZnba1lfZcATPQELS0p0h/vUQkVHcOtE1mMHLwqMA1BXV3cuQGSIfAwmRsTBjqLulnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpKD6d39dNKXCMUbcMAXsqLrnQkG/0kD6S5er9EGCnvT5IwpW2
	qqbYfBIPAq0npGs97SgfKO3yHAaoyY07wY0uV5XjLrWXGLUHbbhb3qWS
X-Gm-Gg: AZFdTZe/yMsncTsXojPa9drCmdzAUhzrCi38uPFPR+f+G89ufWeYxqjM9qknwjv1BRN
	81AHPRkszzot35POO6upAxO87kOyxppwb3NIi+m2S0aKM/D3Fq8MWhmmwNUzNlwkKWnQHtPLhSb
	hCx8gZAiR+lUtu2z8xUcllpt3I5ayhLiONdT2QVQX/MheltfAG3TfSl0AEyLsWR0A6G5nAGFRDR
	pbVxpL+97zF+rVZ2SElpvf/1BtimgnnIRzC7p9BwZxHhLP9nCWPH8YqXyLCr8E76qILHiKavg50
	W9mntPVr8YCseSCoCc44NRJO0fBjwZQP1yyNZlKJHxJ/RV50ndduRkeriUtF9RLfCI1pp5kTp+j
	sLtrQ/TVBSOqkiwCH7lsec1v1BVCezYuxmkeoz3nf3WNATwVA030IJs9oZsFI3yf3MefaaAuX1W
	uCr1gGKJb4Lf66u4aycYF01Pa4zJAvdDoYi87TGmVxpBuXVMAe7Bbr4SooRZQ9MR5BW163ZA41C
	0M9tsyEvv5XyZT2PgDve7JMSRDSxrFt1Lj6ho7D/JUFstOc0gr1SZ/jGAkeB4+uJT3RfApXjCX4
	A78DL/Xu4IlbIXe8TcOM2p8OgvjPmkY=
X-Received: by 2002:a17:90b:2b4d:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b5e06ef022mr12572274a91.60.1796743365192;
        Tue, 08 Dec 2026 07:22:45 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:44 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 26/30] dmaengine: plx_dma: use channel BH helpers
Date: Tue,  8 Dec 2026 07:19:43 -0800
Message-ID: <d1e4dbf9f82b3455522d8bba07c89ad23184d18c.1796741956.git.allen.lkml@gmail.com>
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

Replace the device tasklet with the per-channel BH helper so completion
callbacks run via dmaengine_*_bh.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/plx_dma.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/plx_dma.c b/drivers/dma/plx_dma.c
index 409898e92c320..00187327e86af 100644
--- a/drivers/dma/plx_dma.c
+++ b/drivers/dma/plx_dma.c
@@ -105,7 +105,6 @@ struct plx_dma_dev {
 	struct dma_chan dma_chan;
 	struct pci_dev __rcu *pdev;
 	void __iomem *bar;
-	struct tasklet_struct desc_task;
 
 	spinlock_t ring_lock;
 	bool ring_active;
@@ -241,9 +240,10 @@ static void plx_dma_stop(struct plx_dma_dev *plxdev)
 	rcu_read_unlock();
 }
 
-static void plx_dma_desc_task(struct tasklet_struct *t)
+static void plx_dma_desc_task(struct dma_chan *chan)
 {
-	struct plx_dma_dev *plxdev = from_tasklet(plxdev, t, desc_task);
+	struct plx_dma_dev *plxdev = container_of(chan, struct plx_dma_dev,
+						  dma_chan);
 
 	plx_dma_process_desc(plxdev);
 }
@@ -366,7 +366,7 @@ static irqreturn_t plx_dma_isr(int irq, void *devid)
 		return IRQ_NONE;
 
 	if (status & PLX_REG_INTR_STATUS_DESC_DONE && plxdev->ring_active)
-		tasklet_schedule(&plxdev->desc_task);
+		dmaengine_schedule_bh(&plxdev->dma_chan);
 
 	writew(status, plxdev->bar + PLX_REG_INTR_STATUS);
 
@@ -471,7 +471,7 @@ static void plx_dma_free_chan_resources(struct dma_chan *chan)
 	if (irq > 0)
 		synchronize_irq(irq);
 
-	tasklet_kill(&plxdev->desc_task);
+	dmaengine_kill_bh(&plxdev->dma_chan);
 
 	plx_dma_abort_desc(plxdev);
 
@@ -505,7 +505,7 @@ static int plx_dma_create(struct pci_dev *pdev)
 		return -ENOMEM;
 
 	spin_lock_init(&plxdev->ring_lock);
-	tasklet_setup(&plxdev->desc_task, plx_dma_desc_task);
+	dmaengine_init_bh(&plxdev->dma_chan, plx_dma_desc_task);
 
 	RCU_INIT_POINTER(plxdev->pdev, pdev);
 	plxdev->bar = pcim_iomap_table(pdev)[0];
-- 
2.43.0

