Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379422;
	b=bJbDr59XSmtDRVaH43lM4iadKMIOvngLfNzNPm+OChO1Ynh58929sccNr0hD7dI5Un4d
	 AUoi0JzoEkaEpnKUhSrkhZb/h8f+DjTgtmqW+LRvW0dqZJKdmQkHzwfnGAsgiaOeyPlbs
	 kqOueXa1aUUZrzPs95gZyWwZkF41w1sxTYUXxPi3eDYirki0KXnch3T3B4R3T2+Ef+aaN
	 MSI42BUxNI2EBt55/7zASDDisGMH9KPLKSOehpsEW/nxU2O59lmnjj7abNpB0qSFvaTuK
	 mI8bMW8qwLLeD81+vH9E9UVOraqxKChYcf9M3RWTIlUc8NZwJOUdp6zAkKyMJJqTUtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yXUpSuaMq+XHYOj6KAFydvycfeINHewEwJCwy54QBJo=;
	b=hIW8u6FYqdLvAVeOaxkA3zXnFImJTQgfkLC2s69E3vgcd9dT9MkSlEOX1EC37nH9iBQO
	 5/vXdurKRmQz8ZS9hU73zdTWvTAquVALJS517njko68j1PjHF7cAzaeVv12n/vwDHH+jy
	 V2MmCgR9Lkz9cb56S3J/eWPy689F7kni2Ze7BeKCBaliGX2H8RXHABkinwH5wFNWTQ5U4
	 Pey8O1K9JbonsHiQCar98PdT9sozzCsnj2vUQ4a4q8u3n00T1DzQJ+qL+kGyOmNF1LRNW
	 2jv50VwGVBaPaQTnjy5+JUufRQWgqGPWw05o3K6vPtUIzQTT6buqjc+WOLdLhxFeCWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6B9hQ5E;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C3960A262B
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C3960A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6B9hQ5E
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-85a5455bd3cso794435a34.3
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379421; x=1797984221; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXUpSuaMq+XHYOj6KAFydvycfeINHewEwJCwy54QBJo=;
        b=c6B9hQ5Enz476676sau7BKb4ZP2H+m1F3I4R4PRKwIEj31O+lNLsYwo9JT4j56NLDj
         D3H6pHDHYTHNm0WMz+EU18K8RpwikSRIdZfb6CIA0Zi/6Z1oLQZ32u9cBP5UnsMSvTG4
         beUOfowVLWKpmbMEiAu8DD+Hak8B61ibUZRVf7SGfLYhlb3nPAOik79dLaXmJcpGIKxF
         6cdfqll0rbz9KuZyQvyRHOcQOanIvU8vL7kpeu8ZghQ0ake8jCV2zCTCwBPD6nWCUrri
         fzj+8rDzUc74Qw60uQ2tZdGCVuX4Oha45uGjI5N4kFN45PJTuOwZXZlP2eVgO1B3StHE
         0Aww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379421; x=1797984221;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXUpSuaMq+XHYOj6KAFydvycfeINHewEwJCwy54QBJo=;
        b=VTbLzM4g0LSarmgwTNQY8Wp0PHQFuvX+FUcUc4AOnZOmd8pkmSayIMc8OwKfFZWSfj
         pAwrpyYq8NRayL05QEEgpwr+A9Lq2TW9nJslosGyWCibQyZ0CmMupKfwCsMK4smqqNSL
         JpIAIiFnfv1qK9wrCNAKmiq0r3RTrSoPBXcSx8R7jNjdsJGJUd18WE9Zl/a3p4UXzYlf
         4SARtcq1QBQFFKB9yg4dg29D7I+Iznji7G/z7b7d35a8DGLubzr08SgdTSYIrGl/XCOv
         FpNxk2vmX6EMFm9PEEbh26u15j1zzDk+a3p8EO7jx/d7+r1EsSk8Vw09XUYiTv4Scg/D
         F1MQ==
X-Forwarded-Encrypted: i=1; AL+hErGAcoON2hmzBIfKgGOAQieuarkSKUXbxN1w53g8+lGW4qbwEmNDclfPgB+SV11vOd4K64GX3/sPgUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHr46Z3An8jxNcc5e77m+aIkmmZE4+ff/hZh6BUHhFFMM2Fd6jz
	6M4S/oJuDK17y6UTix4SlO7Hd+fKp89mTO3GKhmXCoY8E/qilSrm2h52
X-Gm-Gg: AZFdTZcbHyvihna8Qp1WeEK29/XsGmzv86PSv+T0z7g81acB4Fbm45mErY6y7FbkkwW
	DnTqOLgccDpdTqSdWHxLr+5X8PdCh8aNdkBcMkHeO4s3Y0M83oHuK5gllTci4dA/RAbGgPzva8+
	H4d0EWwEcJ2g6YYeSluZKlViL3SQCDYewWcKGyotJeUkOZ1iakMaYrgObFJeLP0gtYWjzgwjft+
	WXjeRsLMgIWG5IwMqISQbQmESSTp8kiQV3jlfZqyXm/g1c6DlVAJUSo4094EVxgBQfSe8VI8SKI
	dwZvL7zekE8EkfSW1Aqy2hdcoBaqT1f/gK8H6fBuwoUgMgMfuOyTO6pyyzcBdE+fRK+MJ/R8ETC
	Wi0r3Nv7IT/N+CkmtLedczGMnkFYLFhnU5Md+ztpwr4esT2hZPtyME8ZY6/LKOzhb3wMRG1Ihth
	8yB59rL/+O/J2FPCcLxWmJZrMJu9oKF+3gbQpEbSkgJ+qfcH9wBs13sZ6FvNC/7d057bPskyM+H
	yLqwTC7F7rbMDvdLoteJJiax2OTATCduZd1tN+Zn/nBbW1wG6cYI3oXv2m7MQQMwBez+T2bWEPz
	tOFprzm0nPWGrUtUCdraO0Eui80EtWOs0fJrtxfW22DR5x/t1K7MBmsPaMEtwmREwTmU+VhdzLb
	6+qD4NxiEA2dljSdh9EEJDoV1vggC0ErwOFAuDTRn4gRR4Ks7QK5oK+p7tBwFy+K3KDa2afK0zA
	GP4+pmFVUWlKNQPfkljMKpAC5nLhoGjbbhJrUVBTwR8UFrFLXAQIVFtuC26U72YJJ5UEqt+nlIK
	gCmSxozmUsbOpawbcOHLZzG
X-Received: by 2002:a05:6830:3d8f:b0:864:9b84:7a88 with SMTP id 46e09a7af769-8661ccc19ccmr293008a34.21.1797379421267;
        Tue, 15 Dec 2026 16:03:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:08 -0700
Subject: [PATCH v5 09/16] dmaengine: sun6i: retire interrupt state before
 reusing physical channels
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-9-71b695390a7b@gmail.com>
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

Termination stops a physical channel and drops its owner without masking
or clearing its interrupt state. A completion latched by the old transfer
can therefore be delivered to a descriptor installed after reassignment.

Mask and acknowledge the stopped channel's interrupts before releasing
its ownership, and clear pending status before starting a new descriptor.
Keep these register updates under the same device lock used to sample and
acknowledge interrupts in the handler.

If termination frees a physical channel and another virtual channel is
waiting, schedule the allocator under the same lock. The waiter can then
start even if no further interrupt occurs.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 18a256972a67..9273bd438764 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -503,6 +503,11 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
 	irq_offset = pchan->idx % sdev->cfg->num_channels_per_reg;
 
+	/* Do not deliver a previous transfer's interrupt to this descriptor. */
+	sun6i_write_irq_stat(sdev, irq_reg,
+			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
+			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
+
 	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
@@ -987,6 +992,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
+	u32 irq_reg, irq_shift, irq_mask;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -1008,9 +1014,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		writel(DMA_CHAN_ENABLE_STOP, pchan->base + DMA_CHAN_ENABLE);
 		writel(DMA_CHAN_PAUSE_RESUME, pchan->base + DMA_CHAN_PAUSE);
 
+		irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
+		irq_shift = (pchan->idx % sdev->cfg->num_channels_per_reg) *
+			    DMA_IRQ_CHAN_WIDTH;
+		irq_mask = (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) << irq_shift;
+		sun6i_write_irq_en(sdev, irq_reg,
+				   sun6i_read_irq_en(sdev, irq_reg) & ~irq_mask);
+		sun6i_write_irq_stat(sdev, irq_reg, irq_mask);
+
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
+
+		if (!list_empty(&sdev->pending))
+			sun6i_dma_schedule(sdev);
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0

