Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743377;
	b=2zoz9VJty/GkahtuduFM+DJHyf9r4Yhv3lIoysSj24QTn0HaIIGEYNeOLWnAomU5lai+
	 urZRU3g0IMr62nJM6JQgaChg7SScsfVYeQa7NJk7nWykO3kMwvqRJB23+ccQOnG353/fY
	 rR4QiB0QTnIsk5joemwvXXuJ23pysMvQzbc8MhIQzo20LY4x5YwxeCCsjf6wsopHPoRAR
	 shrads2vvuPhFhoj8MFncv3twQ8OK6mU7IA19Gs85+DEGWPtzG+Bx+VaXZqHBvlEvYv4Y
	 qM1HyMu9rxi2NJK/TjMWspfKN7/fAl3UyABnBInUkpyR0H2tD9W4rm9ivCGKMV1R/3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mV9kbe7hbe42+tMNS93O+Nyy8sxE6ZJN2AJpFwlm0Iw=;
	b=jdj8XweWxaM1ho8L/bfeF8DZuzu4aa1YmEOEVIcivbihKUPb3coK8Oi2gR5fsKpMPLmx
	 yTaYb2QIshuLF90F+fsSqi2ygMaFA996E2kwQBSLjq5j2+07H9PK8P5qVbwTzdiwPojHB
	 rNB0NG4jTjvDdsWfXvwUXjjTP4nkTgfaLnERthZMlZ3BQcUuhWZ+COdo88TEKF4oiIpsi
	 rz+MLzIbj/8zz8Lc+m3FXc+lq6cQzKt5a74GIVEaP1AYYrcfS3gHI3SD16CSMyKbcWfXW
	 daNQmiGLaTdJ5CdPrZe3DeB33xGJofpJcg5BL5SzTGFLr9Z+HUHRveGSc2XC+dxiNgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ3YCXcl;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44EE606A692
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A44EE606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ3YCXcl
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso521475a91.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743376; x=1797348176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mV9kbe7hbe42+tMNS93O+Nyy8sxE6ZJN2AJpFwlm0Iw=;
        b=HQ3YCXcllmKlg3HHKCXHnQIREjqTTriYwLnS4cndQwP9qOus4U6ML0t10rzeVX189e
         6VTYNktaREQ+y9T+eGyqmzBZAH3rQjVJgYVBxeUfv14/yiFLkGWVQ39VSYgIaTNBSzSZ
         9V3QMxkkz3J0ntaHLHURfuv03KY8vN3h9qG3cOn3VczspL18G9Qxz98iy+puqccW2TLl
         Meg241MYjDvme8YPUUh8C60faInJDHfEfxMJ8xpWjvFHeSExkt/XmNR4ECIo0FmBest5
         45je2tLtNEjE0tpG3yZewgsAlyk/5JhuUtasdC5WOPQKnphT9bOOTwc4LubLZ25eIbbA
         GJoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743376; x=1797348176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mV9kbe7hbe42+tMNS93O+Nyy8sxE6ZJN2AJpFwlm0Iw=;
        b=aLLwf+cA01FaDdB7f14v8IlR/NnCL/9Gc1hJZXYcT/moWfLiCIYr5gZln5SFk61PSa
         SJyCQHzR9oS+y6kKSZoOcLgJqRIN6sKz1qFhkqOmQd90PVInqqD6Kmw9jA/o4wwNCaOl
         ipAYTwY9fFqILgd7atJt9pJ/YdBZR0wAF9KjFBLrQDi9gZMe9hpHGcs+v2X4etYhUHlJ
         JYsvNThcAyV3CdA8UuMhSJ5uUQjAmTcOtA6cI6Y4D1S1J0/I3Qvtv8Lr0cFLf/PldT3A
         ZvN04PXCfRayAmeAYwXRkqWoCN5exiMr0eX8lAWswu53MOjfSqjD+1K+TgMxUR6wxkLx
         qGHg==
X-Forwarded-Encrypted: i=1; AL+hErHTlAgu4CLXU+yJ/AwUp3+1+M2HYxZQxAvFfqoKPogP0LUxqc3u5iXI+WzeDfxDFd7Pr8eFgxG/fbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHJtrXqCkub4h+4z9J4fYDBBj1w2eF5d7+KDXz8MHvjwq3qhLm
	G9EShugiNrPQBys1jB8eeLK472/OPn2XBbSOt53aaqAUbIWWzTEpAZc1
X-Gm-Gg: AZFdTZfxn7mppYpyUZUo/dOfeEI+11g/Xyu/L1K9hpgL4ShcDs20yJhjgL87y49ULS1
	40iY8nIzTS4xjjwGsetV09MhR52IJgRwX4rFJ1UcObaPvzlip+OZjnnEHBTp+kl4h6Ehyu5orqw
	cSE1LUTr9HdkpdBl9GJQAvbHIkDSFXYLxTVak1uZc1ERGmssQJrco9MoOlewDVbkP68WBORxNIP
	xCANo9iWRyz93NfMiNC8cDbfKbIfnVemN6B+IVey36Brglicup4zTyBR+bdi+6t2IbgSIaXS6wt
	aBwkjNt6xUVNhkikmfe4bMeWOmxr0bk/+LqvRKIocbsDN68EYsqO3icNN6jTj5IrtmlvhD4DeTT
	Dm4pvd+9N+WN+P4Abm2hsooxhHFjOtpLCSUN6NSLM86EohV/dMP8k9peZBfg93pk4EEmzRZrogr
	XD5bfTuJzszT0vVnFcuyc8N5MEqxcPeGneIhaq/yBUm5WtZhmRAmch1XBcGcFft9rCE01XAN/ZP
	vpQOgqq0v9P+zxMGv8IGQq7F+RIIMx/RWYtaYO+4l99i7h+Nrq5H3t1/f8c0k/2AgeMjjIbRiXa
	eyFNyiFrYPfOK0vWBrAO3cVWjbp5zr/iGhRNKFpmgHkOiDz8QTH/FQ==
X-Received: by 2002:a17:90b:4ece:b0:3ab:9c73:12e with SMTP id 98e67ed59e1d1-3b5e05678camr13007366a91.6.1796743375795;
        Tue, 08 Dec 2026 07:22:55 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:55 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Miaoqian Lin <linmq006@gmail.com>,
	Aniket Randive <aniket.randive@oss.qualcomm.com>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	Vsevolod Nevorotov <sevanevorotov29@gmail.com>,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v5 29/30] dmaengine: qcom-gpi: defer callbacks via vchan
Date: Tue,  8 Dec 2026 07:19:46 -0800
Message-ID: <f3b6a62918a0ceebf29ac0fb33ed2356134407c4.1796741956.git.allen.lkml@gmail.com>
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

Complete descriptors through virt-dma instead of invoking callbacks
directly from event processing. This preserves the transfer result for
the shared vchan BH, which invokes the callback and frees the
descriptor.

Because callbacks are now deferred, synchronize the vchan before the
channel ring is freed in gpi_free_chan_resources(), so a late callback
cannot observe a torn-down ring, and provide a device_synchronize()
callback so dmaengine_terminate_sync() waits for pending callbacks.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/qcom/gpi.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
index 665d8a0bbaf89..196c1971e5634 100644
--- a/drivers/dma/qcom/gpi.c
+++ b/drivers/dma/qcom/gpi.c
@@ -981,8 +981,12 @@ static void gpi_process_imed_data_event(struct gchan *gchan,
 		result.result = DMA_TRANS_NOERROR;
 	result.residue = gpi_desc->len - imed_event->length;
 
-	dma_cookie_complete(&vd->tx);
-	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
+	spin_lock_irqsave(&gchan->vc.lock, flags);
+	list_del(&vd->node);
+	vd->tx_result = result;
+	vchan_cookie_complete(vd);
+	spin_unlock_irqrestore(&gchan->vc.lock, flags);
+	return;
 
 gpi_free_desc:
 	spin_lock_irqsave(&gchan->vc.lock, flags);
@@ -1067,8 +1071,12 @@ static void gpi_process_xfer_compl_event(struct gchan *gchan,
 	result.residue = gpi_desc->len - compl_event->length;
 	dev_dbg(gpii->gpi_dev->dev, "Residue %d\n", result.residue);
 
-	dma_cookie_complete(&vd->tx);
-	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
+	spin_lock_irqsave(&gchan->vc.lock, flags);
+	list_del(&vd->node);
+	vd->tx_result = result;
+	vchan_cookie_complete(vd);
+	spin_unlock_irqrestore(&gchan->vc.lock, flags);
+	return;
 
 gpi_free_desc:
 	spin_lock_irqsave(&gchan->vc.lock, flags);
@@ -1992,6 +2000,13 @@ static int gpi_ch_init(struct gchan *gchan)
 }
 
 /* release all channel resources */
+static void gpi_synchronize(struct dma_chan *chan)
+{
+	struct gchan *gchan = to_gchan(chan);
+
+	vchan_synchronize(&gchan->vc);
+}
+
 static void gpi_free_chan_resources(struct dma_chan *chan)
 {
 	struct gchan *gchan = to_gchan(chan);
@@ -2019,6 +2034,9 @@ static void gpi_free_chan_resources(struct dma_chan *chan)
 		gpi_reset_chan(gchan, GPI_CH_CMD_DE_ALLOC);
 	}
 
+	/* drain deferred completions before the ring goes away */
+	vchan_synchronize(&gchan->vc);
+
 	/* free all allocated memory */
 	gpi_free_ring(&gchan->ch_ring, gpii);
 	vchan_free_chan_resources(&gchan->vc);
@@ -2288,6 +2306,7 @@ static int gpi_probe(struct platform_device *pdev)
 	gpi_dev->dma_device.device_prep_slave_sg = gpi_prep_slave_sg;
 	gpi_dev->dma_device.device_config = gpi_peripheral_config;
 	gpi_dev->dma_device.device_terminate_all = gpi_terminate_all;
+	gpi_dev->dma_device.device_synchronize = gpi_synchronize;
 	gpi_dev->dma_device.dev = gpi_dev->dev;
 	gpi_dev->dma_device.device_pause = gpi_pause;
 	gpi_dev->dma_device.device_resume = gpi_resume;
-- 
2.43.0

