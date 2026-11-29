Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966103;
	b=wybW1t7yYHzYLmn3UO2cHH6td+OqV6TD60Ad8+rswVqZekNuTeZS23zVTkNyWGT/0a3S
	 002GuEFTH9vmTVMv8J9A3dr1hyP7eAcWETpgblYI55ApY8rguOHt7RNNPnxpDyeT34iZ1
	 f8hpwqpZtl9LZMT4WRuNIglk+OeYPNWEOLgdj8kYw+t8OcAO8EcapJz/QWUYyrLoCqstw
	 QZq02D1dfFrS76ZAdVbvZf4WsxnWrH0WdQXZt3zM04gxZQ5jREFo9lCl8VYHYGE3jhYGT
	 7NbUa8/vIxrm5ZwT7bq5RYLGhWO5YEVyMTaymWl2088N+8fJhMBo160OeSocqnS5dfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+QpG113PbeGjvt1heoyxHNa+OtcN1VYMsdQNdResjdM=;
	b=UgtXr7l9R91BjD5RMZsM0n8rzhH9yDcNIePDpMwd3AKKUyR/AR/0tFWSJdsFPj04LpWD
	 hVKQhSQoQuYcaqLONIAjUj14jr1QOif1FVtNtVImPUsevCSbBOTJoai2gnBZ8VSax9dM+
	 JS7vM7HhPHlZKsX1E7cWoiS0YRed/zZbV+PYRN4Lnmj2ewENVymfd3l1vFMZbotuHHSWZ
	 iwyDatBUJG4Ym1wsM/Q0DLDY9FbXpfiHI5GiLdqNp9nsbqjVcPLsbdIjs7m/AUUL8FzsY
	 NTdbkDrl63pgQVIxfl/HF/sjsb76ydtTrxpuyamcxN5J56E/7Nr5+90Qy4Ub4r5oVKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpER6tEK;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D44606A333
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 15:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D44606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpER6tEK
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so5614408b3a.1
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 07:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795966102; x=1796570902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+QpG113PbeGjvt1heoyxHNa+OtcN1VYMsdQNdResjdM=;
        b=WpER6tEKuhjBjuPl95Wp1wd6J2cktDGwDw9AEkEPMsCP1yV6pd2lVYmm4eID+JRIFc
         RAY0rnxDdH4/ycTfFlh6MrDBYiYxntpkLs69soqktgCbQrcOmsMJu3Svg08iLpfq020Q
         Qu/m5He5lj4Krf8fq3OaNkXmOD5uCWbLUxXR9RdSGv0Bcu7meRxgZ7No78AlUYDwJA23
         G/6o3YkKM8AGLlsV3Bwb6GMG4eRVkwRgspNAChzxShJdycJXyaPhGIqzzr+odlPrUZ4l
         n75uzJ8Eg1A9NZqTfubuebAl14HBJdkUrJQkJf1oSkGAthx2uEP41RLX6pfVojnNuoMW
         nKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966102; x=1796570902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+QpG113PbeGjvt1heoyxHNa+OtcN1VYMsdQNdResjdM=;
        b=BhIfzBUszqJ3pLSNZcJ9vqCMF/SfgQphHnOStP4aNrtMkbFCllNjaHHBjHK8K+9/lu
         HPPBkEvuU1OsK+YVmIE1CEu2MkPjvjRyHYkRWwlUL+uocwM31LJT3dqc/qjHevMG0cUL
         LCVCxIf4GPURW31RBpv1nQAlw3iKYU958Hs5QxfVb2JGU8YYO6ZwS52lscJk3NP3yC/k
         3mVTWjHwjc/yCLrOwgAsxknjhb385S5vrv5o6BDIygfWV1PKpAD0e1wBZ9gOo5KV8+Yq
         lnuqXu0Q8jmNRhTA+XQQIpNNCY2O4y6YOy/b0gWIICDbxxtaGvHHoG3ShOqBe3C9+1Wn
         +sGQ==
X-Forwarded-Encrypted: i=1; AL+hErFdVrZX0tWSUfFCC9tr44tD6Esv6YI/0q07f9nuucILV1dixj7+BHhixk6sUYI0aOlqQ+VpcxHdzNk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Sn6XVyT+ZmgVkGoggOcHDJNqplYKov4em+pP5VqqKPW2HiM7j
	marZc2a3Bw81EDr8Xp83tBv3dioZSqp32m1zUwuUG/0UtwA8UR6ClHdVjU2zpFpJQ2c=
X-Gm-Gg: AZFdTZfcm+dOk1VF2Cc2JlxgYM0xgwUf0TW6MtoDCCz7oA1EiNGQBj2YhV2ZjVCMSYL
	UKdD/QXHJoY/6TS9b4vebKITEb+XrN1yjlD+P5iCULjdBkIuIDKtxbPGQ+92htnz4zDFHP9NCcZ
	7INV+xPGp1mALpWpWx0E+ovVy/cNVDnONWuQs9v5KUiUUaReaPJrtMiKOwEVgvYcychsX2UvZSN
	9xOuCzTa1Wa8iSMugyOS+75uWi468OcR29Ya1+5evA9Lt8lmgkdmMnbmcR/sW4BA/N8x11vw+Ag
	no2w7/l/1Aza71m8DQUrzkuD0Pc2XcMgk32ZOLB9KARuwVjW0wAhU4j7mzx/qT98NmiOOl48LB7
	iQzP/QPt6LhjH+U7R+YHQjTzSlXQP+cedRDjQOlIN9mao0EeHh8kWi0azqq7v3QpOGnmeJ5Vk0s
	QiMLp9f5Z6qoauTuIExf5umjPyIFhrS3fQWtGbHzLQU1oWYSPSGkajUsaH+YeJMQV4nctp47tXU
	uOTCYk1f/x8na3E3XSDx1buL+ZyAeP2aA28zW7cMgwafqTQJo07MFPaBVuSRZntsnD6fpuSx0xW
	aeRqV2hqCHGNz09T3z/UnzkYEWbBu0QqY1B9VhUnKTMkU19O2g==
X-Received: by 2002:a05:6a00:ab87:b0:8b9:227b:bfc with SMTP id d2e1a72fcca58-8c7db1eec91mr23132672b3a.1.1795966102132;
        Sun, 29 Nov 2026 07:28:22 -0800 (PST)
Received: from localhost.localdomain ([210.3.201.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d3ba36fb92sm3261056b3a.46.2026.11.29.07.28.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 07:28:21 -0800 (PST)
From: Ruoyu Wang <ruoyuw560@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ruoyu Wang <ruoyuw560@gmail.com>
Subject: [PATCH v2] dmaengine: mmp_pdma: Check virtual channel before scheduling tasklet
Date: Sun, 29 Nov 2026 23:28:17 +0800
Message-Id: <20261129152817.27494-1-ruoyuw560@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

mmp_pdma_chan_handler() clears a physical-channel interrupt and then
unconditionally schedules phy->vchan->tasklet. The physical channel can
be detached from its virtual channel when the channel is terminated or
when no pending work remains, so a late or shared interrupt can reach the
handler with phy->vchan already NULL. If the physical channel has been
reassigned in the meantime, the interrupt can also schedule the tasklet
of the new virtual channel.

Handle the interrupt and read phy->vchan under phy_lock, which protects
the attach/detach stores, and skip tasklet scheduling when there is no
virtual channel. Call clear_chan_irq() in mmp_pdma_free_phy() before
detaching, so that a pending interrupt is not handled for the next
virtual channel.

This issue was found by a static analysis checker and confirmed by
manual source review.

Fixes: c8acd6aa6bed ("dmaengine: mmp-pdma support")
Signed-off-by: Ruoyu Wang <ruoyuw560@gmail.com>
---
Changes in v2:
- Take phy_lock in the interrupt handler and call clear_chan_irq() before
  detaching the physical channel, to address the phy->vchan race pointed
  out by Frank Li.

v1: https://lore.kernel.org/r/20260707150356.2257833-1-ruoyuw560@gmail.com/

 drivers/dma/mmp_pdma.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/mmp_pdma.c b/drivers/dma/mmp_pdma.c
index 6045d6d1c..38c187299 100644
--- a/drivers/dma/mmp_pdma.c
+++ b/drivers/dma/mmp_pdma.c
@@ -134,6 +134,7 @@ struct mmp_pdma_phy {
 	int idx;
 	void __iomem *base;
 	struct mmp_pdma_chan *vchan;
+	struct mmp_pdma_device *pdev;
 };
 
 /**
@@ -369,12 +370,17 @@ static int clear_chan_irq(struct mmp_pdma_phy *phy)
 static irqreturn_t mmp_pdma_chan_handler(int irq, void *dev_id)
 {
 	struct mmp_pdma_phy *phy = dev_id;
+	irqreturn_t ret = IRQ_NONE;
 
-	if (clear_chan_irq(phy) != 0)
-		return IRQ_NONE;
+	spin_lock(&phy->pdev->phy_lock);
+	if (clear_chan_irq(phy) == 0) {
+		if (phy->vchan)
+			tasklet_schedule(&phy->vchan->tasklet);
+		ret = IRQ_HANDLED;
+	}
+	spin_unlock(&phy->pdev->phy_lock);
 
-	tasklet_schedule(&phy->vchan->tasklet);
-	return IRQ_HANDLED;
+	return ret;
 }
 
 static irqreturn_t mmp_pdma_int_handler(int irq, void *dev_id)
@@ -452,6 +458,7 @@ static void mmp_pdma_free_phy(struct mmp_pdma_chan *pchan)
 	writel(0, pchan->phy->base + reg);
 
 	spin_lock_irqsave(&pdev->phy_lock, flags);
+	clear_chan_irq(pchan->phy);
 	pchan->phy->vchan = NULL;
 	pchan->phy = NULL;
 	spin_unlock_irqrestore(&pdev->phy_lock, flags);
@@ -1155,6 +1162,7 @@ static int mmp_pdma_chan_init(struct mmp_pdma_device *pdev, int idx, int irq)
 
 	phy->idx = idx;
 	phy->base = pdev->base;
+	phy->pdev = pdev;
 
 	if (irq) {
 		ret = devm_request_irq(pdev->dev, irq, mmp_pdma_chan_handler,

base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
-- 
2.43.0

