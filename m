Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743371;
	b=KewXXmNGhfAAHy4UHXx4BJrxt9uT4cdj1CSw9Jkpl88YYwb4Sy8m9NOB7SrRrEbRdaBN
	 gZ7OhW+dmPHE5GflHzL3umu2V9m/dcmqHxhC5mgKXfqBUD/BeahxD0+Db6CXTPelvvwQu
	 WN7CA30RDTNPYDXyH47eatTa30JlljPYbvAMFab+4O9oJLDLPdXh5QbZb73DXfKaTlNtB
	 JbywdGeOFSOTaZ3ubkngFpyExjIeWbfUGp+x7A1LU92gghVtR+VjRJt9Zqj+LJk8LrHzh
	 Uz6EKsnHAFsXp10bTGBH5UM9cJcqnyNLoT/D51lf8kI88OV5DxEq2Dh3fEsF0e91M3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XQZTzGKQIAyzv54L0eJsZH1lDA/9emJrLepjr51qiSg=;
	b=M83N9ga7Rc+Aw4WlFI+NoYh9ndBjdx4ZHT+hGQuq/zheXNkOQ4OBXI5Z7Obu3DylSW3B
	 p7tY240Uv6oU5E4LECnpycmrHOA2O9E/YCQEV/EwPUUYbeMybrrpUPLNPGVIXeUJJ70HR
	 xi414pwN9c9OFeJ839mexCEKoCNsgFy/ZldJoSPcrDkGv0tEI3/uJhEqM+59nO2LxlVac
	 rSZ07Qyh0ZvqbuKTrS3GgBHizBEYP3QqKD2jdjne4fob8sl/kluJUg20DvbShCs/9rbyD
	 JuqNa4CobVQG61lsNr7zI8CtYLfHX+721eolir7pzoAspGEb6O8IEsMarTsT//Kbgkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7zHZSq+;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742A9606A6A6
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 742A9606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7zHZSq+
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e2e3488d66so956630b3a.2
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743371; x=1797348171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XQZTzGKQIAyzv54L0eJsZH1lDA/9emJrLepjr51qiSg=;
        b=b7zHZSq+eLDd0dZ/VTHtujxQJ9IkjJ5GK6sLFl71FXfkHQsP7plkR7ayWVCvq1ezd7
         SHDKyr1w9n9h2MYWWhRHOngasr/ecd24zUn2Nwx5dBG6My65n+cMXwJFV/1GwYZj6miN
         cWl7nAuCwuC8xv2mOiYHeZfYe6EXgTgZhAGoFlnRk1EJpunGeNR1tEdWHZrx7hPv9C78
         iXVwDiKvlLejP8AiCrIvzeRwL5SXbNNGQs+M0pLDTguDkHjLdDabNvyeAAmmlhQFz/dr
         nLp8ZAJqQByn5ild9Y/QEqvYDyGkXgPp0jxrvt7qA0Hlkre/Uju5thpvu0Ev8UigTOc7
         wEGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743371; x=1797348171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XQZTzGKQIAyzv54L0eJsZH1lDA/9emJrLepjr51qiSg=;
        b=ZpnEcc4sRHgr4308o+yQiKRKx7026/q+oPOGd4sqjoLwwAYbj96z4cuhxkYP8A5Iic
         oeG6/RyOPsU71SZUtavZalzxuudtGXUEOSHrm6ZFbdeI+N2gpArCvILmfROei8rGwG6m
         vL7aa97+3whG2QKdgR5zL2eJ9mmM1goHkffwMDqzZTtPSU6i5j2+ORUFNLrW0wGSYNJn
         nQJKAxz/oLVVN5iYial3Idr+N+U0sO/KRt+EqMpfuaR1KGjoRfsiUqsiJmDXW/Zxr4dg
         HM7cOfL2ZevgAqYolNu9+fw5lc2qfYphcBWPLiDJDqpsXae81xGdF/amFWHbiC2gTRD6
         hohA==
X-Forwarded-Encrypted: i=1; AL+hErHdRDJ6iZg4NBwh8PDiBR1TEUjhWGaKcbgN83Ctb2bYmnpSVyhn7Hp6lK9b2Z5OCFhFZ6JG37Ccjvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTWShXy7cRs3RV5Mwy+CBjgGbM0cNXIFt4Mfy2rr59hTHPQ9Ys
	aICnNOl1HXbh4CP3zAn3LMLR9oZBer14+9Zg6PPJuJTqJqELBDWbr3BfDdN86g==
X-Gm-Gg: AZFdTZdJj6Uk7sVc90jpbB3MuVWVPtZoFnh36PAMaQxVXs44BEM6k58+SfUMYQ0s/hs
	1KyShnRg3GpoKNDUx4DMSdnz8CV06kOBGo1q0jZDdgIfclwBVJZB7dmBIDuB6ak+/9qcDTk8t5a
	UjnHDoL7xzB0DBcVkKOBPXVK14VhRYfd0Ak3AKxFpLGnF8kJdV6h54ZIYfe4PX5lCCuxuUAV/ld
	+q+c4Kh8vXwM7kQfNYQcp6wmetOT/4pu/q+GpaGNwxatXzzbZbNYF18LBKnfRN1m7YFfkVUt2cJ
	oMDth3PKtdsB1+IBzhbJ5E5EkSTs6dONXlLUQC6vOqJjNSyb+iVYqCeF3rMbvxdnhJeignqIQSD
	BJ+vOvEEIwgvgEaX/QcIxe14bqkwo3hluJtUTOdRyfvQ9cJhxtlrH1W/XNaf+KBKXqU2DPVyrKD
	CznEnWGIW0y5ytTghK5ZyIKJgzLUBfciVKcFPIRc2SkBAVQbLFarqilqgXHUKrtmKuSFqkiDpK7
	zGrKU1Zpjt/yv4dbDl3aJ9ViKdG8k7WCNvKcavcmvtPrYqFlHX5C+b1UslLJbFmr4P+HUqb6p0Z
	+Wt5VNk5/XY+e/sIS0rRzFOvKgFcF8E=
X-Received: by 2002:a17:90b:3ccf:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b5e0697bf8mr12774324a91.40.1796743370832;
        Tue, 08 Dec 2026 07:22:50 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:50 -0800 (PST)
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
Subject: [PATCH v5 28/30] dmaengine: altera-msgdma: use channel BH helpers
Date: Tue,  8 Dec 2026 07:19:45 -0800
Message-ID: <fcdf4608c8994bb4442e45dd5e4ca0c2d840f329.1796741956.git.allen.lkml@gmail.com>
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

