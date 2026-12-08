Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751656;
	b=QgfdH71DboiFr9PAZ2e0yNOzL3kYsjZZDJDLT8/M4MnQQjJPUZChtJaBNYylxRxZBPql
	 w8BJ/qFY/H02FwOEcoKncJaexyoFaOokOx9QgpJ6PDjxYBGGoaouLZ0YWy2eAdmYeg1hq
	 0+X5BDFvNJPA16U6BR7/LkDvTYcOUtkHLBFYoumbx/y1y1wjLlZV8ju58PtRAmTqp3yjn
	 7nsr6HFl1AAoz8CZUrU7Etz59+aWnWJMHomSwMB3ThmITUFkHT5VKXCkURttg9f15ffDz
	 gHNj7ANsnE1A8yHFAaV5R4RCDgijztN4yUciUvNGqZ578VEh7TSfb1qNj9zGnX0fd1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U+6eMo3y/GZoPEDAMwACA6lIedbFRC8n504HHMJscC8=;
	b=xH1hZIstyJSGCvDltzJraG+wovVkq8uL9OsvzQ5UcbEeIfk1eBJnVNtcjxW7nUdd6NOf
	 Xyapnve/FroPtmKnreCTV6DJFEG5erp96cLFMqeFsRB+HW4EnDDYajNW6eceakyjG8pG1
	 umkDpnOCDG158UNEY/uk+TVuXWA9WUEh4XJxTlFP6ghkYOxVtaxjL6YgYhXZYvjiZBqe8
	 w1+aW+9BfosLdSWUpbJ9wlRloReOU3oCvP0sGkeH1P70Rw4gnWlOWynRnddgeRlY+pAsU
	 EoX/WLQsePj0D2dZczC1o/WZQgMl9lt4oLlA8bEEYUhfYGuLz159ZTZjhDVIvtVWk2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylhOHs1H;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC5A606A687
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 17:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FC5A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylhOHs1H
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04e3bf46dso820675ad.2
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 09:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751656; x=1797356456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+6eMo3y/GZoPEDAMwACA6lIedbFRC8n504HHMJscC8=;
        b=ylhOHs1HY1iOkGJV8IPniu3he+zJH2059RKPjKB4L1TxDuc6tVVR9Ob9hoU/0NrkmE
         EQJ2jkVJ3FecDla08++TWwOGxr6IDdD9rPx1k27DKQWWYScIDo35PlVHJZET2oRzMxyu
         efdsg49JI7+jT2szLKXtqDbzgqIXTAot7B6fDwSjzChm9u9H26nfHTICVVNTCX0Nvb4S
         e8iKJlEffDlf3lx4N/wRVYCSQHl4fEFlw4UwpEJ1/H247i2sW5MCoP1Uzadh1IE2pL9l
         35gs9E1LdML+vPTIZ+jQScGELPEWWdAsJZF165pKw5ES6BZqdwoYJ6RBUKVTHvc/ZJAk
         jftw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751656; x=1797356456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U+6eMo3y/GZoPEDAMwACA6lIedbFRC8n504HHMJscC8=;
        b=qIQlG6k3bwEIieyG0HQY+LC6rEE4fnWteKSFJiZy1Vlpk1PKy7s98ipnAD/qn9gD4G
         lk20TiE9m+PYlFf7trBraPPVb+wdlR9d4uNQnlxTdwjREARQkLKSJ6VpKIWE7cvP5TDW
         ABhEKa+j4O02loLYALm3IfkYm2UtorEk05me2icj/6AlI8mpFf8RAcDtSH+d/I26h9HK
         QO31WwjZXC8LNRKxdEokxW4OMk/fDlnCZrim4HOgQJ+2A2FJpVIeAoTG3GNo2J04Uioq
         lJzz4Ihokpdl9wPNg2eO5Qkj2FIGoetBG/38zSTiUPGsWjn1qg2fcFk6DeGp5DMyy0j6
         iXPA==
X-Forwarded-Encrypted: i=1; AL+hErEP+zahVK80PNnppAlRbMst1uBonKjeYTzeK+MPAGS4Aiy6XyjMtt7GQ7fNxnwla/A0cM+91joFBX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFI1k9RCkucJe7V/pTwGQ6uqtSKda1rdh0GX/Gw1ArT+8uao1O6
	oCjQCQSbN+wHidg50/gfJshguHVRMdb6tVH45YoZJIqOaz4VTw/aGhklN/ds
X-Gm-Gg: AZFdTZfLlTuRxsRvNjkJSMCL1kXQBbwb7tzuC9aawxFUsfq6LoyyfrFKn9Pz5G/AKls
	M/KfapgGsSlR/ntGhGxHGT2e9cMdSyBGpI3DH0ufWLqdW2m9olzjtHObnHa5raM8AoOv+OPCBmv
	Jpf19pJeERAg0v0xu2PcokYd5cQiSY1Tm0altnvMDEl4XqFxtZchb/YhGuFGLawNqaU41iKaIB2
	lChHXNLy5/EL0KnHbYpYX9wejtMcEjc8erOfBknzEu2+bysOdD16vBj9Kyfm8/vpbPT4xta+MLp
	+myk/qtP1aVYSX4NBZ3ll1LHa6xLy81VWxWyYxrjenSO/ihl9iASpmrDeVVNC413KrTDOfRIuIH
	hkOiMpo9xgg03fE7dFKh9vOJpjYQS2O+Kjto6cPXzvoCZFMk3BghVmqztMPZMTSJA+cYnh8TEFL
	nBMYoADXVgmwpEZfv08hhJPhsoWj0F7P5RBakd6EeE19j2kbY51CQVZcyKjZcgm/ewiP8rA5Z5Q
	TCtlrryUR7DRWT36DtUARcjYdjrRJkHH56sMYFXoGxL5Qdawvd30W8MUWxMugFaSQeC2w2ZrzrX
	Ssc/OBQIS80SzdWVlqI+tD+o8m/QC/PA/piMczLczR4oe3u0yc0Tw+Qu2WTZ06gNT8sb
X-Received: by 2002:a17:90b:3a48:b0:3b3:c930:35c7 with SMTP id 98e67ed59e1d1-3b86f38ca9emr309229a91.27.1796751655730;
        Tue, 08 Dec 2026 09:40:55 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:55 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/3] dmaengine: ti: edma: Clean up channels after dma_async_device_unregister()
Date: Wed,  9 Dec 2026 01:40:46 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.2@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
References: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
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

edma_remove() calls edma_cleanupp_vchan(), which takes every slave
channel off ecc->dma_slave.channels, before it calls
dma_async_device_unregister(&ecc->dma_slave). The unregister finds the
channels only through that list, so none of the slave channel devices
is unregistered: the dma<N>chan<M> class devices stay in sysfs, their
chan_dev->chan still points into ecc->slave_chans, which devres frees
after remove, and their per-CPU counters leak. Once root unbinds the
driver, any local user who reads the in_use, memcpy_count or
bytes_transferred attribute of such a channel reads freed memory, and
a rebind fails because the new channel devices get the same names.

Call edma_cleanupp_vchan() after the DMA devices have been
unregistered, as commit c9c59da76ce9 ("dmaengine: fsl-edma: cleanup
chan after dma_async_device_unregister") did for fsl-edma.

Static refcount analysis identified the problem. An LLM assisted with
code review and patch drafting.

Fixes: f4e0628ba37a ("dmaengine: edma: kill the tasklets upon exit")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_OF=y, CONFIG_DMADEVICES=y, CONFIG_DMA_ENGINE=y, CONFIG_DMA_VIRTUAL_CHANNELS=y, CONFIG_TI_EDMA=y (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinds the edma device through sysfs (or removes the module); after that any local user can read the 0444 channel attributes.
Allen's DMA bottom-half conversion also touches this driver. It changes
how bottom halves are stopped and leaves channel unregistration order
unchanged.
https://lore.kernel.org/r/89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com

 drivers/dma/ti/edma.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/dma/ti/edma.c b/drivers/dma/ti/edma.c
index b44af93f912c..cd457b33c965 100644
--- a/drivers/dma/ti/edma.c
+++ b/drivers/dma/ti/edma.c
@@ -2569,13 +2569,12 @@ static void edma_remove(struct platform_device *pdev)
 	devm_free_irq(dev, ecc->ccint, ecc);
 	devm_free_irq(dev, ecc->ccerrint, ecc);
 
-	edma_cleanupp_vchan(&ecc->dma_slave);
-
 	if (dev->of_node)
 		of_dma_controller_free(dev->of_node);
 	dma_async_device_unregister(&ecc->dma_slave);
 	if (ecc->dma_memcpy)
 		dma_async_device_unregister(ecc->dma_memcpy);
+	edma_cleanupp_vchan(&ecc->dma_slave);
 	edma_free_slot(ecc, ecc->dummy_slot);
 	pm_runtime_put_sync(dev);
 	pm_runtime_disable(dev);
