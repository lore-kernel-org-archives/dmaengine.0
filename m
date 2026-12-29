Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556802;
	b=ZQECGfGqfN1CvdVfTjxLmtgVZLUdLt9FueuiHNizHeVgfGJkU8xfzialf5JnLidWMvFc
	 1ae+pq/VBMdw6XavOplbL49TJYB+PfpxfMQscIqyPjWMrPjt2xMlOBw1V4JVmlQx1GoZr
	 kxXoimyPhcoJoD48vN5Ci85uSJLBWBkyhRAbmwXOCFZeS9dpNkaFeIHs1eLasHWcJ3hQg
	 ekTdUpo9RsHNn0W0M/RJ9Q9nUPUJ8I7VWAAHQYfvhSh+2xZ8y9MysKC1gW5Xbtbn59FI3
	 NtWwXn6cbK4fmn9TTvapUKkWiYCdsrie6Uu7VR0DapwQxe0uQ4qO6MecJJLOxTSSmtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XQZTzGKQIAyzv54L0eJsZH1lDA/9emJrLepjr51qiSg=;
	b=xF+bjmYVu0EUQlXaC77J3/ifUZpj4dGygKnKoMLh2sy1SL1IwkHTgyVM/Ikoz2B7OC3b
	 RukhOfOv5g6scWaTV1IyAZB5SPECnCvc5tAtvQtmkFNeBB9OzfTQpMvk2sb03GKDYMj9F
	 9JRxB2/51DWBAk4fSGx3gdD65xCEDB0AC7YofUA5CEet7NbwfWgoRp5vMb1CJbljo/GhR
	 QclQKUCUTrlA5X8XRPzKXDXYjcE2kWbKvT7CYsv2k+/PbyO8CjHFJjEoWV9BW9DMGQZBF
	 O7ZVrdWs4dB0dcgMjLeoP9DbJ3GoHp0E2Avy1hACc5Y+Z+C2Xgb5M6KQbp3Atu1QT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ht3gqVW6;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68475606A68C
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68475606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ht3gqVW6
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f29820c39fso1799431b3a.0
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556802; x=1799161602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XQZTzGKQIAyzv54L0eJsZH1lDA/9emJrLepjr51qiSg=;
        b=Ht3gqVW6G0Nf8Z+XBJ1Uo19NjpcU7K+QsYY/m+f6seYaIRhCWvI103eXd5Mh4xBong
         uOkyJIepHL9XPmChEI2fe3jI8VssxVN1A4nwQ5Pl7Nb11q9rglSTNDxXU27CK7XnSetr
         A03gsK19SW370LOxh6mjt3FCKsixfNtwNL2Et5/cDv2imtSGsGq0x0fBferUZD8dWwdD
         pM8KZD6gLYky2CfacTnxYMd8xF7clYPoJT3o3uXUqEccjmcINZ69t4MJ6pnCdEvwlKVm
         Xue5Oy9r3S4h+OcWpcai+8LeE13FWvqJC5D2FJj6dQV4h6zG0nwEp/ehJg+Pz36mLuZV
         v9tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556802; x=1799161602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XQZTzGKQIAyzv54L0eJsZH1lDA/9emJrLepjr51qiSg=;
        b=ORhvdGsgKDBQWLbJedB/1A7g1e9i0ARoNoYDlewLrH0+DIUjvpOa/O7ddAi/wrAwE4
         EuhSnaBPGbg0TDRtrrNOlNXOz/tf1mC8Sg4k1epUNraLibfXIMJNBhkdBD+tAjycb2T4
         vNSxCwa1xphd02JXuUB3tSJT30mDTL7ALAk86/3pVdLOgu+jXur4w4b6ck5YpkCNoBNR
         N9LZAcHWSOZtfn3FANzxaKYJV8Udh4vnUA6usjM7CvXYmUzyBS91L95qOMR+DbNcXs29
         JPZuaLshpTLA/pau3ocip04x7bPnGUBI/wKBFYnXypzP66cflR/mcSrQFTZVommMYEzy
         l1NQ==
X-Forwarded-Encrypted: i=1; AL+hErHxy/Y6R9O8bxXaga3ieI2mf712ZIsx5fvaaQxJTAg/HNLgpZR7NrIuMOSMw86rp6n6xwXnC/PyALQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA2WTzrPTPr4aiHc3EBEryJGns8haL2lLtcvB3Axpf7efinJVm
	3brguNuYoNM53tv1ca7giflpJb95bZbIzQol4wdsDeNDhTt0tMygisIb
X-Gm-Gg: AZFdTZdNZr9NTgml8UIrFpQu+rmHdOzmWQ/tnBjhsDqYIfZ8zbptM5WeH3cuExSE/mg
	/LJb3EHJhdvCYgtAz05IvvKmSerdCwl5Tm9z4CNscKpEb4vsawp6qiek0kB4DvF03KMYlI29tXs
	6VYm8tFjXL93DWadc+jsxArPVjw48c1MSllStz9ZBbPQJYalXJDKxlbZTo3fJ1U4LZEr+AXPOub
	GFTQwwzOElH6p9rkv2jTf9PlQiIM7Q+29OBvZ1bMrQ25iH3nHdZaLun900vE7hc13kp1VespzG3
	YfaUpyGsett9FmirsUkH408lc0CWlJlijUFj0QFZiuiKNHVwd0ItuhdGWMwx15zVHxGKKtRFNNe
	GmZpbvjYTI6HcbvXL8kGR/4SMGsKeh/RC/UsKe+BhyMu8EK0Q2qt9SFIcyKHpMv+qNAeNHNYNMw
	L3r7hHNRC4tp6ACGGtuPt30X8RJRuesPkXzX/z90aga8aI0OUvOVSw4ykmoE+a2pYHaYY2qWbJ0
	CmDgrIBjK/78fzS08vZT+yNAWK6hEktUq7w10C7HlCVuYRSY0SPRcHAET+bx2mKDA5bF+piSdQl
	AfK3OVDK3KYuWkJPk8I4QJ3Qxde0SEAK9tDApsBaA+FflsK/ms8=
X-Received: by 2002:a17:90b:3f8d:b0:3bb:fd77:b9ed with SMTP id 98e67ed59e1d1-3bbfd77bd97mr14312834a91.0.1798556801730;
        Tue, 29 Dec 2026 07:06:41 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:41 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	Stefan Roese <sr@denx.de>,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 28/29] dmaengine: altera-msgdma: use channel BH helpers
Date: Tue, 29 Dec 2026 07:04:00 -0800
Message-ID: <77a95563d3d85d8fa8e23f9a182185a74eb5c6b6.1798555165.git.allen.lkml@gmail.com>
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
handling runs via dmaengine_*_bh.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>
---
 drivers/dma/altera-msgdma.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/altera-msgdma.c b/drivers/dma/altera-msgdma.c
index 412f4bce1d4aa..c3194291942bc 100644
--- a/drivers/dma/altera-msgdma.c
+++ b/drivers/dma/altera-msgdma.c
@@ -170,7 +170,6 @@ struct msgdma_sw_desc {
 struct msgdma_device {
 	spinlock_t lock;
 	struct device *dev;
-	struct tasklet_struct irq_tasklet;
 	struct list_head pending_list;
 	struct list_head free_list;
 	struct list_head active_list;
@@ -684,11 +683,12 @@ static int msgdma_alloc_chan_resources(struct dma_chan *dchan)
 
 /**
  * msgdma_tasklet - Schedule completion tasklet
- * @t: Pointer to the Altera sSGDMA channel structure
+ * @chan: Pointer to the Altera sSGDMA channel structure
  */
-static void msgdma_tasklet(struct tasklet_struct *t)
+static void msgdma_tasklet(struct dma_chan *chan)
 {
-	struct msgdma_device *mdev = from_tasklet(mdev, t, irq_tasklet);
+	struct msgdma_device *mdev = container_of(chan, struct msgdma_device,
+						  dmachan);
 	u32 count;
 	u32 __maybe_unused size;
 	u32 __maybe_unused status;
@@ -748,7 +748,7 @@ static irqreturn_t msgdma_irq_handler(int irq, void *data)
 		spin_unlock(&mdev->lock);
 	}
 
-	tasklet_schedule(&mdev->irq_tasklet);
+	dmaengine_schedule_bh(&mdev->dmachan);
 
 	/* Clear interrupt in mSGDMA controller */
 	iowrite32(MSGDMA_CSR_STAT_IRQ, mdev->csr + MSGDMA_CSR_STATUS);
@@ -766,7 +766,7 @@ static void msgdma_dev_remove(struct msgdma_device *mdev)
 		return;
 
 	devm_free_irq(mdev->dev, mdev->irq, mdev);
-	tasklet_kill(&mdev->irq_tasklet);
+	dmaengine_kill_bh(&mdev->dmachan);
 	list_del(&mdev->dmachan.device_node);
 }
 
@@ -847,7 +847,7 @@ static int msgdma_probe(struct platform_device *pdev)
 	if (mdev->irq < 0)
 		return -ENXIO;
 
-	tasklet_setup(&mdev->irq_tasklet, msgdma_tasklet);
+	dmaengine_init_bh(&mdev->dmachan, msgdma_tasklet);
 
 	dma_cookie_init(&mdev->dmachan);
 
-- 
2.43.0

