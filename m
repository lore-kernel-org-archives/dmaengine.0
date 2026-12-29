Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556766;
	b=uTjAkuUdaHvTmY9f+nFycjOs+q7owpxofs4VTZ+jzucnQGp9M5o3ZuNNsMZyYG6AS48P
	 7j8vMMTdcH8Cuh9SARO2IUgyxv0m+A/5j25F7gGAkfYDnKqSjwWcvjpNgVl6S1P8nvsEj
	 omuZhWKyv+ii+nKXwCGJN+y26ecMtXaBBfR6kaRvz9GCU4eefGwnUwtf3iqPNQIRA/PMq
	 pajc9uZk7wX470E7YOCFA0uDxSoIeDYk+I++pGOCf0020M+WIQr+tEEQ8m63WOW2VieXf
	 g7qGHGVO0vlipCUHh8WRdNEVyPxhud9Laws2MMDKme3PEZg/ww834qMIVgCX/+/vTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zzwYdJ+5aOZFCkHKyDUfxWdOv0Zx97ajEirZ8mXQ/Mo=;
	b=P9xgYfgLLgwo+7WHzzej9mgambrPafBw60CFaQ8nr63VPz4lCn/J3v+z25p5omTRQm0B
	 aqF7sf8cwAokE6u2ZXifUp5A1zLLxTbhb1TWhlGIe1UWgnnX2oMSUT5asUjhoGx9q1D+s
	 HDh+aXdReOIEIimim4fy7bOJDS2Vh9Bgq/GuWwfjq/DKNZdko1fu9YsL4DWbm1FN71Nib
	 Wn9/qu/bEGV9nR6cnWQUoCzI3SznWpkUVxk5EevxtgAawGdwXGG7t81PAN7r7Q58uzQyK
	 buzmkVzDgFDjn7m52IjATQWY8hDiUWvzwYj1LZE7IIyZ6Q/rOa9Smj1owxHzqpEj9AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRXxQ2sw;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E059D606A335
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E059D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRXxQ2sw
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so3081746a91.0
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556765; x=1799161565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zzwYdJ+5aOZFCkHKyDUfxWdOv0Zx97ajEirZ8mXQ/Mo=;
        b=CRXxQ2swPZwAj9NYzBwqW0FtqqzzeB4FVx9oRlZwr0kOWdkNMEFRlF73XoD8qtX6zo
         AOGhV9V3klLQh9G4cuZ5QD2Cv5p+qzdXlCdYzxgIV9+cZpP+ma5SYarjkHo6JnS8tZ7/
         WgRKQF3GTmSywNSW0wtGEadnjRKYNT7mG/jYvRUsJY8OyeqklE+bRjPktPuvafiw3fGK
         DQkxjuegVjD/UU/KGMDFB1JfcExzGcPRgWqr76ASyx5LvY+J/im2jLaBWhw3d+2PJzf+
         r5uQE3lX+v/Ub7f9e3uD2+V8lTTxBdXaMPPT4jKjlye0ng+sOZvvhtU7iCibOcHyw7cR
         EISA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556765; x=1799161565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zzwYdJ+5aOZFCkHKyDUfxWdOv0Zx97ajEirZ8mXQ/Mo=;
        b=Af9/HQDxFRzJPRFLTn9qhAh1FO0ALH4YSY7AKo4Pvg/MT/+Bf2M0I2stEMc9MFxtpU
         4a4Wu8ar6wScNfi1bY+FanJY+Vs4ckInXvm7/WnBeKc5OJj8kWPFU2Dm6UecA4kZoc8/
         GwrG8CvDpkAlC/wbORadcki0V3ooUKYVs963T64/NQbOcksik5HSVvjZpmgnKYFst10K
         X7gmo4rs1Mp4zTLmBzKK6S8ivIxwCExsAaRh0nNDH34niEn/hNsaK9UOUyKY19VvuwTD
         XcBcVpvN7nGoE3HNcFAg6Nr4e/RzdkhoB6c2aSTjGeq/gLkQi211yp3EC3u5mCQpzsk2
         BJPA==
X-Forwarded-Encrypted: i=1; AL+hErGvde57Q3yTNQht199/u5BZygHfH5z+Nm3opEbYipsWwIm9Xax1tBoZ8Slf+TXserpHj4UeBE+II40=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYxmsoGJqkqiD5SlFOkT7poqfgjIfS+nArh273oIAxKNQYyt6d
	aoP27cWjZbDgvlTlB+XEEu/QRzqtsh+ZL5O9FpvbLh8BzQNH8yTClFVHmfu6YA==
X-Gm-Gg: AZFdTZchlbaA8b72gUpqRn8BiDW7hTHQTQG9vcPVwOZYX4usJ21f6Wun5KKupkyzdz0
	usw+9s/JxyHn2HFtpMxrhpG1qlPQgCS/3N1kNJ44te+MeNlDezktnnNWLrt0qB/lNGsseP/pn+e
	S8LB/xB6Qsg4smsUsnt7TnwFR4mzcbNjzVzyQ3r4/kFrDFzE5G+LrjwlbJAlJzj1zugK1z4XU7T
	gyUKtK7K+V0On55jaC2UdKG3biAIeiJP5WPeDsW6ccVgvvXuTvzGPJnQtep9wuz//EeYI5hvjZu
	GNkpgfThaQed+ppKX5DDJ8szCjjLZ+PBwQB7ZtcvRfDLSf/xy2QEh5Duxegc0T0xcdonqE5TpCO
	qh6HuoiZPCARZcUlqaJH/BhXDzDJK/ME3LNN1ZsK+QmaR1ArQTM/WAl2A4g6BBmuwLuYTWarAze
	EG5gtJ0OaneukXtu8zMzLBwb1AL2esmghRIjR08COT6u6YOcP0d7Pyov1i3IKbOn7SDWi4guf+B
	Q8clhFkC2EpGTu8YpKRmj80H2HSrKNhtR4gN10RtvB43eFx/pucMNTJTV2XQAIKcXNeAwh0ouZL
	D5ho03qxq+lWOC2Y/ABHhDjTy9kbTkHek4ZpgwMSzHXk7E//5Qg=
X-Received: by 2002:a17:90b:5282:b0:3bc:3119:e855 with SMTP id 98e67ed59e1d1-3bc3119e8b7mr9590916a91.18.1798556765156;
        Tue, 29 Dec 2026 07:06:05 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:04 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 16/29] dmaengine: pch_dma: convert tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:48 -0800
Message-ID: <77c36b70e93a6fcda476df770fc6703c7312fee8.1798555165.git.allen.lkml@gmail.com>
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

Acknowledge STS0 and STS2 before scheduling the channel BHs. A tasklet
scheduled while it was running on another CPU was queued on this one and
could not run before pd_irq() returned. A BH work item that is running
elsewhere is queued on that CPU instead and can run again right away,
start the next transfer and see it complete before the interrupt
handler writes back the status it read, which would clear the new
completion and stall the channel.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/pch_dma.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/pch_dma.c b/drivers/dma/pch_dma.c
index 88baf7ffec375..16e0276fdc93e 100644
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
@@ -685,6 +685,7 @@ static irqreturn_t pd_irq(int irq, void *devid)
 	struct pch_dma_chan *pd_chan;
 	u32 sts0;
 	u32 sts2;
+	u32 pending = 0;
 	int i;
 	int ret0 = IRQ_NONE;
 	int ret2 = IRQ_NONE;
@@ -702,7 +703,7 @@ static irqreturn_t pd_irq(int irq, void *devid)
 				if (sts0 & DMA_STATUS0_ERR(i))
 					set_bit(0, &pd_chan->err_status);
 
-				tasklet_schedule(&pd_chan->tasklet);
+				pending |= BIT(i);
 				ret0 = IRQ_HANDLED;
 			}
 		} else {
@@ -710,7 +711,7 @@ static irqreturn_t pd_irq(int irq, void *devid)
 				if (sts2 & DMA_STATUS2_ERR(i))
 					set_bit(0, &pd_chan->err_status);
 
-				tasklet_schedule(&pd_chan->tasklet);
+				pending |= BIT(i);
 				ret2 = IRQ_HANDLED;
 			}
 		}
@@ -722,6 +723,17 @@ static irqreturn_t pd_irq(int irq, void *devid)
 	if (ret2)
 		dma_writel(pd, STS2, sts2);
 
+	/*
+	 * Schedule the channel BHs only after the status bits they handle
+	 * are cleared: a BH that is already running on another CPU runs
+	 * again there as soon as it is queued, and could start the next
+	 * transfer and see it complete before the stale status is written
+	 * back above.
+	 */
+	for (i = 0; i < pd->dma.chancnt; i++)
+		if (pending & BIT(i))
+			dmaengine_schedule_bh(&pd->channels[i].chan);
+
 	return ret0 | ret2;
 }
 
@@ -872,7 +884,7 @@ static int pch_dma_probe(struct pci_dev *pdev,
 		INIT_LIST_HEAD(&pd_chan->queue);
 		INIT_LIST_HEAD(&pd_chan->free_list);
 
-		tasklet_setup(&pd_chan->tasklet, pdc_tasklet);
+		dmaengine_init_bh(&pd_chan->chan, pdc_tasklet);
 		list_add_tail(&pd_chan->chan.device_node, &pd->dma.channels);
 	}
 
@@ -925,7 +937,7 @@ static void pch_dma_remove(struct pci_dev *pdev)
 					 device_node) {
 			pd_chan = to_pd_chan(chan);
 
-			tasklet_kill(&pd_chan->tasklet);
+			dmaengine_kill_bh(&pd_chan->chan);
 		}
 
 		dma_pool_destroy(pd->pool);
-- 
2.43.0

