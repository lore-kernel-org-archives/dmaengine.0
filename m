Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665005;
	b=qg4JcwOMMswRuJrzLUVg/yDHeGODTobs/j6oQqLK5ofQQG2upoTmcel12VsvqoUL4E5A
	 cLseNmhQnRhXdrEnSsM7fFSrBiFhP5x30rhVvpgVVApJ7FoqOUjq9gKPxj3rbOmGnRyur
	 yDyyyQDBYLHbHMJuQZojetdGvH01CAaprZ6+qO1ddip4TnKthxLqPn7/DDUCOPWQLiQyD
	 jtZSVlmi+OILmxasVqweztXTTWNfO9+yMoitBlOiIv3nQ6xuMkRzQIcI5W0ZZGKhWWxIm
	 e/Q3Pkzyqv/Hlx76JKuIDxaKsT+idAl9oMGSJzL5GaMuqcSxchQVOYq4UxZLmZzZEPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
	b=Pk9wUdS9/om9Ojr/DjnHfngl0384Q0oIPP3UeMnhcLCSgJJryDNqFMViFi7Vl4bH7WDd
	 aQjkPrfQi2Xc/9qHN+ITdjU/g+dyGroj53SN4RRD4PDaNYiSFA+CGgvojNdYZbsFUUot2
	 Vg3MrXblgHV9Le7KMQHMj/TA/Siu9+Kws6RaEgd/tPDqgjvCuRXcKuZgIJlxacPp5zL5F
	 A2erHfNaNvePJUqwRWIBB6nABxxkkiN1TGoJn6U9sa3OrA+UWaAbd1Glx++Gi3t4LQ1jl
	 0cS7A1LZ2nT7qKdtQ/UYBgDj9X0aLHBxckozH1hMD22NssB1cmS+wKZw7JS377wANMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEau8NYb;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D6C606A68A
	for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 07:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5D6C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEau8NYb
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866146dc791so879607a34.1
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 23:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665004; x=1798269804; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=dEau8NYb9IUWh2B2JXJqpjLlbH8qVba6I8tm5MRbQovS/c3Q2ByRYYYRvlGIpcpUhI
         eCwY1QwuJBZWjWDoXfNhqXDWkohibic086u1bydf/Ki6kWJYW5JySgU0Bi1hJMuNRT7J
         pTLjJiM++JMICPPrkxbw1r6vpIy8gXuzvpOF3scKuxEvF1FfSp4VYik8N3sU0nvWyFAi
         yiayVu2gkFIidh8DFKw/uFRzhxzcUbkEKRQZyEjj3oajbBN5zt+dXi0w7FCY8PrXfIjk
         dF/E84PyH/cjfyYv/qhsjVrdoZa04kzWKBPVm0F0M5TS+m4vKBK5mgqVKxWXAtnCNDKV
         CtkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665004; x=1798269804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=O/LQpU5/fy2LYg+WpbKrzNVs4IknGR9wbYl3bS807+cN1rF43RTBQEy9/ONlRvKOql
         pnfrdo2FFtCG9wkqtNdyJvbp/gNfRddDxd067awsBpT6y6GWTsaGZcGuT6DEzy5NVS/8
         Jx/uqNbo7FIFVF1shwORkJk0ma5IVf7QByZsuTAC8+p5Z+QItMIYZKmQUhiez6JQVL8S
         Sbeg2kjkatv9w9phHk8JCBq8uq4VNJc6qECyjXFBjKjUwzeXl6C+gMTLyz9hFIk7d9/A
         zNBfb5A0nEyImvUAF7pd9Vl3YD2E6Cg/CF0cjZPdBLPTc9akUPmV9ttaznyVbM9+cPvy
         KQSQ==
X-Gm-Message-State: AB4q+uE5k1b2MHcNIkythLs/qUX++dBSicQYIEXQ1rEHXkCnSNc0ur/Q
	oUhcvHFRU9LrtLFRTIw3JYVPfo6NBR9bYtjveMsSykevoevLOId0F+D8
X-Gm-Gg: AZFdTZfWUth4lkqTJsV4184TPZPdaIBu0xwcVtMGrZ5xjfe1g7ZVErnN1ux+9XQyWrU
	s8+oQsRkEpDWcIMU+lQyHb+M1s6xZWNecr5YZF/XFFyX5pvV5qbhp35CZh4aFBvWYICDDAuuTqt
	Bf28uTASJp/attkjeOxuzbkjIKBuB/ULHU+zC4LeoBTZXkG2SPE5tD88nREsOB78ZjamVsS8k54
	xQ14C0XhgiURi41gq2CgQDPEArrTVBs9lumBBE538wIOBaNrxVWVXacwZRgfsfHwu0ENzCpxGDs
	AHrI+3+hBOez90L2OEUMFJ17ck2YIBKANj8HLHAafrFuF2M3aCcOtzsQCMMGfveP/IrkjdcokqM
	/j6bng0fUB7lELtaN0eOv1eF+Nf++QKeVl3WJiKZy8gzRk0YUoRRtrhevuKdR5Yfumj4bgxldwZ
	9YbJsmPScc0kvtkb+/4AmAj04NzPFztbqxNFa+ydTsAJOOe5GpIa0i08si4UrIWPpfV99GMaSmo
	XZvirwycAJEkN/MCKgvi9L4vLIwuJZiSBgByiPC7bJTmFRunvhBqAiBgI8LjhFqFDRIXfZ3iVHu
	5Eh+ltMxzrdXDxLYaaPcFFJGOwi9lwlfki8uE/SdAjKVZU+xqelE/eorAeMLle6Ilumj8vu2pgI
	xhIOjLC+qgtz7DF3NET1eXK3SHVSrxP2o28GmgCoglEYC8XbqwardzacNW5XkTVeLmfk3DxxLtO
	3JvgtvOesKAWjaaN2BuPfJ0jAtkQGwVC7OkojH7wNklJ6nJN+ynGQTClhehyHqTFnlhvS9U0akH
	1E=
X-Received: by 2002:a9d:6166:0:b0:864:46e2:1a3d with SMTP id 46e09a7af769-86647a3850amr1466532a34.26.1797665003915;
        Fri, 18 Dec 2026 23:23:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:11 -0700
Subject: [PATCH v5 6/8] dmaengine: sun4i: retain cyclic descriptors until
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-6-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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

