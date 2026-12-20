Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730024;
	b=VqC6CuvyXHv0ulQuDwwEYJNqnLE6rm9PsNvcqoRADvEFe3BoOSQsm/d/Q9UsQFEkIs3F
	 z0h+7snmX+/11ZzhXKA6aI8rTrsxuP6QOzt367PIcQusamOCAaRineycf9jdHSEWPaZGz
	 2F0wvCP4k1d86hbCShyM5ux5i6cu09YhKSWbnlQsQCsoTf76KUTvl+GxYdvI0IRdUeadK
	 Dsl3Fj+O2iB7xUFR99Gd3eNNARP1t4bKi1j7ieo1yeCjFTanCg10xCxHCvC42BT2oSssk
	 hDFMDVwaHlDORtNqk/B3GLDCK9O4dJlgt2BzRGVld+zDwEZV45OYRFn1M260cB7zsqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=E3cWnJmsuatoNT40u49NKFxb1Zmf02KpS3MklXArJos=;
	b=PM0ZU9+0XvOobr1bxW3yvNI+p5UhQdg6HnnrUUt5wVMMTqfxRGh+WeTpG+tj6nnEU7Z7
	 BQWXQ4tBs+IPksJTEzdpnToRst/U8ldmrMTcs3HQ0GINaedV2aQKrELA+j9KnOWbm90Zi
	 vpvfjc7vIR3QnN/eKJ7DFpKHDAVHZFa1jY/r8ug7F2KKYUHY218OfbvHQxxn1thTyljdU
	 IWwlww1G89Lcu2N3r++PAssQmmncOThqCrDOsQpuHfLMfzQSSi9S3mhx3nI38my3yoB0t
	 uZ58y9dWcfdIsm/Q4d9XzGYf0sujeMF0agAOiL/17CfAdtzA8WEowaQ/PzztgeUS7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5LjOUyh;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90137606A6B1
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90137606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5LjOUyh
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-48e9476e26aso1294234fac.3
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:27:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730023; x=1798334823; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3cWnJmsuatoNT40u49NKFxb1Zmf02KpS3MklXArJos=;
        b=V5LjOUyh6mo6hMzenkoTw1/zk/79/fWxL7Gk5CqtJuVGM9ijxe74ByUUo7VcmueEPp
         WZ6L0G4fXbIaejt7fn1WpxCwBCHeRBlLXNzJwwT2+vQBHIaPQ+ZLmjUVCTJ9sHCgsa9Y
         gyDnsVyxSd06SlC12Hmmgrz8tgz0HEfEPTXCSoBWtOEplvI18ERE6pynX4bd4pzdbcE0
         GhyKmTKsipy75i6nF6zgvpleZ8vJAm6w8DkAnMRXAO8dEph94gMhq0f7KOw20LjVWHP7
         tvir7XfNTL1GtpNWZdYBAp6DuGYz5yhDPqn17lklaZkTOrebGmPQzOgpbStE233O10Of
         9BIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730023; x=1798334823;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E3cWnJmsuatoNT40u49NKFxb1Zmf02KpS3MklXArJos=;
        b=GY+01ZipBBiTcA9adCBQOK5too6wosKsHso99+6fZUlX+QjFLfIkBRtgMDg/LxM9zt
         HFN5lTt43HkOFTSF4D6FW+rUm22371+9ErR7NRJlSRcmcPXFn86Vz5wEpSgFVn0XZDYL
         biMZOXDwXJXT/ydAbcpcwzEbWSt36HtBE1M6zJrurZ0gNoEXz9f+oWpwT7MO31JqDR9/
         NqdiEZ5aQelTFmp3nxPt2jbdagdSw0tk1rA0q8OIajYJBR+ARgGRE+sCstTpPSuUKeNS
         RkpJ/l4bgozw+5/Px0PvkQG6049l1zhAglsdFrq9Lfxm4Rz4W+LTSyWy1atZoVxvrZhr
         wpdA==
X-Forwarded-Encrypted: i=1; AL+hErF1SOQZv05uVdvTyyPQHtkaEGickSWfhnNnZ/GOaCTySfF587CkiPIMqHVdII8DoqKQXSQrodso5iA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHCbWxOQquObM9sCPSLbEreShy6Z3xSeLmftbuo2r36xofozhM
	ydJHADvF0PkKnbuXyWHj62Gvcq7MmJDTFCzPE3XiD74gh7AHhes809+2
X-Gm-Gg: AZFdTZdgftz4u5kHeNYjc7mN+ew7bBZNFODz0mnwiaWTDiH27ebkCB2x80C1IY40joh
	PZktGO9Hw6df74MI/FZe/haIi3kLFoJ7fagBUIx3obZtlIMaxB49A7MpuDwtRbaXjQrenEXc5hm
	MmIweR4UXZhRGSYzYLUB21GOnpJUOySS0C+ex9XfW4kjLFKgdU1odi+rrgEXZmzgrY6fCwW052E
	jGlLOE2Wk5yPKhYgYB49JDoLE0MSS3dFMxGctS23Gv+2sgvp+zubseXEvAFANaqXMtFTJJKcZMV
	xbtgONri/7dtlPgYTiNje9kAuHEvSj4JCQq81zGnApMW2wVyeHSh3/H643o/T6gqNR9THPbWkKu
	qNg2wf/6DphpG9E78WXGrxkOwDqGX2fXMrSnrmbAcZWuBCkUHk/bVRg4JFR/Mz27IdvGBg5MIl5
	LRex7wBs2B2F/4rI/P39qZrNq4LZh4AmKEOBndo3EihvFa216TmwBXEd1bVZtEwDzqovu6L/m1Z
	GMi754t4CEw+ruWZ6KWEPSNN3jfWFpxUr5vZFuBF65Ubk1kkPK1PxgL1tRUio181WzRObFb6THx
	1CWt2m6TNAelHhNVqqqz39V3PH4r2MSUVVUGoQZxXrx9kh30Yy967nfEh6mRC9LtDnDW7TY4BbA
	y3ZCw+hcgCYLV4aDtwT7uUqSFoR11pcigrZ3Hl6P5Ig19Sl+f7OzhTbPFk1/bf1OWjo9IF1uej4
	f9T249HsGizfIdvYnjaeu8cGqJbCq6ttI3DetIxHipsuztNLQGjpsF+DtqLbHgCwjcG1ygfFUxk
	kbW
X-Received: by 2002:a05:6820:c83:b0:723:4736:abf0 with SMTP id 006d021491bc7-72edff56b70mr1711042eaf.43.1797730023523;
        Sat, 19 Dec 2026 17:27:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:17 -0700
Subject: [PATCH v6 08/16] dmaengine: sun6i: retire interrupt state before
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-8-46216713522a@gmail.com>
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
index bb867ddc7175..a03ceeaa6f9a 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -509,6 +509,11 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
 	irq_offset = pchan->idx % sdev->cfg->num_channels_per_reg;
 
+	/* Do not deliver a previous transfer's interrupt to this descriptor. */
+	sun6i_write_irq_stat(sdev, irq_reg,
+			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
+			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
+
 	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
@@ -994,6 +999,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
+	u32 irq_reg, irq_shift, irq_mask;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -1015,9 +1021,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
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

