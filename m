Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379429;
	b=Cu5U53b2Rx9TpLyprrqRAVL8Nwn72AUeJ6OF4p62Al8ppWg6R8FfE3leeOMTrNGRrwAR
	 tI2WJsffMUIq5yV6QRgSvht5KrzRsgUmPm1LnmTPwzfIrPNy7a/0Mo3/pX0iafD8JNEv1
	 X7ovlfnhsN0hXbgqX87y1e8X3i4Ymoz+q0o8AXfZouxjOZNnBjOvTsLKMjFAixtDYzs64
	 aoat+65Eh1AXowAshnP+rg5Gg+lYHGYGiGPcks/AlkAavHcyEwWWENDNPInicFgD+KT34
	 WNQWhDreVEFlojkc2qGKcKvvhvseXdXvkfc9oUYxPWt2PVrPk0xtY/3mtqDSTtTW5zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xZcLbCZhu351hVsxo45WrKu9winEg177BeBM+YaYLM0=;
	b=kBVjalcucgiBYJy+mYFe92ZvXkLP5Dy1XJsSEInFSsxz/M5adGdeq3FxJXJD7Tyw+YNY
	 o7TMx8JiffMYR0sTupUv4SOv7Sd4KZTW1fE7LmxK8gIVkwNeRlP3IXfdu00laGxJ8wkz3
	 /NbpWmrf0r5DrJJurz8hfTc6GOWQXSyykfm+V+T1XtzI8jYJ8CjGiJxPB7mabRm8gpysl
	 fCR2VOJQXrwkjnEE8MwqfBOSNIBGyA5oSxbu2TlEeMcHn/W97YmhCWOemk+a44OTkGR4+
	 B+V+eFcJacnjKZ9vcIdYsGZiiCpa2xbvGbBgP6n7hvi8DaBnfmmg4hwXvY+1kN3EXWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCAcVpyN;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F7760A3824
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F7760A3824
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCAcVpyN
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86448194350so768350a34.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379428; x=1797984228; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZcLbCZhu351hVsxo45WrKu9winEg177BeBM+YaYLM0=;
        b=XCAcVpyN7Kwjj4F+uojF3so3iXgFcoClvoUljRWzqZcmJ2Q2nImXV8/fLLc5XVAP+w
         voqDVDIj7/Dv2DnUqQwyKRF1JTGZwA5S5ZSWxT+b1r4QmGd87e/8jYxglUQUuk3aWxIv
         oPmc3om9+1lY7AIGFnS+rUqlnHemiFM1vCUWxuQouGsv3y5XEL84xWJIyR0tZubsX2/8
         FhDhPplAXJJo3hV7GEWknRGidCqXHT97GPemfbjHextu5qxtgDMHt/y6cl3iTWZsZRTp
         M4ECEdVMJH+A9B+dZuWMG6xvWt/9DdmS8Agy8rpEL9gdU5tSr9r7F5YR7xIYg4SWubeN
         pUeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379428; x=1797984228;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xZcLbCZhu351hVsxo45WrKu9winEg177BeBM+YaYLM0=;
        b=EmSxaQClQN2QO0R7G0QrYccawj23I7ZNQekggSaHkxY6DGvj2YRsviOdoVd3PYKPr4
         JBEk03C/AD6RQpolgAq8whWeXlJe34WN8mwIF8bds81QlgmQl0xPaOehU/llL6fCW3dO
         001DcwNi9/suztgTrd4bShiGdaZFzDYw0CiJlUKLnKcj8nSsVpmRA/SNcATafkbiWwO+
         uk3B2t/H5LnfbdHXsuIFqIxQHRZjdDoESSVYbVA8Is4VrS4EWRmBVxAHjDAYIshOt29m
         MQ8JHnFqSKEihZcDTW0wuQt/19MCMr98dpmNAgo1gBzdVm0vXxVuH7lBgPpKdDuKZ9NG
         AoGg==
X-Forwarded-Encrypted: i=1; AL+hErFGtjL4Ackzjv51VNR1fxRGNRN1cS+unCI+96yEfi5FcEqPTdhSUR6bmQLxmTLrAnpDMm7EsPZjy3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbMWcAUVxbsd5IHssfx6lkiTcM6vvrpqOES95lQF8gysvTJQv6
	SgSIBcLZF5k6T7VPP3cR/QO4zMftNVz5t1Pyje5kILUsA+PWGHQSMgU1
X-Gm-Gg: AZFdTZf/ak6n6+XkL2Zwjqu9XrsfzrdOc23jwJAypjH7X2DQpkvNPskM7ugqy7vVj4x
	bR4S4K0+hXjVzTbB9X8Eg2YTpO4h6oR2RpCNol2vA2LMg1hB7ETtItSUCU1pdfruvd8GKM42VMh
	Ve7L44LY8pLdzwtswPwGkXiu5r5YEQSx2kzFE35VkgUQKO2yM86BBNhmMt+G3mRgQF3T3GJ9Lsd
	52Oxh4GFW9VhE2UF1nS5TXFM8jnpTRhujie/8O0G+12mZubBwIAnXultth3PNu4B+onOvzOWj1j
	ZRfp0jwSn3s/cvVbsiuqs6A1rApRnki43kZoltdCKd5RQjIjshlD7oPAiS5NpP/FA63YWblYBif
	H9r5H+aeH9BbUoVZfk8He5y6KZFW4Qz2QG4T3tt+YbDfDwoObUTgUxpbKPyr/ISKwz4/OAEkGJA
	D/PACn2ByiO3O2Cf+Xm3dzMlCjru199inQEqYJB1PU75FzNIvD8suab+B74Sfgso9Ao8GQZeJsk
	NbqkQGmmrUXBBa6DY2vPkIvaFt/85pIKQWsnkpZS+QUbmd7Ggpn8flCMVj6YaMjqtkmkSDjJuSQ
	A6fytul90NOacTBS1/69C8H0FzeaSB2MCyfcdq04SNnSgz4JoxvKF9MYyQz27X6K1RmTXp2pVUE
	flo8rEuEICRvgIHLio+b8kgiznd9FzLVZ/Lk8LlsbMr7QmcugTEsc1jyOzd6TxVULqXgYOESsTi
	ulRg4uDsWLhMVXczOvjBczU/SDZnTDkkB2Tk8Q62J2+k1aQsBknUbBdLr7RrLq4CRuGDeuGX91h
	J4=
X-Received: by 2002:a05:6820:616:b0:71b:1715:7cee with SMTP id 006d021491bc7-71fefa873d8mr372842eaf.35.1797379427540;
        Tue, 15 Dec 2026 16:03:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:12 -0700
Subject: [PATCH v5 13/16] dmaengine: sun6i: keep cyclic state with the
 prepared descriptor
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-13-71b695390a7b@gmail.com>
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

Preparing a cyclic transfer sets vchan->cyclic before the descriptor is
submitted. A finite transfer on that channel can then select package
interrupts and take the cyclic callback path instead of completing its
cookie. Merely preparing an unrelated future transfer must not change
the active transfer or the meaning of queued descriptors.

Store the flag in sun6i_desc and consult the active descriptor when
selecting interrupts, completing a transfer and terminating it. Finite
descriptors retain their zero-initialized flag. This also makes callback
retirement depend on the descriptor whose lifetime is being ended.

The shared state was identified during the H616 cyclic UART RX review.

Fixes: a90e173f3faf ("dmaengine: sun6i: Add cyclic capability")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 3d261c544284..863dbe93a211 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -191,6 +191,7 @@ struct sun6i_desc {
 	struct virt_dma_desc	vd;
 	dma_addr_t		p_lli;
 	struct sun6i_dma_lli	*v_lli;
+	bool			cyclic;
 };
 
 struct sun6i_pchan {
@@ -207,7 +208,6 @@ struct sun6i_vchan {
 	struct sun6i_pchan	*phy;
 	u8			port;
 	u8			irq_type;
-	bool			cyclic;
 	bool			paused;
 };
 
@@ -509,7 +509,7 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
 			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
 
-	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
+	vchan->irq_type = pchan->desc->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
 	irq_val &= ~((DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
@@ -626,7 +626,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			desc = pchan->desc;
 			if (vchan && desc && (status & vchan->irq_type)) {
 				spin_lock(&vchan->vc.lock);
-				if (vchan->cyclic) {
+				if (desc->cyclic) {
 					vchan_cyclic_callback(&desc->vd);
 				} else {
 					/* Completion transfers ownership to virt-dma. */
@@ -926,7 +926,7 @@ static struct dma_async_tx_descriptor *sun6i_dma_prep_dma_cyclic(
 
 	prev->p_lli_next = txd->p_lli;		/* cyclic list */
 
-	vchan->cyclic = true;
+	txd->cyclic = true;
 
 	return vchan_tx_prep(&vchan->vc, &txd->vd, flags);
 
@@ -1016,13 +1016,12 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
 		/* A cyclic callback may still hold this descriptor outside vc.lock. */
-		if (vchan->cyclic)
+		if (pchan->desc->cyclic)
 			vchan_terminate_vdesc(vd);
 		else
 			list_add_tail(&vd->node, &head);
 	}
 
-	vchan->cyclic = false;
 	vchan->paused = false;
 	/* Leave terminated cyclic descriptors for the sleepable synchronize. */
 	list_splice_tail_init(&vchan->vc.desc_allocated, &head);

-- 
2.53.0

