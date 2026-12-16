Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379424;
	b=muIwMBESXnPiPADf/cbA1EUoTDQZfe7qgXH9zIujL4Jtwo4Ibd3zk/gURRP+zb7MqTni
	 8LL3ZKCESOFwFcW+fuHmWW4eZdNg483Zn6pjIgEkzgaaCaTcc0TVv47arwCL5J++K4v4Z
	 3x5aWwa9JptLa7mdNE0+0xstVezCghlbrAB1+BZqv52FDYtD84zaoK5X5sgS+nEAIrSi1
	 yhgEXrqqn/o7Hi+0tJIqORwgEmHMv6DiQ/pstuT7v9AOttmtRwYr2A45uZ1ryNfNz9ZfM
	 FUmstbwwVJrovgUB0DFHV4/u56vyvYzrNM1nIJOfMpvua43CtEk2UvauTEPI8hE3D3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BYPMwQHY2CvRff4OSndYkWjdozz7Z0W3JZ2w1a+VHXs=;
	b=zLF3t4Q7j3yG/ftWXZhM6cLZA1TTyLXjJ8CBQF5sGim2Y4/jv2PE9qmxv2XGvHm9qbnD
	 5a1V4B4bHEAIDRM/8OPkFMAuw1U8WySOsfNFMJdvukU4cJEesmagxIcjvlP/t3lV1WeAN
	 RQCngFFMNmc8loOIqjHoEqYtkDNq+DHQ6cNBPED06SUoIuILZFFwrpvNNFg5DiRVTBGcE
	 FcpJVF450Cxe9jpaFAfkLK4nfwryMXBsmK+bbxvU27ctApyu3yporb/hEM+Hs62pNebPC
	 g4s14dSN2qYQcGz9vgvn2E0FQWY+XJ2yw3NSM9bqzqF1+oTTXAM6IU21xQxh/BGGZKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEaPboHT;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0163260A263D
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0163260A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEaPboHT
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8629ef8613aso558365a34.3
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379423; x=1797984223; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BYPMwQHY2CvRff4OSndYkWjdozz7Z0W3JZ2w1a+VHXs=;
        b=LEaPboHTVSisTDKfGoR/Gg/xldRqlA7Lt4xkJLHr8vQIeSTQY5PCF0jBF3bnXQR0JY
         +Elyi51GPkxs+kEq2a6HEggIhICy9PdUaUKiMUgWjaLIyYBoHqrmUDhrfCaI8+fNx668
         xQah3mEnsnxHoHr/nJZeUz8QI3MNOOX6YEWDewR5mPt/Va6ufbAgGOQlN7jMOap+04NU
         hfQHkddze8P2LDX4jw2LqXwgFXF5FNILLl39f5ySo/8sYoHQ7bneXk8uXmtA9DSkKOA3
         xO8gzuJRdzU3EJLb7hdh/LrK09VRm2+qsgaO6LsL2pKFatIFggfk5flzH0qB65wl15iw
         bnOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379423; x=1797984223;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BYPMwQHY2CvRff4OSndYkWjdozz7Z0W3JZ2w1a+VHXs=;
        b=CHmh+ejMX7CYbB3moHmXADqF7otimNl3Vfgx4P4Ac5ojzzaD+DvFvMSjdg7euDyHvi
         pTBdfJIA2Q3PWAiq3LlsbVZrocTXm5IgLw+P53FrtjkxvXvsLcPozplBBnYxowUpTVrx
         acqzTT+b5Lc0IEoc1jajuu2hkhYJ/fDCcQ5Qbq0Hzk8pJV5INY6bzuMtrVif8n3+9tTZ
         CpwnBGeAy/JSz2M0xokSZPkYb/kNtotC1mHZep0jtUC7E3XIi6PDySYh7rl7awIC7Atc
         BWfqfmKP4bnVu3G5Pv3nYwjTRxCDEIZeeq9yImEeEByHRGJxRhrqdylkYn+Jc2SmHFxx
         EN0g==
X-Forwarded-Encrypted: i=1; AL+hErFB1d8kMFj+cV0B9qCynNPqg2BHg4CUHm/lUAOIcphs8XefptGknopfHTmSAR55HWR/c0RFAaHX82s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKNHqyGbkkhk7nOfaxtmPxPdIuArw1ebSlwnC9Hb4B5PzZfy8Y
	hYJcAugpcxkUTg26jTLV6X3jvscfNogLVYgye7KLe2lcADf8ujCfae9G
X-Gm-Gg: AZFdTZem3kmu5n5Pa5UfhOSc9xb+8OzryQhWLHhG18+kWszeGHXtB2f0CdLIJ1SN1HZ
	GMcMpUmNoYWTnfrj4f6NCJV+JZTfh+7PAaIto+wOcSp9Qh6+YucTsKK2nxJBoFQel7qDOKKJ+ja
	eajrPS4y+l0Ww5unFEoDhmqWJHQ19dXRDktQv3e0VvJaSFS6UZHsgwZwqx1tYuwwvDm/reUNx75
	dPGGiA99oF74nInNcLSOzqP/7iCKCTjp4l5lwXvqxv+jQ9IBBj1oIniTLU+yhNd4PJocnyLaGcG
	iNjCFmw/bHJUvHhJcec4NzjQZc/5U6g9fNLNOBko/ovpEcvzd9VbUOhyk/Xm78zUi9V0Debihjj
	ultvcXtUqs8CWtXwc2kMY+zkkPc1TxOdiGTTtJZmCMkor6+7+Jro4IK2ZIIVtOItJQaRSSst6Es
	LL6d4eNwmeFH7B9w5TNOmL9QGL36YVOZaTujVJwympaRJU2y7zcjUZP2G5Rj24G4Dh02SpRTIu3
	PWCRdC4sPtwVNoxseQN1DmdD4gD7kjXZMqG1RnGCxkKTT9z450mQ/zbc8dbik09mbYNc4v2aSf5
	zs0vqUD23K95H75O9LLP0sB1CbOg5jLpbe+J9PWysEvNGzDyUkWpujUzncVUOaaWFKfFUY1VF9R
	RoDyduQ8xUuHdxKI5jJOLI8tgaQAu58CFDgJDvRkMSvsvc9Di23bvNN8PU7KfLz5XaHj5z9aEUv
	YfR2msJfmHNAK3JI8AQKFvjMzCJ+K0o+hsizU+8tv8/p6pxIQq7ElRkfwN98tOwos6cXarRsVpK
	u8=
X-Received: by 2002:a05:6820:1898:b0:71b:cfa4:c1c4 with SMTP id 006d021491bc7-71f690b4987mr696069eaf.48.1797379422855;
        Tue, 15 Dec 2026 16:03:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:09 -0700
Subject: [PATCH v5 10/16] dmaengine: sun6i: track paused virtual channels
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-10-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

If a transfer completes while its virtual channel is paused, the
allocator can start the next descriptor before the client resumes
the channel. A new issue_pending() can also put a paused channel
back on the pending list. Conversely, resuming an unassigned channel
can leave it waiting indefinitely if no other transfer completes.

Track the pause state under the channel-assignment lock. Keep paused
channels off the pending list and retain their queued descriptors
until resume. If the active descriptor completes, clear the hardware
pause request and release the physical channel for another user.

Read back the pause register before returning so the posted write
has reached the controller when the client inspects the transfer.
This does not confirm that outstanding data transfers have finished.

On resume, requeue an unassigned channel with issued work only once
and schedule the allocator. Clear the pause state on termination.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 9273bd438764..892db173a061 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -208,6 +208,7 @@ struct sun6i_vchan {
 	u8			port;
 	u8			irq_type;
 	bool			cyclic;
+	bool			paused;
 };
 
 struct sun6i_dma_dev {
@@ -552,13 +553,18 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 		pchan = vchan->phy;
 
 		if (pchan && !pchan->desc) {
-			if (sun6i_dma_start_desc(vchan)) {
+			if (vchan->paused || sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
 				 */
 				dev_dbg(sdev->slave.dev, "pchan %u: free\n",
 					pchan->idx);
 
+				/* The next owner must not inherit a pause request. */
+				if (vchan->paused)
+					writel(DMA_CHAN_PAUSE_RESUME,
+					       pchan->base + DMA_CHAN_PAUSE);
+
 				/* Mark this channel free */
 				vchan->phy = NULL;
 				pchan->vchan = NULL;
@@ -949,10 +955,13 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
+		/* Flush the request before clients inspect the transfer. */
+		readl(pchan->base + DMA_CHAN_PAUSE);
 	} else {
 		list_del_init(&vchan->node);
 	}
@@ -974,11 +983,13 @@ static int sun6i_dma_resume(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 	pchan = vchan->phy;
 
+	vchan->paused = false;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_RESUME,
 		       pchan->base + DMA_CHAN_PAUSE);
-	} else if (!list_empty(&vchan->vc.desc_issued)) {
+	} else if (!list_empty(&vchan->vc.desc_issued) && list_empty(&vchan->node)) {
 		list_add_tail(&vchan->node, &sdev->pending);
+		sun6i_dma_schedule(sdev);
 	}
 
 	spin_unlock(&vchan->vc.lock);
@@ -1008,6 +1019,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	}
 
 	vchan->cyclic = false;
+	vchan->paused = false;
 	vchan_get_all_descriptors(&vchan->vc, &head);
 
 	if (pchan) {
@@ -1088,7 +1100,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 
 	if (vchan_issue_pending(&vchan->vc)) {
-		if (!vchan->phy && list_empty(&vchan->node)) {
+		if (!vchan->paused && !vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
 			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",

-- 
2.53.0

