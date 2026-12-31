Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733566;
	b=DoHjYEqeWlcHZV0RETUI0FKOkAtKlPDnvzGnBkgUA1VTbWXg5ZrMesNTnsDpgzTZ013L
	 Oft4+3b9FJhcuKzNbuhnvcPjMl4+9h0yvPaKCrtJNupdoMvOX4/TJWc13X6ndD46B/JJw
	 bpp6FHmlVXCWqJ2E4RNiLEKjrWLw31my4DiaIm5UXjH8o4oeJAICsDrAfjMrAQdwvBKI4
	 UDErByHAnM1xEpD96SsdDBcq4wQduM/aXG32Lj7SWeQt2CHCORyC6w0eyFJZGmBvwjs2W
	 BQ61GgKGmV1P8pJMRJmVSYdC17hpA7djqaCu7HUeCBHEvd2L9aY1twHD0T38ChuSLJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
	b=SvqhQhWAPgqvnV2UuXSeIgJdN/Ldl0hqkuJe3XYGA+uPhA42ffb3V2Ackk0umq2ugu7j
	 naykopyaMx5yyH2MdB5fQlF8sh5ajgVqx88M46ohPiEZ953fru0st20W4I7JG4K2Xi4iE
	 Htv6GYamYgE5N69olcJUFXwwYnrWM4SSuLTV6+OT8Af5BrvXtcIopxLkE61SgY6KQrPq3
	 y/ZxF4La7p5o8DEfEqT5FV049t63lW+r1BRip6zsu/0nDFHaYyblGPzbIFnilzyF8V+wf
	 QR6NeoXnEyWilzgCZIr5QrP+wB5P+mRF/pMDNZYdVNDBih56DxmcrwGVtd2+ZennTFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBferbDZ;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26FC606A686
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 16:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26FC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBferbDZ
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8668ee26fc7so4428990a34.3
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 08:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733565; x=1799338365; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
        b=bBferbDZNk5u9xMuWhjAk8tTIoasnJNrCv3GSKC2PfwJ65g4KiVLbY+sXTDOGTGX3/
         ZBreklmPkKLhUBltuqFTtKYllKr4cgxFbiGTfuewOyZsmHhGUowHVFEgGpVwb/jmTzCj
         BQr5p6ZCvqJe9kqEiluDzzclnJKpxVj423Rx5VDKz+so/1Ef0xk9yqcgOCZaFBbzuVou
         i3IXt2NbWveXWwPGnJHMU63Xv4NFtaAnmB/sDdPmWHCSoAEwa9pHF+b2UUK0TjiFX2vW
         JD1KS7PVlezGT19KvTlyAZ1//nCGp7vElD6nitjBrB6mwR0ktTHjhnzIfrUHtbbdWM86
         hJtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733565; x=1799338365;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
        b=NPkUbfUE5eIzUUrTc+WdTdwjU2I5yOdJkBEXjCeL8OIXoA28BrfjyJ13SDKUTRP4U7
         8H5Ui8GbossOjIzBDN47wt9ZQxyV3YX+maNBnolXa0F+zAKJd0x+xFXQkv9RMupEtTDm
         UvEjvTRTRSF8lwBYkm5by60J4BSz8o69/f2/CxjZgz0N3YwVg8FWkALN+nyVQnh+tET4
         2kDtU4IMyZmgXnqAsWNbIiedmqCppMB1MTtaHanxwMDEp91V+lqTU7g20bIGrxlFA9Tf
         zkMCyabWSYVF9rXtABcf75MXYEK0EN4sbhwW+BR/YKN56Or2IHVqISElzAKdwcAE1go5
         HxLQ==
X-Gm-Message-State: AB4q+uHyrRFzAIb2gBP3HbAZm473uxNZiiS3Q2Isq11S8EiygmAputGl
	/mZ5Aig0tHVdyR7fiviQewv4jiDYFewDNW4xRrfb06HkfaidTyxaHNkx
X-Gm-Gg: AZFdTZeynNoyZGhwAA0twmINDZyQMynyT+Fff0/xQpmNQJPS2oxLAbVXwPjD5M4dqCB
	uAy48+SJ5VGTet/qTj+PDE36siN9IVraeCTOiLtlfSqLcvCI8QvOfadJ4Uacb42sVRqs/mLTZ67
	loRqjOEn0ZqzrCd5SArca0hvQwLf9ZKo7wAFIRRHKgLOVuWF5jSWogXCwvjM1ppUljH89RzEMqM
	58WeEhNOM8X9WZia2yHfAfbixk5uTygT2Vxv9kCUedwMXmuaezUEbQ2dko/LWOmMfJUh2PQ2Ron
	NRN5nKHu+NpufqTp0TnTBG3OpefgHMaZUN1MmN2kFALYFGRuEcXMfVKHKsN1zkvg/rm+k//gbWE
	Zv6GNmCZ6+t7GAY79qMDHleApLndpEPaJj0SFdzD4dR8Y7FhuJurP8krsQMaBneEETwhRkRJp1x
	c6cZKt9dGprdc/SyaGquoMynCQZczVkvsxkOIIwB4fpVp/Y7RoTO+nNxWHRgw4MDbCcJlRKy68v
	+5YiN8NWmPqzW4LITWjPI9MdZVXA9t7t42JULxUblQocLlnq0HA40TXTZhZYSivGrrgiL+5YyT1
	kxtAPxoKAJxDtV8wChIfoDp7FgPndv7BLIJm7lCKT1ZCDS2guhDoEV6sNe17qYykIAyLS2HVBqb
	urCxEEYCJlI/vuGG9f+nrGErfWUqGDQQDdVAi3xEIGJXn8fcggCNO1xOlymvLLcQ7heDoEXJN/z
	oq6+hbIyG1hsyQD6lLyRgztQtMoU5Jxvf9TH2DRSijhkAxn2/c14FdsSX0cXYXCvMSrkarbaB72
	21o
X-Received: by 2002:a05:6830:2695:b0:868:7443:f83b with SMTP id 46e09a7af769-8687443fde1mr6809876a34.8.1798733564992;
        Thu, 31 Dec 2026 08:12:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:35 -0700
Subject: [PATCH v7 6/8] dmaengine: sun4i: retain cyclic descriptors until
 callbacks drain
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-6-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Terminating a cyclic transfer can free its descriptor while the
virt-dma tasklet still needs it. The tasklet may have a callback
pending in vc->cyclic or have already picked it up and dropped the
channel lock. Clients also have no device_synchronize callback to
wait for callbacks before releasing their own resources.

Detach the active cyclic descriptor from the issued list and retain it
with vchan_terminate_vdesc() until callbacks drain. Then use
vchan_terminate_engine_owned_descriptors() to cancel any pending cyclic
callback and collect other engine-owned descriptors for immediate
reclamation, so repeated non-cyclic aborts do not accumulate them.
Leave prepared descriptors with the client. A non-cyclic callback
already running owns its descriptor on the tasklet's private list.

The IRQ handler checks ownership under the same lock that termination
uses to detach the transfer. Once detached, the transfer cannot queue
another callback. Drain the tasklet in device_synchronize so that
termination itself remains usable in atomic context and from a callback.

On final release, dma_chan_put() calls dmaengine_synchronize() while
holding dma_list_mutex. Waiting for the tasklet can delay requests
and releases on unrelated controllers, but the core must not free
channel resources while a callback can still use them.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index d811feb5dd39..5c79645f4fc4 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -295,6 +295,13 @@ static int convert_buswidth(enum dma_slave_buswidth addr_width)
 	return (addr_width >> 1);
 }
 
+static void sun4i_dma_synchronize(struct dma_chan *chan)
+{
+	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+
+	vchan_synchronize(&vchan->vc);
+}
+
 static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
@@ -973,12 +980,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
-	LIST_HEAD(head);
 	unsigned long flags;
+	LIST_HEAD(head);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 	pchan = vchan->pchan;
+	if (pchan && vchan->contract->is_cyclic)
+		retained = &vchan->contract->vd;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -998,9 +1008,13 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan->pchan = NULL;
 	vchan->contract = NULL;
 
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* A tasklet may already be using the active cyclic descriptor. */
+	if (retained) {
+		list_del(&retained->node);
+		vchan_terminate_vdesc(retained);
+	}
+	vchan_terminate_engine_owned_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
 	return 0;
@@ -1287,6 +1301,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
 	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
 	priv->slave.device_config		= sun4i_dma_config;
 	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
+	priv->slave.device_synchronize	= sun4i_dma_synchronize;
 	priv->slave.copy_align			= 2;
 	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
 						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |

-- 
2.53.0

