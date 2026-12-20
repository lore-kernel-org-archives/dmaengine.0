Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730031;
	b=A0xhjcjWjZSsLWXCvup83OP1Hd9+pg/OYTtFORRflScOnzrnJpYZfQCP/G1iTFYinE1O
	 PUHnLBfTQvUosRNyv1u/KvmJbYYxfiUvqs1b0/+5msyTlNLyTdraINGwlqN2qLYkY5g8c
	 2Qc/O7XtH4nH4hvBVgnj5bPo5r7wa3Ztx/wEg7jNH9qzvGTY1Xw0POLWpp3oUDXcDZMos
	 0QDbaolWM8fx7B4oDz0C114m3XNO5RFoKYnZL/c7KotbJx1kVlK08h1JBDy1a2xmdtAbI
	 +DTQbGnjC2KD2q9/wh7BVv7k3DgOG7RcJK7w+wdSXjQ9zpHEIyDlPmmDROy2OkoqA6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4xGMv4eSPM+FRvik+UIkbsSqsELtydeYTqIHCv4gdEE=;
	b=1nDgHMfJXdKoTW4GY6Ba60CodI/02MhP8CeRuDhoSLhCV6UlwmzXOU+MhuuCYQr8PpkF
	 PVveLUkavYqKeesXSJqbbslY98Jn37Sv9eS6BNy8E8IuH0Yh92tn9MEthIJOZTIbpVPXp
	 l+1CS2Arq8w4HtNHt8Iazsv7dCQ6W/QtngiTg3LXp3Xl2E/4eK4J4UX4XKXiIlBXxJUUT
	 zyXopye28jetwpdrkiFXIpJlmTrPyPxyH2Nz4Wc2G6HBtldmpeJP+fnoFm3XJKRCOoxy7
	 4ScwjyPEDlE7X1l8MzBMyttZ9GJyfhqx1pF65dVOkYxuwo75c8UO44XhCjqFZzMGWMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgYYN97d;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61154606A68F
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61154606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgYYN97d
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86653b3fa1aso175461a34.2
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730030; x=1798334830; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xGMv4eSPM+FRvik+UIkbsSqsELtydeYTqIHCv4gdEE=;
        b=fgYYN97dZ0tNWfYYG5cZ/LL8PMFVgDxnJORFdcilFRivZ5rfp9nA18DXT3w66cvsmb
         4eJ1waFYYKMllWlCcnh1VzOgu7VNZTkmAhoy75B2rqnxZlFSvnbMaYVtQx0jHvtTnsJG
         FwoM0Zox7zTRfBFAjdSqhfLp06yv07y45jaDZpfyiAUxP//aZIZeVWhUOcRWLI8tQb/g
         OHJFC1iGKRRRVKEml0SfYoLdr/PRD7ugBqlb4XAyn+zfQJa1IMsrOV2ZdbtHUdQuexCK
         qxbjwF488bMBndSuKKzUNjgh6u0GI+ULTsIoZ4kRa4Qbu4JTQ5LU+3rXjD1qeP/8/b/F
         Jmaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730030; x=1798334830;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xGMv4eSPM+FRvik+UIkbsSqsELtydeYTqIHCv4gdEE=;
        b=VNbdwVrHUUOwNEsd3m5JiOawtahx9qyLv18gdM8jwNW3dlzaE5k9jucWijiHIerhA3
         P42Zapv/miEc3CIKU8nbGU/xUsf3dF/Nln4isZEsNsbKUr3a2JcY1t3eUNOXuOHvbTMd
         BtqvILIOFUPRp8LD8k0DO55M0P+WKugAndlMA9/lVd0CfJ+QoUqdOb5lty7KqaLv5Or8
         MJeyo2rVaoALBFM+PQ0eCLnsq9nmRiAb8NMrpT0TBqG5QYKq7kjVXzkMrWbl7Ss8vM+w
         LBqYFTDREeyjpfzfmRkeUKlADTjw+hy/kVZAfsbe4Dj4hU/T7PBcHWhxo2G+TEHprMhE
         lbWQ==
X-Forwarded-Encrypted: i=1; AL+hErH4UqR/X9AgtAcSsWoXC0LlRWmttC9xN03yK66erWLSG+wdMPrL8f6FXRLR8WOHCl/PQi6OLc+M5io=@vger.kernel.org
X-Gm-Message-State: AB4q+uF98336ZhisjpphwolsMycFcq+FJ2zJtOk2s6hHQMPak5bae3sO
	uR/lRK5VYrNeAPbxSItMTu3dbJ+7aaX5URDoARB7k7EKD14tAq2JM7uf
X-Gm-Gg: AZFdTZfIl9YYwHmxwJ/4V3/qRnfi+XA1Emt6HA0o8Sv1JZo27W4FjbLfjCTvE8dGMDt
	2LwrVQo9RlqRuk+rOUn75w7ExhGviYvkK21iaMAmr7y3nSMtg/qzn3wXcx2mI++i+8b6mAbjsSo
	ZhFLCe2F7dqPlfsfCUX7cUY9npxwRWEmvxScdY7SxHF0XRpZNoH2lPk1BOI4cbeQFDvsLKFSgp/
	df9d5mrSGUiJiJOzN75VMS1l3dt7nTVWQ3/mltRyu3+PD+gh8jbYmdnN3rS1UyARCe1zPZlN8to
	AN2qmIuOTq0tvy7lu0lkRdZbzR5XZ4zy4kOQPGe6qQ8+Dpt5ryW+PCVyrixZzncUeIBNWTfFTkH
	m/4/uZP+DjdXQsuKLAyPTgGpAod578SSZMR6CHBb6GXphcv2N82CYBtZf4Le+UemP5upINbzoPU
	3TTM3zr+PfljzksLnF9oWSBd7KJq2EAhNw0GDitcjnL4e/OtLVA/kVMPMBUF4qSq8i1aaRZlD1l
	d7pG71IGV7c8Zg7qC4XUk35m8B3q8fPMcqGD6P4uRNUFhTqlnFIE0HeSu3Pj6BKk9OO1w/xxLXS
	eOJzaBp4HGr4NJcRU6l5tnw7uBcxK9lf2KAOeRYYJHm1ov3JDnnKMvBoROqMSvTRtL+9kwydn8x
	S7j7J3L0H7EMPxNZi5+A+6vR1FT/VGXaaqewe3v2KS1s2zwkIPWdZBDZ5bGRzkwJBKu1eyo1HsE
	A8ev83Ul2f/Rw2kMapXynRk5KTmdZ6Fag4euMwQvFS9/LspGonw2Se1aE9Mh1gkgI9YZBWQXaj/
	5HFB0hSYX4IWl+m2HHBSUDJbw==
X-Received: by 2002:a05:6820:810c:b0:727:4770:d33c with SMTP id 006d021491bc7-72edecf704dmr1903087eaf.24.1797730030353;
        Sat, 19 Dec 2026 17:27:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:23 -0700
Subject: [PATCH v6 14/16] dmaengine: sun6i: bound allocator locking to one
 physical channel
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-14-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

While the allocator scans all virtual channels and programs transfers
under the device lock, unrelated interrupts cannot be acknowledged.
An A31 has 53 virtual channels but only 16 physical channels.

Visit each physical channel once and service at most one per lock
acquisition. Skip active transfers and free channels with no waiters
under the same lock, so a scan with no work takes the lock only once.

For a completed transfer, try the current owner's next descriptor before
assigning the channel to the first waiter. Keep the lock across that
decision and descriptor programming, then drop it so interrupts can run
before servicing another channel.

Only finite completions need the allocator. A cyclic period interrupt
leaves its physical channel busy and only needs the callback tasklet.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 103 +++++++++++++++++++++++++-----------------------
 1 file changed, 54 insertions(+), 49 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 2f2e80c9f695..19b0a4f5632b 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -540,67 +540,69 @@ static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
 		tasklet_schedule(&sdev->task);
 }
 
-static void sun6i_dma_tasklet(struct tasklet_struct *t)
+static void sun6i_dma_service_pchan(struct sun6i_dma_dev *sdev,
+				    struct sun6i_pchan *pchan)
 {
-	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
-	struct sun6i_vchan *vchan;
-	struct sun6i_pchan *pchan;
-	unsigned int pchan_idx;
+	struct sun6i_vchan *vchan = pchan->vchan;
 
-	spin_lock_irq(&sdev->lock);
-	if (sdev->tasklet_shutdown) {
-		spin_unlock_irq(&sdev->lock);
-		return;
-	}
+	lockdep_assert_held(&sdev->lock);
 
-	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
+	/* Give the current owner first chance to start another transfer. */
+	if (vchan) {
 		spin_lock(&vchan->vc.lock);
-
-		pchan = vchan->phy;
-
-		if (pchan && !pchan->desc) {
-			if (vchan->paused || sun6i_dma_start_desc(vchan)) {
-				/*
-				 * No current txd associated with this channel
-				 */
-				dev_dbg(sdev->slave.dev, "pchan %u: free\n",
-					pchan->idx);
-
-				/* The next owner must not inherit a pause request. */
-				if (vchan->paused)
-					writel(DMA_CHAN_PAUSE_RESUME,
-					       pchan->base + DMA_CHAN_PAUSE);
-
-				/* Mark this channel free */
-				vchan->phy = NULL;
-				pchan->vchan = NULL;
-			}
+		if (!vchan->paused && !sun6i_dma_start_desc(vchan)) {
+			spin_unlock(&vchan->vc.lock);
+			return;
 		}
+
+		if (vchan->paused)
+			writel(DMA_CHAN_PAUSE_RESUME, pchan->base + DMA_CHAN_PAUSE);
+		dev_dbg(sdev->slave.dev, "pchan %u: free\n", pchan->idx);
+		vchan->phy = NULL;
+		pchan->vchan = NULL;
 		spin_unlock(&vchan->vc.lock);
 	}
 
-	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
-		pchan = &sdev->pchans[pchan_idx];
+	if (list_empty(&sdev->pending))
+		return;
 
-		if (pchan->vchan || list_empty(&sdev->pending))
-			continue;
+	vchan = list_first_entry(&sdev->pending, struct sun6i_vchan, node);
+	spin_lock(&vchan->vc.lock);
+	list_del_init(&vchan->node);
+	pchan->vchan = vchan;
+	vchan->phy = pchan;
+	dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
+		pchan->idx, &vchan->vc);
+	sun6i_dma_start_desc(vchan);
+	spin_unlock(&vchan->vc.lock);
+}
 
-		vchan = list_first_entry(&sdev->pending,
-					 struct sun6i_vchan, node);
-		spin_lock(&vchan->vc.lock);
+static void sun6i_dma_tasklet(struct tasklet_struct *t)
+{
+	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
+	unsigned int i = 0;
 
-		/* Remove from pending channels */
-		list_del_init(&vchan->node);
+	while (i < sdev->num_pchans) {
+		spin_lock_irq(&sdev->lock);
+		if (sdev->tasklet_shutdown) {
+			spin_unlock_irq(&sdev->lock);
+			return;
+		}
 
-		/* Mark this channel allocated */
-		pchan->vchan = vchan;
-		vchan->phy = pchan;
-		dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
-			pchan->idx, &vchan->vc);
-		sun6i_dma_start_desc(vchan);
-		spin_unlock(&vchan->vc.lock);
+		/* Let interrupts run between channel starts. */
+		do {
+			struct sun6i_pchan *pchan = &sdev->pchans[i++];
+
+			if (pchan->desc)
+				continue;
+			if (!pchan->vchan && list_empty(&sdev->pending))
+				continue;
+
+			sun6i_dma_service_pchan(sdev, pchan);
+			break;
+		} while (i < sdev->num_pchans);
+		spin_unlock_irq(&sdev->lock);
 	}
-	spin_unlock_irq(&sdev->lock);
 }
 
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
@@ -612,6 +614,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	struct sun6i_pchan *pchan;
 	struct sun6i_desc *desc;
 	unsigned long flags;
+	bool completed = false;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
@@ -639,6 +642,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 					/* Completion transfers ownership to virt-dma. */
 					pchan->desc = NULL;
 					vchan_cookie_complete(&desc->vd);
+					completed = true;
 				}
 				spin_unlock(&vchan->vc.lock);
 			}
@@ -646,9 +650,10 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
+	if (completed)
+		sun6i_dma_schedule(sdev);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return ret;

-- 
2.53.0

