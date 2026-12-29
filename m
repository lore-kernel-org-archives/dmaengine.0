Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556805;
	b=cJ4V41G6ea7/bx+Vzw7OOJbWult6TyZYxpTKEACAlpUMLSt+1kCW0eyI+aXTe1SUesbW
	 fZIaipl7l2uXtVljBmUXDqLjqwJdSVjy3CXOeJC5hbfHZ3tVRwOs6M9xY0nbzMnDzrs/7
	 7IbJuE3v60AQbwhLV9xu/l3iqYa3bMqTUiiAzK3LGmodkCH4xgC92fdOcI3Etkbpmr3v1
	 3XytE/jRf8Hz0gbhW4JoeiRIzOWXk3LL03+jam1VS18wE6XWyAn2k43euQZtL1b/PrqoT
	 GTHv4vpKL9wV65ooQH/l2wjeb2bc/IH1xwVQ4VuAtTnDVzHjnX3gRJxhsbF7H5VoK6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gMONfY3Tu/Xk1MWtUPLZtu6sqwAd6rFhMvNEIn1eHcA=;
	b=GrygGjPy1/IKHjjYkGkbjXrgy4Ii046RnlHEw9K3JaOQnbZC7mHo7y42nZVVjOSU/fth
	 9Z92lr4+ORA4ps0FnLhqwYsEBb6Koiwg2ops2EpZzEE0w2ECsxNsJ3K6RIVcweeLg1TzP
	 Ig/ol+qKsyQZoemuMsYHILjQFWe5YDp69MGoKz6XE1c+rDTVw1wN9X5VkyLf/0YKggXAy
	 rtTO63bFoUPvC5i50xMFT9ptgQQNLoL39B3eV5s6pKqArf6ObHujQv58PSLUJIcwV/bNQ
	 AQkxzObJKcWEGs0M5PQ0o7XujHU4oZbuBnKbZNkfW+JQk6dz88jO8lwcv0tzj3ipvbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0ndT4Re;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C442606A683
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C442606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0ndT4Re
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so2207548a91.2
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556804; x=1799161604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gMONfY3Tu/Xk1MWtUPLZtu6sqwAd6rFhMvNEIn1eHcA=;
        b=b0ndT4Re6RryDWWQg05Zx21mMFIuCj+LeL0b4SsLTGSHknnelq/G7qqfSze9IuHQGS
         Tiz7eV16XfcYHQE7ES9sT5Zkz5jYLllqUFh2r4a8v1dEEufHxxEPgX4bAUi24xRh6EmD
         iXvtsmi6G1ZaVtFDluvh42K8CgmG/y0Gb738mZ4iXHXJgmNavIDnHpS/BlVqZAJw2cdf
         x+8entWuT4oBal3Pw2rrAKVOfPOvKwVLe6sq7Ejaxy0yOrYn9q2dIriUT1Veh1dy3Idu
         jw0ZjmnIjxy4uCStwC0z4p2+P9zMxyUFZtJv7IL2lVaSFC70/zoIAfKUpTNSkiEfRIoC
         RDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556804; x=1799161604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gMONfY3Tu/Xk1MWtUPLZtu6sqwAd6rFhMvNEIn1eHcA=;
        b=hPbC/fT9/TuGl49WjO7n+y014wxfh4I+/GF2wsMjsXUQZ4VPx5NllPoFDEPMTe/Sn0
         L7np8HU4sIS97e2UO8zgszLGe9pFpoQ/sMRz79pgQhd2AJy6se0DgD/z2BCRcLplMhLG
         H8xZ0gAOTn1uOt5JSfJb1i0PGi6p6XgqT2ecwmtikS4plGhhvIir9xGdkfFIg2oqWKXs
         m3MkeViCE1q+QpEEwgqXLgLnAdFSKeRLFB5MS2Kie0Bky63EwEA1FPECwsCFCDbLM3W/
         HoJlrvloHe1SLcUX7is05Q+LIC3Q1nlAFurfjCKMufqzoruZ6wJjMSP0cj3KjuUDQQpd
         x3Dg==
X-Forwarded-Encrypted: i=1; AL+hErFNPzS7vPBMYDyNJ0JaGVq7s8EgeThTdc3ks5MBFPjRcypDHEXQaRdVaQlAeCebhsnDemQr3q4pJv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY3KoHBVBN+oJzophsxWmIGdbP4E/E4tPcqau48/5d+Vm4e85A
	i+GnNuOSYHBtaR6W2IBCj2Csbqs4jWRrhAbrhX27BurldIJVyngoz0t379J/tQ==
X-Gm-Gg: AZFdTZe+6FKeDVJhB0Sj6iz3XR7ZsBiyyaieaFsq2C/5sCy5PrlQ/BDxwyXpSImz0Ad
	y59aHLIqoPWbrelEEJCTdH1qs/3buLvNoxKm0xgx2mu/f48taYrmKfOJrBUI/sAkE9kPAUx/R1J
	qrRaN0RolNoH+OPacrte5UpF+F9fpibYsDrNeCmkU4dDVooWFq1/AEx0O1Ob5WQxS+JtGmSpZAM
	tZ94vyvRfzKc8PTfomwally3zs9U21BmuF29/C4VmmIbg7q/DW3kv0EVH3+5shUsTPoBUUpT9g4
	T5onkmZWEuk+qFCXWm5l3n+VNB1FvHWjPJ1lP3AkeYfqCXt1y7+w6QrYMOudtDLENUjCIwzZ5ZT
	/2BEWfaf1sgV1KbWvushxJf3+LU54BmCKGMY6GQpGmUhQkD5/AUW/NzpE5wqgySCaKYALhwB1u/
	bPAOvIrS+Hu0oYOAeUMC9s9XpbDeAHhaa5NOizX/7ykAfXO707RqqdBGap/pfqXtApeCc/OHgmU
	NsZxvlJ9KbuZIpuChqHbFuVRNqJY+r4hBR9uHwE5hYCnucJaPX2i0I030+N1G9vpQcPk+ZDkwt9
	rjzPzA7MGKmDBhubuGM68EI3amkXeURG3ut7sy2PBpIVRT1jtjU=
X-Received: by 2002:a17:90b:4d83:b0:3bb:9f90:6096 with SMTP id 98e67ed59e1d1-3bbbaea0c98mr17211187a91.4.1798556803993;
        Tue, 29 Dec 2026 07:06:43 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:43 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Logan Gunthorpe <logang@deltatee.com>,
	Kelvin Cao <kelvin.cao@microchip.com>,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 29/29] dmaengine: switchtec: use channel BH helpers
Date: Tue, 29 Dec 2026 07:04:01 -0800
Message-ID: <83246b0b83abb57d8c788b1040b1a55c6b322273.1798555165.git.allen.lkml@gmail.com>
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

Replace the per-channel descriptor completion tasklet with the shared
dmaengine BH helpers. Client callbacks remain in softirq context while
using the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/switchtec_dma.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index 1af938bb40b3c..06efe3090456e 100644
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -133,8 +133,6 @@ struct switchtec_dma_chan {
 	/* Serialize hardware control register access */
 	spinlock_t hw_ctrl_lock;
 
-	struct tasklet_struct desc_task;
-
 	/* Serialize descriptor preparation */
 	spinlock_t submit_lock;
 	bool ring_active;
@@ -584,6 +582,7 @@ static void switchtec_dma_synchronize(struct dma_chan *chan)
 
 	int rc;
 
+	dmaengine_kill_bh(chan);
 	switchtec_dma_abort_desc(swdma_chan, 1);
 
 	rc = enable_channel(swdma_chan);
@@ -820,9 +819,10 @@ static int switchtec_dma_resume(struct dma_chan *chan)
 	return ret;
 }
 
-static void switchtec_dma_desc_task(unsigned long data)
+static void switchtec_dma_desc_task(struct dma_chan *chan)
 {
-	struct switchtec_dma_chan *swdma_chan = (void *)data;
+	struct switchtec_dma_chan *swdma_chan =
+		container_of(chan, struct switchtec_dma_chan, dma_chan);
 
 	switchtec_dma_cleanup_completed(swdma_chan);
 }
@@ -832,7 +832,7 @@ static irqreturn_t switchtec_dma_isr(int irq, void *chan)
 	struct switchtec_dma_chan *swdma_chan = chan;
 
 	if (swdma_chan->comp_ring_active)
-		tasklet_schedule(&swdma_chan->desc_task);
+		dmaengine_schedule_bh(&swdma_chan->dma_chan);
 
 	return IRQ_HANDLED;
 }
@@ -1060,6 +1060,7 @@ static void switchtec_dma_free_chan_resources(struct dma_chan *chan)
 	spin_unlock_bh(&swdma_chan->complete_lock);
 
 	switchtec_dma_chan_stop(swdma_chan);
+	dmaengine_kill_bh(chan);
 	switchtec_dma_abort_desc(swdma_chan, 0);
 	switchtec_dma_free_desc(swdma_chan);
 
@@ -1086,8 +1087,6 @@ static int switchtec_dma_chan_init(struct switchtec_dma_dev *swdma_dev,
 	spin_lock_init(&swdma_chan->hw_ctrl_lock);
 	spin_lock_init(&swdma_chan->submit_lock);
 	spin_lock_init(&swdma_chan->complete_lock);
-	tasklet_init(&swdma_chan->desc_task, switchtec_dma_desc_task,
-		     (unsigned long)swdma_chan);
 
 	swdma_chan->mmio_chan_fw =
 		swdma_dev->bar + SWITCHTEC_DMAC_CHAN_CFG_STS_OFFSET +
@@ -1135,6 +1134,7 @@ static int switchtec_dma_chan_init(struct switchtec_dma_dev *swdma_dev,
 	chan = &swdma_chan->dma_chan;
 	chan->device = dma;
 	dma_cookie_init(chan);
+	dmaengine_init_bh(chan, switchtec_dma_desc_task);
 
 	list_add_tail(&chan->device_node, &dma->channels);
 
@@ -1157,7 +1157,7 @@ static int switchtec_dma_chan_free(struct pci_dev *pdev,
 	spin_unlock_bh(&swdma_chan->complete_lock);
 
 	pci_free_irq(pdev, swdma_chan->irq, swdma_chan);
-	tasklet_kill(&swdma_chan->desc_task);
+	dmaengine_kill_bh(&swdma_chan->dma_chan);
 
 	switchtec_dma_chan_stop(swdma_chan);
 
-- 
2.43.0

