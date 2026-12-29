Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556797;
	b=oipQdg/IxxKYximU008ed4pUJ9iyij4m+VV1fgxssq3s7764jkzucd8d1ps5IKai9vL+
	 rm/pVswpgEpVnDXMf2imre8+oudjwdr8C6t+AWPaOKmHU70xe37fxvSjIjQr8dbly5m+K
	 NMNqXRYBHCjBG5uU7wSIpWtNUmh52nbC9OjNAPVaGM+en0yYy8QkYa7XL7NjyqI1HyToV
	 DK9qBh+Agitg2GIUVdOVCjzFIHvvENvg75vuLM8l10kDJVVDeXIftCS2ZaF18M8sYurHf
	 /Mz00+znjcrAyY1MdOxroBoxH7QiigFybS4VSxlvTILgZiwY9XSIdfSkg5XmYCf+EHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lNX1et0YEokZ60YNsTzXIbf68YEM/Ca6bDbsL/8tkRs=;
	b=tCL4/Z0ekuVpHYCd0iwiLBVHFR2j/QEfxWKFjhFyfzsQQ7wr6OSrTFUb8xrXsAEu3Iru
	 7cxu1WI2nt1f91lHBmdo9WLB/jR8/nUuBWwn4k9e7SkWdXrLfAKqplPJTpdFq2Sh/Ekfc
	 dAnSmkGyzxzZNjSXaWbZyi8pObC15OjSdM3chGh7blK0eT7WX1NcdJ/dP0s6PXH2ojd4h
	 /rsI0QgX6POt3VC2trD0yprlaMWNe7xvYycH/YpYWAdLPFb0l+Q2q4hs0bhDn2+JGXMmx
	 d0Eh+YcCvmN/+oyslK06cw6A16DpUGBIN81BMrku6Ly7It3z3f5ypdPt7uOf/lW7xvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XalUg2hu;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269E2606A691
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269E2606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XalUg2hu
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce4b5e2cbadso28299a12.1
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556796; x=1799161596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNX1et0YEokZ60YNsTzXIbf68YEM/Ca6bDbsL/8tkRs=;
        b=XalUg2huaz8K0zcGymmm7EY1qOp5DLeRlSaSf4+BAwDloljHgCFA2pR7RX2ymaMvcg
         /+iV8/MMOkoxHL0WiifMsOYRIou16t4RO7RHEYIeM/kZ/qmiOWHB3nM3SqC17zlRGWvI
         84f1uz2ohFBdF22+4EqSyEBYIDhmf+GpOAn3Ngn970JumgC/PsQmu8aTErCBVI3Iro2X
         ilFAqHElNP1z7fxQvc09UvbsNpSbZuRLcPiLJQ1jimYlzup3Rr3+f//zOyX5hnn56wne
         FEk++ZcsKaZ13oqWyKZVw1Ek0Ixffyq/fnDiTylA8wu+68zvEFpWIv7/bOecZXMqdFSe
         uGOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556796; x=1799161596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lNX1et0YEokZ60YNsTzXIbf68YEM/Ca6bDbsL/8tkRs=;
        b=w3wByB1k3SPeGwkc/vW66cuEW094+Ng8DDlMA0NpU1Sbep9Zxnv93ZthPmtz3yb92l
         6zREsuqhFdxs0UnNiYzu2GaYe896gPfCaotNWX+NfoyuQB0ghdiev1xJbv25IGjCY+we
         SumKLasqrr1pAtR8bANUpQHjOYk20wHnWVvdNnVpsVlUN5mrq74A75bsC3USXCWlPRMr
         JVCK2eOtGtattCsSKCIIuyoD2nH49RZXoOXlYoEiQPh7zSKAGyHFpJWTjvaxTiV2/3Wt
         zgMOSFZeUJoyFrMui+AKiy2FT3umD3Q/iF2v439awbx6P+1Lsu6/ze5u7JHLcU7k2Xjh
         mLfQ==
X-Forwarded-Encrypted: i=1; AL+hErFIxWSJjKE/zhlh3hFfbxY+ewzmDDpReNIYs/cRkGklJ1D3L6+NB+gomcwJ+a7if0X5nPPhmAEQYpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcS6YZ4H4GrznC7TIUxeAi8KkNqUfIOHJhs9C51f0tIuZA+v7S
	oBzzHzcQJaJPEuL/VFHqSu1RlHQ1eWV07AEB93FPGZqFTJReOWRXffV7
X-Gm-Gg: AZFdTZeZBDjOETiB28KVMUwNJliJ8s22P92YkG09VN/gvJm7d6XD08/2rVsQGDMGjGX
	9qVuM6GJdejz9/X/DgUMousV/K53Ym/peu89MWIGIdXtwj06u6DZZMw1KPYggCfQetePg/1gW5P
	Tf7jDiBfjHtu6iRXa6o8wZahs2HBAmPxW919Y9HHzGZ7P3ZlbFCmOijVzxWOEcJm5LDRJzB6SqN
	elUJcshauSKa/ae4gakP9Yg8L7Rga9ege9/kWFwF5WnC29lBx3LuszV1WDNlTeqegsZ91k7jSel
	7Nmlq7OhSYWKUHs/MlGNInWbqGuamguE7DuMe1GB8+eviI2uW6MYoaJHs0/oxbgeHJfusTrU6TT
	Bgs6X+84KYjh+FLy0RM8VsAjUd2+i1yYw8lUeHdW3LWd8/a4bfQJ+Oy6dNN6GMtMYZY4CITaCkB
	CZL7/QHByBSMjl99ZOFyLwPg7b1FcJyDHAP+gWLRsLquwO0IU3u6d5NYmHMdrNhgp/1TL4pn3l5
	LnAurXI5T16C+OLgHT7ty+B90T0dc0QWsj1KVeTkrY5GZpCMl0Yl1xwkn744QjO7ZSBDPB3OmZO
	5LCaZBzy7wEyfpkjxvz/4ApxzFjJ0QKht6QTCf+UO6Bv7cwZrGw=
X-Received: by 2002:a17:90b:3c0f:b0:3b5:81bd:3050 with SMTP id 98e67ed59e1d1-3bbbb8db112mr15843486a91.47.1798556796443;
        Tue, 29 Dec 2026 07:06:36 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:36 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 26/29] dmaengine: plx_dma: use channel BH helpers
Date: Tue, 29 Dec 2026 07:03:58 -0800
Message-ID: <46c3d3b646a4cc3e36d9614287d1842ccdb4ddb1.1798555165.git.allen.lkml@gmail.com>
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

Replace the device tasklet with the per-channel BH helper so completion
callbacks run via dmaengine_*_bh.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/plx_dma.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/plx_dma.c b/drivers/dma/plx_dma.c
index 09dc44dc8f61a..138e6ec2aaed4 100644
--- a/drivers/dma/plx_dma.c
+++ b/drivers/dma/plx_dma.c
@@ -106,7 +106,6 @@ struct plx_dma_dev {
 	struct pci_dev __rcu *pdev;
 	int irq;
 	void __iomem *bar;
-	struct tasklet_struct desc_task;
 
 	/* serializes descriptor completion and callback invocation */
 	spinlock_t complete_lock;
@@ -271,9 +270,9 @@ static void plx_dma_stop(struct plx_dma_dev *plxdev)
 	rcu_read_unlock();
 }
 
-static void plx_dma_desc_task(struct tasklet_struct *t)
+static void plx_dma_desc_task(struct dma_chan *chan)
 {
-	struct plx_dma_dev *plxdev = from_tasklet(plxdev, t, desc_task);
+	struct plx_dma_dev *plxdev = chan_to_plx_dma_dev(chan);
 
 	plx_dma_process_desc(plxdev);
 }
@@ -404,7 +403,7 @@ static irqreturn_t plx_dma_isr(int irq, void *devid)
 		return IRQ_NONE;
 
 	if (status & PLX_REG_INTR_STATUS_DESC_DONE && plxdev->ring_active)
-		tasklet_schedule(&plxdev->desc_task);
+		dmaengine_schedule_bh(&plxdev->dma_chan);
 
 	writew(status, plxdev->bar + PLX_REG_INTR_STATUS);
 
@@ -516,7 +515,7 @@ static void plx_dma_free_chan_resources(struct dma_chan *chan)
 	if (irq > 0)
 		synchronize_irq(irq);
 
-	tasklet_kill(&plxdev->desc_task);
+	dmaengine_kill_bh(&plxdev->dma_chan);
 
 	plx_dma_abort_desc(plxdev);
 
@@ -548,7 +547,7 @@ static int plx_dma_create(struct pci_dev *pdev)
 
 	spin_lock_init(&plxdev->complete_lock);
 	spin_lock_init(&plxdev->ring_lock);
-	tasklet_setup(&plxdev->desc_task, plx_dma_desc_task);
+	dmaengine_init_bh(&plxdev->dma_chan, plx_dma_desc_task);
 
 	RCU_INIT_POINTER(plxdev->pdev, pdev);
 	plxdev->bar = pcim_iomap_table(pdev)[0];
-- 
2.43.0

