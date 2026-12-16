Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398767;
	b=RJnBgVb1Udryyc0zvVawNNA/NI+V1xR2RV3/6wv984rAkCE8M2HVxByenql4rHJPy2NR
	 XtebgVuj6ke5blzJHI5TsWaz5NvO9v7UoV2SVZauuQ3qXWlRsK13QuWBSZGranazHzaHb
	 VtJ5kEvnoMV9kuN55aUYtW/yefEYellrGtrps5y+AQPw5J6k9iLzHwPYA45Skn3HLyMwE
	 yOauVL1yd5yT0yK4qlre2Jz/azSWqOhZjjNhlacUPvJ17C7Dr7+Gujygjl5lXVj240y+7
	 5vr/EHnjUlKZeQ+kqqUfMu2Nt7MHaGhkr80u85YvqrtltbVvrP6dUGnFbQMi6kjTQ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pQbaCYmoHw9nTjTJpjMpIDwBo4gUdDfKVoP1JX0uPrE=;
	b=x74BrFwJtC23BQnMwdXwK43PWP8mEqfIRHdQcLx+hRnAEm3J+cDFyGG9HCiKxxkMiHGP
	 ga5qmjJnJ3y8YwM/B4Tr9tMTbu1FrKTWTa7VAeli0pqs2awieJ6Anh3qcLJX+GLX3GQV8
	 zLoMUUEYPSRG2Vj9iJ6bNbVznARpipTKyX0JtpD1RvWvonUoSRuHqfifoU852VqsCqnTk
	 60j4CYVfpe4/Ep93t/jl/rqDcQn8TlBQx1tUx1hm6viRrH5qjaCvBMxlQYAVmS93GIZ2V
	 7drYvA79HgO6leO6kwEGlchsqYPAYBWGXKS0Q5dmvgt5Fo1NBYlae5llDkcL0izxQMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RN3Sh/fN";
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5465C60A2631
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5465C60A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RN3Sh/fN
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-865e37abe77so990608a34.2
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 21:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398765; x=1798003565; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQbaCYmoHw9nTjTJpjMpIDwBo4gUdDfKVoP1JX0uPrE=;
        b=RN3Sh/fNEQu7pBdT5+PcqESqFafsAXDRmDHWLyyAH9SSt33bM5+3ugcG8UApfxfOa/
         y0bzSXxjyFsTJlYA8bsYIIe2KPlh6govEfjjXg239J2SgU8B5YgyW/Y8SaPOkyUcbNdV
         ivPbfB9YLvAiC8H27cuXBT5q8Cwno9JCVKKm5ofP+Irx3VTnVQnbXXtq+JDhPNqYJ8U3
         UPIRQ51UJFjxRg2Y7eLiNZMA4nBjISMklcVAe7BM5+wc57DjKrYwJVF7N91F+sEMS6ez
         KDpeBJ9Z4Y1gyTN4vIg5Ee/Pt1l+gngRsOG+83j7tka3ve/voKQLJHfYmm3ZOjvdD8Un
         I1Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398765; x=1798003565;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pQbaCYmoHw9nTjTJpjMpIDwBo4gUdDfKVoP1JX0uPrE=;
        b=j+GhBHTBV76W9cC4n9U5IdAPGWfMPnzLdEvTe9CVYZ4Kjs6WW9XgvdPlZ6tYljU6hq
         fmmZfFhq98P0hgE4gdbBR/GlUDM2MZrfCn7q7apiYYG1U79X03R/7DgCT77nvBfDwwbX
         /cCloml8AuClcK54dybGUNGVRdiTbDRxDQ/mnZHnhRVcqP5gjhniucawB+CXIehn/gHk
         XYLQuCY59IGjoMpYVT0THZZptseXEDChzFbjfAa/V6wJsn+T5hETYKtqqETrtdd2dG1t
         M2Svd1LUXjIGxp6gEHb6qHtyZy8Fxfzbh2ztBhfoAKWgmm1CLl8aUaX0g2MjhnNKUZ4m
         lnQQ==
X-Forwarded-Encrypted: i=1; AL+hErGShT7oR0ywg58+y/sN1YoogIQ1emc6fRdNIfWK3o9bUOvTMbLRzl9fVd+/5OjIPk0vM0NX0sSo2J0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtcmmiceGAtrcmVXeTMP8HQycaZ7PDIAy0uCmnNf7gKYElnyf4
	SVoN9QnjMf4f27+S70omM3p9Fm96gYJy8cIiZNMxWIBjMXu7vHWSjOJP
X-Gm-Gg: AZFdTZcyeyHW00WCjg3UkoA46fuN6EFPXFkOIxU3WxakyN97agl2dB1t6dwedHf5yDV
	vvBYActKpAWgpDG8DcGEy+V/QGv61QlPcasEAaVLq8p/n/Yb9BaqCITUZEqCSv8PqT0dYk7EAu3
	C+GVkwF4ULQXudN8jzcKY2EisOigXgNJzwXwB+re0upFCpfrRLGlXxwY59OfiSEUM+17bH89cUj
	j5oDD5bgRphhc5qeo97owDVeJ0G7i6oHRZLnd7QFIS2JKdsUQv4SPkiLkmboj622rm0IJTWdjR2
	k++ZQB9SS//vVXpmC4mvGM6CDyIzOv6LQADDZzFwGw1CWF6u/ynbd97Vj0nYKx60AAyo6/tB8p3
	g2sRHRNBiY1rU8MVVXAjCY9+UlZ0TqUt0ijVdf1ylSVXJYe+7KLSfCeJBCFsyE6B6mv+CPelIWI
	p1NMW8MLk6OqL3yvNSABnouJHyFIzXWhfxVQoPx4jpJDTNdSJF/WN7+Uw8TFXd7AJ90/G3QBXWK
	/2afoquV/M4iupCzZ3WnVinK372M0L+JKjYtSrF2u/i+8v+yzqD5mb52jdPmAV3HxNaOuEpL/cR
	ntCmnAkof5J5F/dmgBoa7nXmsFRNOdDBHzs/1JR7t1gIruRVhPo8u3YrJbW33dfNIVZmze1FExR
	ZISYE2s/Ck/crJ20akgH+qg4g4uZvdYbRu1OkHKf7m9MDVYUwEW8qs+64hr8Q0QVT5rTnuY2Thn
	mQ7dJWgayC4QrhrgKZ+XfSvLtc51rLx0tbTyCkMJBdsKvAl288OwTRldoquXYWvMwzoTJuVcC/Q
	3WLyA==
X-Received: by 2002:a05:6830:a216:10b0:866:1c15:a467 with SMTP id 46e09a7af769-8661c15a63cmr791506a34.16.1797398765126;
        Tue, 15 Dec 2026 21:26:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:26:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:25:01 -0700
Subject: [PATCH v10 9/9] dmaengine: dw-axi-dmac: guard shared IRQs across
 the controller lifetime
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-9-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

An interrupt from another device on the shared line can run the handler
before the DMA channel devices exist or while the register clocks are
off. During probe the device is runtime-active before DMAengine
registration finishes. Conversely, the controller can already signal an
interrupt during resume, before the PM core marks it active. Runtime PM
status alone therefore cannot tell the handler when it may touch channels.

Mask the controller and clear stale channel status before requesting
the IRQs. Keep the global mask in place until DMA registration returns.
A transfer that completes during registration leaves its channel status
pending and is serviced when the controller interrupts are enabled.

Serialize the hardware mask and handler readiness under a chip lock.
Mask the source before withdrawing the handler and prevent a handler
already processing channels from re-enabling it on exit. Drain each IRQ
before disabling the clocks. This also covers forced system suspend and
lets removal leave an already suspended controller powered down.

Fixes: 1fe20f1b8454 ("dmaengine: Introduce DW AXI DMAC driver")
Closes: https://lore.kernel.org/r/sashiko-outbox-216269@kernel.org/
Link: https://lore.kernel.org/r/sashiko-outbox-219846@kernel.org/
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 119 ++++++++++++++++---------
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h          |   3 +
 2 files changed, 81 insertions(+), 41 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 676b6a277600..92ab4953243d 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -277,6 +277,7 @@ static void axi_dma_hw_init(struct axi_dma_chip *chip)
 	for (i = 0; i < chip->dw->hdata->nr_channels; i++) {
 		axi_chan_irq_disable(&chip->dw->chan[i], DWAXIDMAC_IRQ_ALL);
 		axi_chan_disable(&chip->dw->chan[i]);
+		axi_chan_irq_clear(&chip->dw->chan[i], DWAXIDMAC_IRQ_ALL);
 	}
 	ret = dma_set_mask_and_coherent(chip->dev, DMA_BIT_MASK(64));
 	if (ret)
@@ -1167,8 +1168,11 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
 
 	u32 status, i;
 
-	/* Disable DMAC interrupts. We'll enable them after processing channels */
-	axi_dma_irq_disable(chip);
+	scoped_guard(spinlock_irqsave, &chip->irq_lock) {
+		if (!chip->irq_ready)
+			return IRQ_NONE;
+		axi_dma_irq_disable(chip);
+	}
 
 	/* Poll, clear and process every channel interrupt status */
 	for (i = 0; i < dw->hdata->nr_channels; i++) {
@@ -1189,8 +1193,10 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
 		spin_unlock_irqrestore(&chan->vc.lock, flags);
 	}
 
-	/* Re-enable interrupts */
-	axi_dma_irq_enable(chip);
+	scoped_guard(spinlock_irqsave, &chip->irq_lock) {
+		if (chip->irq_ready)
+			axi_dma_irq_enable(chip);
+	}
 
 	return IRQ_HANDLED;
 }
@@ -1384,17 +1390,39 @@ static int dma_chan_resume(struct dma_chan *dchan)
 	return ret;
 }
 
-static int axi_dma_suspend(struct axi_dma_chip *chip)
+static void axi_dma_start_irqs(struct axi_dma_chip *chip)
 {
-	axi_dma_irq_disable(chip);
-	axi_dma_disable(chip);
+	guard(spinlock_irqsave)(&chip->irq_lock);
 
-	clk_bulk_disable_unprepare(ARRAY_SIZE(chip->clks), chip->clks);
+	chip->irq_ready = true;
+	axi_dma_irq_enable(chip);
+}
 
-	return 0;
+static bool axi_dma_quiesce_irqs(struct axi_dma_chip *chip)
+{
+	scoped_guard(spinlock_irqsave, &chip->irq_lock) {
+		if (!chip->irq_ready)
+			return false;
+		axi_dma_irq_disable(chip);
+		/* Flush the mask before withdrawing the handler. */
+		axi_dma_ioread32(chip, DMAC_CFG);
+		chip->irq_ready = false;
+	}
+
+	for (unsigned int i = 0; i < DMAC_MAX_CHANNELS; i++)
+		if (chip->irq[i] > 0)
+			synchronize_irq(chip->irq[i]);
+
+	return true;
+}
+
+static void axi_dma_power_off(struct axi_dma_chip *chip)
+{
+	axi_dma_disable(chip);
+	clk_bulk_disable_unprepare(ARRAY_SIZE(chip->clks), chip->clks);
 }
 
-static int axi_dma_resume(struct axi_dma_chip *chip)
+static int axi_dma_power_on(struct axi_dma_chip *chip)
 {
 	int ret;
 
@@ -1402,8 +1430,8 @@ static int axi_dma_resume(struct axi_dma_chip *chip)
 	if (ret < 0)
 		return ret;
 
+	axi_dma_irq_disable(chip);
 	axi_dma_enable(chip);
-	axi_dma_irq_enable(chip);
 
 	return 0;
 }
@@ -1412,14 +1440,23 @@ static int __maybe_unused axi_dma_runtime_suspend(struct device *dev)
 {
 	struct axi_dma_chip *chip = dev_get_drvdata(dev);
 
-	return axi_dma_suspend(chip);
+	if (axi_dma_quiesce_irqs(chip))
+		axi_dma_power_off(chip);
+
+	return 0;
 }
 
 static int __maybe_unused axi_dma_runtime_resume(struct device *dev)
 {
 	struct axi_dma_chip *chip = dev_get_drvdata(dev);
+	int ret;
 
-	return axi_dma_resume(chip);
+	ret = axi_dma_power_on(chip);
+	if (ret)
+		return ret;
+
+	axi_dma_start_irqs(chip);
+	return 0;
 }
 
 static struct dma_chan *dw_axi_dma_of_xlate(struct of_phandle_args *dma_spec,
@@ -1566,6 +1603,7 @@ static int dw_probe(struct platform_device *pdev)
 	chip->dw = dw;
 	chip->dev = &pdev->dev;
 	chip->dw->hdata = hdata;
+	spin_lock_init(&chip->irq_lock);
 
 	chip->regs = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(chip->regs))
@@ -1619,10 +1657,6 @@ static int dw_probe(struct platform_device *pdev)
 		vchan_init(&chan->vc, &dw->dma);
 	}
 
-	ret = axi_req_irqs(pdev, chip);
-	if (ret)
-		return ret;
-
 	/* Set capabilities */
 	dma_cap_set(DMA_MEMCPY, dw->dma.cap_mask);
 	dma_cap_set(DMA_SLAVE, dw->dma.cap_mask);
@@ -1661,26 +1695,30 @@ static int dw_probe(struct platform_device *pdev)
 	dma_set_max_seg_size(&pdev->dev, MAX_BLOCK_SIZE);
 	platform_set_drvdata(pdev, chip);
 
-	pm_runtime_enable(chip->dev);
-
-	/*
-	 * We can't just call pm_runtime_get here instead of
-	 * pm_runtime_get_noresume + axi_dma_resume because we need
-	 * driver to work also without Runtime PM.
-	 */
+	/* Power up explicitly so probe also works without runtime PM. */
 	pm_runtime_get_noresume(chip->dev);
-	ret = axi_dma_resume(chip);
+	ret = axi_dma_power_on(chip);
 	if (ret < 0)
-		goto err_pm_disable;
+		goto err_pm_put;
 
 	axi_dma_hw_init(chip);
 
-	pm_runtime_put(chip->dev);
+	ret = axi_req_irqs(pdev, chip);
+	if (ret)
+		goto err_power_off;
+
+	ret = pm_runtime_set_active(chip->dev);
+	if (ret)
+		goto err_power_off;
+	pm_runtime_enable(chip->dev);
 
 	ret = dmaenginem_async_device_register(&dw->dma);
 	if (ret)
 		goto err_pm_disable;
 
+	axi_dma_start_irqs(chip);
+	pm_runtime_put(chip->dev);
+
 	/* Register with OF helpers for DMA lookups */
 	ret = of_dma_controller_register(pdev->dev.of_node,
 					 dw_axi_dma_of_xlate, dw);
@@ -1695,6 +1733,11 @@ static int dw_probe(struct platform_device *pdev)
 
 err_pm_disable:
 	pm_runtime_disable(chip->dev);
+err_power_off:
+	axi_dma_power_off(chip);
+	pm_runtime_set_suspended(chip->dev);
+err_pm_put:
+	pm_runtime_put_noidle(chip->dev);
 
 	return ret;
 }
@@ -1705,22 +1748,16 @@ static void dw_remove(struct platform_device *pdev)
 	struct dw_axi_dma *dw = chip->dw;
 	struct axi_dma_chan *chan, *_chan;
 	u32 i;
-	int ret;
-
-	/* Enable clk before accessing to registers */
-	ret = clk_bulk_prepare_enable(ARRAY_SIZE(chip->clks), chip->clks);
-	if (ret)
-		dev_warn(chip->dev, "failed to enable clocks before remove: %d\n",
-			 ret);
-	axi_dma_irq_disable(chip);
-	for (i = 0; i < dw->hdata->nr_channels; i++) {
-		axi_chan_disable(&chip->dw->chan[i]);
-		axi_chan_irq_disable(&chip->dw->chan[i], DWAXIDMAC_IRQ_ALL);
-	}
-	axi_dma_disable(chip);
 
 	pm_runtime_disable(chip->dev);
-	axi_dma_suspend(chip);
+	if (axi_dma_quiesce_irqs(chip)) {
+		for (i = 0; i < dw->hdata->nr_channels; i++) {
+			axi_chan_disable(&dw->chan[i]);
+			axi_chan_irq_disable(&dw->chan[i], DWAXIDMAC_IRQ_ALL);
+		}
+		axi_dma_power_off(chip);
+	}
+	pm_runtime_set_suspended(chip->dev);
 
 	for (i = 0; i < DMAC_MAX_CHANNELS; i++)
 		if (chip->irq[i] > 0)
diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
index b18c9880711a..80e4632c0d55 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
@@ -14,6 +14,7 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/dmaengine.h>
+#include <linux/spinlock.h>
 #include <linux/types.h>
 
 #include "../virt-dma.h"
@@ -70,6 +71,8 @@ struct dw_axi_dma {
 struct axi_dma_chip {
 	struct device		*dev;
 	int			irq[DMAC_MAX_CHANNELS];
+	spinlock_t		irq_lock; /* Protects irq_ready and the global IRQ mask. */
+	bool			irq_ready;
 	void __iomem		*regs;
 	void __iomem		*apb_regs;
 	struct clk_bulk_data	clks[2];

-- 
2.53.0

