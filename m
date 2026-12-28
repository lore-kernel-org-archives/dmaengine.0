Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491693;
	b=rRNFLd4dATN2E37oONlj00vI0YmIbBjC/oFDnTvXm7ewcgao0bwPQB6NHaSgyoJ2+RNJ
	 nQxaX8Nv8j8z9LajFDqCJ4mc/OBX7UKOd6PXoaSlZVPfvCDRTRdgBH0b9Vrq//UIk3QJY
	 XyxyBa0dtqK/I3ARtpdqIQOD3Yw4akbHKDeFl7MxCyPvdVykM6ochHCG6bTVOpwByXKvr
	 GWRrW2yCEKLE4f4ueU0WUsj+BxGLWilOcCkLkhpSta4QSlGIt9Xr4x5yjWauzFWRaIibP
	 i6jdfhDOy21Y/RMF13WW11T4XaskRULmsUHLnES4SSOzlD95ULagiOh7eYd8SWr92AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
	b=aKLED5fKhTwcpIJ5l4Y88QHylTrycNj7XEImJhLNwAbq3zYLmXXefdSG4ZIQ7W4XRS4+
	 0JwPNO6QtWQU5Da4wfuIwcbLyvlqtCzlifvkLFCwaRK2JQbg9ihL9Y0oBJgTQYbthTsM+
	 aDe+xk9NcG0SyuSyDdUdknnLGuU+63NNNX2zaJKCIuqkaMSRpohGH9dZKfE/iwnZgtIiv
	 GMx9GluaNo5pnN4I/TIxlezHDAEDd9urbZ3Lamtzl/E7ugWUJjuOe/tO2I+wro2LqGQ60
	 +L9QzywpUG3GDpNMgCkU9cw/pD1OMxrxGql4qJPaqNNPVTxIRi78RfEGndD6VXVjapg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWg3Q6Fg;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB0A606A6AC
	for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 21:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB0A606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWg3Q6Fg
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-732af8e9c59so2969691eaf.1
        for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 13:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491692; x=1799096492; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=xWg3Q6Fg7Pc8Um6OYLmPZ7vPk/npefrYSlKoCOGQrL/YpqeP+KTYW2lNIA45p/80V/
         uEWfCHDPKEXToqUVky8Iz46WcWcCsh9X3WpA+cJIOI7eUz93e2bJLPZP/5PSR+OgKrU3
         RSMFbMNvNmVJ+i9rWxKYuL++zvT+JCu9trr1DIITzUsuBQxrr6ZjARYk4A2MSMaZtoCz
         3kt1N8i02zSWAvRdNE22gwRbDsvgvXSZZX9ufAkffeKTlihQZpZJPFJMoEZVth92e/4i
         jr7WpkY4q/w9BwQfUZVaoiVoa7LcsCgjRl9ZZoV2seUTcCvYviKWS8Ds/Sx1mChpXrar
         plUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491692; x=1799096492;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=Cidf0AfeEERL1a/ycj5/FJV4zuBoRkZupiIcxvOuAyrpoMQe8ZocgzuPMLGcjvMd/S
         X8ho33Lnr7IXDJCsz0cvKe/j9Xn9dL/IyCkV+6bT7mZngZ62MT9jAhgf2IjDAATXg3pH
         xY3aybGr674ceE8ljbe2JEsdyyA0A0d16svuxeTH2rnh9jtBs3r8zRHZnNUOPv1rF0up
         7IN4v4WsBcHIeFH6CCFdUCG6JJN7OhCMFkl+M1Ujn5+zmAJC/DoIm3s957BrnRti6oOE
         XrVNua+lw3b3jztLaa1f7nDCYSmn5C+LXRY0ReZaGf2BuAxQy0csnenSRpmY3vpurfNF
         IScg==
X-Gm-Message-State: AB4q+uFVW6TmD63PgmNnkzyTn5CCM4UoonzxmuoiUo7Smp1571JwtPPh
	1ryhsKgC47cK6mjQrMfx3yFSgvUWNSGPORs+OHV8WcCda/cCdUW1p9d5
X-Gm-Gg: AZFdTZepuE6TM8vED9KF5S61kWeQbWrRLj/YTR3q/oWOWgwBxOCLxTMPozIsRx3htfN
	58bKXijILoM0z7eccafNm9aSNoA1sNK9S/qssuiOLqT40gBvv1WtaBhL8aFOJGGALu+BcdrXWX3
	Ov9Mq0ILd3fazQmpshg22DbFg3cYcYfuE/z9FT+cV0E1Jr4J44k0gJXi/qwW8v2UmpWTm9CYvBc
	y6O3/R7liOu4IzaZ0892QkDlEIs2IKop+l5KS0t3TbTpNB50bZnnxxbGttzyuSuP0ruLgDKMv96
	yA6jskdHNhj3p5W6yKiLZeZpeRDw8K9VHGTexDDMDGr8/0ztlNEJsesk26VVDYpxJC28o/FF3ir
	bTayesWL67bJdPsP69sBTFTLCZgYvnVElXHsPl/a0UmIyQh7BynlHb5dUpRGYgIm1nvcW5eOK6C
	bN+jR5Y74ApxXd3RosA/Q+S8wkKn/eDTnDfuD/NmpFPbz+1F6m1665DTAQpaLbd8TcY1EdDGgqd
	GzSjNe5YX0Ig9DpaESeZYkP3hlSOMAfwQLVLWxN2/7HroTA6BWAmXGIEsEMbG9nfLyGPO/3RFjn
	BJEc7xRcfyVkjxlYDpAsSCNwYlZBD4fxSKylHTBMyIEbiWi+lFOvlIdSZhVY9hD91+DOy9xwOpB
	CbuW9x8ZH85Xfrar4pbG3jdHB400Yn1jjNH9Fhw9fow3egQ9YHdCh9Bx60qplYG89GNPhs128e+
	BDSvgsBgp76pJH/Pq4l1/6nf2zG7+69dv5J+OTSxOsRTv/Z0C52p5isOQPeI3wImleZ7BrJfUOL
	Ja0
X-Received: by 2002:a05:6820:c708:b0:730:f716:e8c4 with SMTP id 006d021491bc7-73ac7bac866mr10480316eaf.86.1798491692094;
        Mon, 28 Dec 2026 13:01:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:02 -0700
Subject: [PATCH v6 6/8] dmaengine: sun4i: retain cyclic descriptors until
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-6-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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

Use vchan_terminate_engine_owned_descriptors() to cancel the pending
cyclic callback and retain the active cyclic descriptor until callbacks
drain. Reclaim other engine-owned descriptors immediately, so repeated
non-cyclic aborts do not accumulate them. Leave prepared descriptors
with the client. A non-cyclic callback already running owns its
descriptor on the tasklet's private list.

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
 drivers/dma/sun4i-dma.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index d811feb5dd39..8363ecd04ba8 100644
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
@@ -998,9 +1008,9 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan->pchan = NULL;
 	vchan->contract = NULL;
 
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* A tasklet may already be using the active cyclic descriptor. */
+	vchan_terminate_engine_owned_descriptors(&vchan->vc, retained, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
 	return 0;
@@ -1287,6 +1297,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
 	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
 	priv->slave.device_config		= sun4i_dma_config;
 	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
+	priv->slave.device_synchronize	= sun4i_dma_synchronize;
 	priv->slave.copy_align			= 2;
 	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
 						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |

-- 
2.53.0

