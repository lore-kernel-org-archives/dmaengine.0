Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730026;
	b=Tk6F9Bs+uLGBaxZy2rNwEX54BYD5pa17U5VtPI5gUcelkaagAcO1CKnjf4TmUiMdZ2Rs
	 cE01IHVHcFycB4XWFthsM8yqVYUWoRcwoaAlZTaZiMvGdww31XPflFNBvjY298HUAkeIo
	 nTZKM1GtYhWITtMs1mXiciDByAhmtrjVG+CYf9SqVAa3mvotUe5F64DLZ2jNZugJrFyQA
	 UWsRiwnTzcShvIo7Gc8VnKL0wgwgn+c2w1w20InIy0LPF6nAQbwY3li9XJapc8sbSS3QF
	 6hD910ICchEdIoD/6PN5AoFhJMr/SEMFdr/Toj2/A8Sp+tiSZNEmJ3DTY49zIAfh1ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vo5DLju0lJgAEuwhmgCMuEBJz0HJ8494QcdwMmsNupE=;
	b=iCMQ2Lyc42CIRTJexk2N3OXan7DR3RZdasUO8E+7c8W1dQNcgjlDe7VnFyL2OwsB1zwr
	 Z5VDO2eFcGhSw4l0wCKnwB+h4NrLDxfMAJfVUYXjrEKJiozqFnxd3tdFDxupt1Hhag21N
	 HdQPMWYNBCNfGUHic5/8OfjQeO29oyaTVyVsQ1y9CfKVsKfoHa0bOX3miizHf6X+nOBAl
	 FHo86aTnROEJyldaNx4Tfcadn4XhOecMuLc8gt8ilIlYWaewvuOc67jcfyF7v2mS8W5Zx
	 dAgqK/pkk73XSFOXqRqnJ7U23bO7T6sWuYgjpNcb4C7hS+FMbLqRaCcWuCo9see6ghg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6iRTT7S;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D721B606A68A
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D721B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6iRTT7S
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-731aea7597eso203133eaf.1
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730025; x=1798334825; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vo5DLju0lJgAEuwhmgCMuEBJz0HJ8494QcdwMmsNupE=;
        b=d6iRTT7S23eMCKm/JLda2xJqdoEco0s0uVNrXnJr5jEyHP+I7pGpJ6fnu2njqKW6wP
         9HxAjT5pI7x+0HIB+6vuvSh/cICEet2p+WKq3PbcXYxk840RCxI0lb1z6max6S2e/F9w
         raeOV1s0d/ZReNeKlz8jWTU6FjS9Oll4CEEe2X9hk3+iOcjgmwKtxENZEWYrCdbbk4Q7
         gfr4fNFL9Dkaa57MErJF9V+odpdWb7nbSC6qHoWxs66skOlEM1D/u/2U98RG0xyeIwax
         7X0FO1/wGhMjZSIkNN+L3Hy+lz47XB2esA1kXw7ge+dZ3+j955S8OEkQnDaM8Ov1B+uE
         OK+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730025; x=1798334825;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vo5DLju0lJgAEuwhmgCMuEBJz0HJ8494QcdwMmsNupE=;
        b=jqDQvmxYky37Ysz+4ipACpphs2Z76/mr+eg829zwkaAyGw7tqYqpycUkUnAMTqJNuL
         dvQDykdWhClR60STV7hoCPKJGzIqJ0w5tyKIh70q34Ei45c1HRxuY3qoTLIT4OQWtHxn
         DQIa1lzm9YqO6tO6gsPg6suNsMGhFPIHAUmYQ+ArD59Wj0k7uBzfNg3voISNEN7bkKlN
         tifhl4FLtHN7y9uv3PXFdgKt/F9AU/JnvdLTXwtRDNLu8rLUuq1L4qjFrvhTv/vb8qSE
         v23x2LX7Lb/h9w7xsPz6UDW3N/7fcgG3xQyBhfS/NyRC+yn1waIKPWeurRccASsdphhR
         Nccg==
X-Forwarded-Encrypted: i=1; AL+hErEYjHVErKo+5+7ltFa9N0Iv5DjZG4Q3XTpOAd445caHIrYHODXUaOQ3mq/PpLWube1BCIF5V4ZGY9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4VxDaCbMY4xlRiYziAYtnqFPnFEiCcW/Ecgl7c9GXQNYSRxN4
	57Xh171R+QW8Mk2obHSpHXUdj4qY5X8LxshEmy+TqSOtlfMQEub3R88P7OHmx6NI3zc=
X-Gm-Gg: AZFdTZccRNgNIAUcFO53rDDT4U0YdZ/3wGNTTwNNi6eNsVGem1aNxmS5mJ4JCvFwdIU
	85Z5JXvr69qbOpgyKPcgJAh9ZqiiRIkcYmcKkASAm4je1leCCCbsH6aSX3TpdaTfs+cdxcBMNCv
	jtYNEsTTiMQHoaawwTSo/nbO0fL3W97KCIYUd2+2DDDpZjJR+RZPd0NFQFO0It0kiFCSyc40oPW
	JDrXGQpDsAoaXS4WEbOeEiJ5ePQFfkpJpDbE9Czhe63OMfsClNISrMBm//Y62AvOGPhcPVNtKsm
	Tj7gof6Z+LP76mInNStwbNMG4u8lk8lfEGN4VJp1oSno7eSuotunoHuXebOqv1Ra0W61wQ9cbca
	fPQwGwzePMCms3q/Xj/NTTxGX+Eimy7A83Bt8USshzVAJV2TzNlXcgY19CDynlGy8ys/Ef870nN
	6zUp6gSLEUkShyoQT5+PZzuh97DVgORAly1Irej30tHjVrmHMm6LW6qoScmEmbnAYM/guzeqw2G
	FFL8aVXot3Q8CWB7ApK1TNFEQ4z6SkAHInSmLMcPrPJJdZNCHVUax2Zi1lW/BeVNXglYkiZgmwU
	11SArqhMZlM8CJsJs924xhXNlErx6o7yyUBC9mNODGhZ6ZBgiEWbyistuz8fbxoT0oPjxM/mpnU
	vubZ/kWrsjdY2Bao4vIlxFMwpGAp3j7usNy34407TbngfL93qnqfiU0FVd+5RWwmR+vKSE6AgQN
	/YBKLK0Ai79+d/A6SY6IlKbFzZmPsvoD6fmm5gpJBrkNHfo/aUS95PP6XHVY/vJDttdcymtlzXZ
	3HARV9B9vlztHtAGdzGKb8j1A==
X-Received: by 2002:a05:6820:4de1:b0:71a:fec1:da65 with SMTP id 006d021491bc7-72ecb1f32c0mr1532752eaf.46.1797730024721;
        Sat, 19 Dec 2026 17:27:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:18 -0700
Subject: [PATCH v6 09/16] dmaengine: sun6i: track paused virtual channels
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-9-46216713522a@gmail.com>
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
index a03ceeaa6f9a..dea496bed807 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -208,6 +208,7 @@ struct sun6i_vchan {
 	u8			port;
 	u8			irq_type;
 	bool			cyclic;
+	bool			paused;
 };
 
 struct sun6i_dma_dev {
@@ -558,13 +559,18 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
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
@@ -956,10 +962,13 @@ static int sun6i_dma_pause(struct dma_chan *chan)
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
@@ -981,11 +990,13 @@ static int sun6i_dma_resume(struct dma_chan *chan)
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
@@ -1015,6 +1026,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	}
 
 	vchan->cyclic = false;
+	vchan->paused = false;
 	vchan_get_all_descriptors(&vchan->vc, &head);
 
 	if (pchan) {
@@ -1095,7 +1107,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 
 	if (vchan_issue_pending(&vchan->vc)) {
-		if (!vchan->phy && list_empty(&vchan->node)) {
+		if (!vchan->paused && !vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
 			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",

-- 
2.53.0

