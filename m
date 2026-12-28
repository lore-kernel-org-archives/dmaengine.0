Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491694;
	b=YeL9VZNu8TTVfBJ2JKTBQoZzfi4dA6WN5cOAW5ZdldO9getjDbYfAp5eqvUC41fHW7o/
	 L7S0KsVz9IJq7CF7WJ743oNQ1P6gdDm6qksUr+n57bGwmN5tnuvwcUcmigXgAACMQxuNr
	 /vM8vqWG4glwCHUUZ5eDwu5+/QIvWiKFNgGQubfSiZ7fipR3lVLR1/ELUtmZv5CY4bx8S
	 6mqRJM6w1K7dK3+l1r+C/kkRSG84oxoyiUqN99vYNtucvBGWAo4ypJLjxX2VHUAll9GQI
	 dEGb28DdEv+VIEDCSzMYfg2+Bj0t2+/nGy8PpcJmp6NHJ4brU4rBqPuXYWmg3UFPJig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fKgm1lhiaxVGIbxpEuaFnIV1j0Ze+mKjN2rvKKRp/4w=;
	b=31BZL0Ju8oZkdhqCYT48K4P/h0bo3nGkSP/dn+xFsJUtFMnXe/ZEJsnZq5eCw8gZ7Qeh
	 e6EUu4V/3vVW9uyWUsav6gScRfQax5fhbAxqrsVj0D2hyX9D6RzT2NsN8dthemM/nfY/g
	 tGRob9IaFm/YDOi8NjTZ9RFcMtRP2K3ZSxoPOPyRDhae32J8f304jUXS0OM+HqQUF/v6u
	 KQqDxOo44pkuznJ0WZfgDi2kWUErH/YgAzgvYSQDhv7neO+d9a8aeLxp54QX+4AHPh8Qd
	 pWzOGyzHpduEpJu3K1oD4KurrqDJcusG/fPSqzSwBOgTTFC+vbyspkNaaVMNbWDeTUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFDY4r59;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2345B606A6B1
	for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 21:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2345B606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFDY4r59
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-721a72788bcso1787535eaf.1
        for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 13:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491693; x=1799096493; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fKgm1lhiaxVGIbxpEuaFnIV1j0Ze+mKjN2rvKKRp/4w=;
        b=WFDY4r59YooaCKJtCvZ8MG0OrtjN8flx0ctCaO8xBobW0h4cVbE41EpTAQVNiTotH2
         o/a/Y75oDD3yY8THGRjgP9a9q9ILxR90o4DQWhU5/QqUNIfbCmhOUQ8tZEKdlc7qYQTe
         5tL5Fq+PFixDJYf38rHRAF8SoPOv8I9SMsUfRE1jzQ79GjEAB1mVaOuwqWkLaAG0EQJD
         04fBQRL2ElDG1PtOWskyoFHbSdWhSZ19HM/QAYmoxi/TefSnCYg5RAd/+n+f61j0kBgv
         ZbYRlYXSKmpUF3mGEbEn41D66QWDVThrKP3+38BnrVSTCK6RjONdUgmwEiNcTht9ORiY
         6WCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491693; x=1799096493;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fKgm1lhiaxVGIbxpEuaFnIV1j0Ze+mKjN2rvKKRp/4w=;
        b=mWhKEdCyV4x2B2aR6fpLQpq5Iw6kE11bmw1jp0+XUMN/YnDZc4IvH6afLcY5h/wOxl
         3mwJ5kDgoEqDE0oX/kNqagMa4jZG8BG4LQG7Q19yIYWvjGho/vMMlqmiJDdb+GPU21yl
         aJcrQ8Lhcl2HDM75NqHwr1YhdfCjYS0hyhznT3V0mo3VcxlmHL1MHkElrhWIDbox9+QW
         R9oHXYAq7ytvObaR5JsqIs1YtZvnuqwB5nh+GTUUxqH2ASUF/UhvkVx5zU72RrGselIV
         /ZwDRgEUFIh4pZhvAfYXlaWpzujGqHDayTOTZxs5A8iQE5zsm9OQBLeFaRoiI2AKkF4b
         7ALQ==
X-Gm-Message-State: AB4q+uFciWRkt9ELJcG4H2qP0OLGZ2htpP0Ur7ygy9fHDv0fnl5NF3El
	YRl1Te9gkyrse0dC+F1MpxZmaBpdt7qWYgAXgRMt0DXn2/bH5+siAU84
X-Gm-Gg: AZFdTZcLu4LoGqMvxy2OStisHQIuFiX1Nw/ZrW7wSRksQNUUtnswne5d4xds82RHj3l
	hiEd7SHnGjS0jZlCFw2U+16gjVpIKGM/cHZxrfs+9RucfQEMjYpSVJAFaP8X0choLpw+o05X55B
	xS5jEWN9nUwXFfDUO4zdn042WA/2vyTbHP6KmUZTPdimm21wOWTrCgeBxglJn+lt5csanidBLNo
	G9XmjSfPclqdOxpnA1yWI93aSKgv8t4tdKEUXGQ7Hmi5J9tt+LmC6DPoWHuOLRqYMGxTZj39+7b
	cAm3bh1t5QFmn+ct8rQaBQuoOIXjEqyLPgjAaexpyivhPBMdV8uDJ0Vq2X2+vqn7zncoVFr0Gkz
	vjO2G35vk7CB+IFt/PhoKlSkHA/OwVBjpK+A8vI/wt44MFPBANBv69KbhG1QbjsVmTO+Zugr3QM
	/W5nqzZhIW4c/YyRLSKXN9QnFlb3WoOOgl9fnEQK97i3ETGOSTSzyPY+XYQ6hrjQcejuuSDAJd9
	I2QC5mYyhZmdm7kYDpHSUNv/UooaTJ/H+ZgidbXf+lSXDIHOzXIfE0g6rZxOf+XSOVBAC3GMla5
	6s+yq+ggltQrFha4kVcYekGWhnTeK7UCWnSwKTOffS0QUZTGpiFmmRW4gZcNmoj6CZCtgwFs/+T
	Bqy+eJ169mU21pO3ZXpMRelu0wCn5IwGCg/stJFutECvbEJEJfq4ipnZ81jqxxnNg676Mt1CEsS
	L+gLZnxqVX0caI3qOEEK7yHgWvAxc4PnLGpM2KPA00Mt2Aquo0JYYJmSwob9Pm2x4GO8BWuYFBn
	cM+
X-Received: by 2002:a05:6820:a290:10b0:6d7:a13d:fd7b with SMTP id 006d021491bc7-73ac40fa88amr10671969eaf.28.1798491692984;
        Mon, 28 Dec 2026 13:01:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:03 -0700
Subject: [PATCH v6 7/8] dmaengine: sun4i: retire interrupt state before
 channel reuse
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-7-1d58e487b30a@gmail.com>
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

When an IRQ handler samples pending status just before a physical
channel is terminated and reassigned, it can attribute the old event
to the new owner and complete the new transfer prematurely. A stale
half-transfer bit must not queue a callback for a cyclic contract
that did not enable half-transfer interrupts. Releasing a completed
channel before masking and clearing its interrupt state can also let
old cleanup disable interrupts for its replacement.

Recheck each pending bit under the owning virtual channel's lock.
Acknowledge half-transfer and cyclic end events under that lock, but
queue half-transfer callbacks only for contracts armed for them.
Clear the cyclic end bit before programming the next transfer so a
late acknowledgment cannot clear its completion. These per-event
register reads and writes can delay audio DMA restart, especially
when several channels interrupt together. A cyclic-only pass no
longer needs to read and rewrite the interrupt enable register.

For non-cyclic completions, keep the physical channels reserved until
the end of the interrupt pass. Mask their half- and end-transfer
interrupts and clear their pending bits in one batch under the device
lock. Flush the write before releasing any channel for reuse. On
termination, stop the DMA and retire the channel the same way.

Claim and arm a physical channel only when a virtual channel has work
to start. Clear any masked status from its previous owner before
enabling interrupts for the new transfer. The enable-register read
also flushes the pending-bit clear. This avoids repeatedly claiming
and releasing idle channels during IRQ redispatch.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 155 ++++++++++++++++++++----------------------------
 1 file changed, 63 insertions(+), 92 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 8363ecd04ba8..79a6a88b4889 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -99,6 +99,8 @@
 /* General register offsets */
 #define SUN4I_DMA_IRQ_ENABLE_REG		0x0
 #define SUN4I_DMA_IRQ_PENDING_STATUS_REG	0x4
+#define SUN4I_DMA_IRQ_HALF(n)			BIT(2 * (n))
+#define SUN4I_DMA_IRQ_END(n)			BIT(2 * (n) + 1)
 
 /* Normal DMA register offsets */
 #define SUN4I_NDMA_CHANNEL_REG_BASE(n)		(0x100 + (n) * 0x20)
@@ -310,7 +312,8 @@ static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 }
 
 static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
-						  struct sun4i_dma_vchan *vchan)
+						  struct sun4i_dma_vchan *vchan,
+						  bool half)
 {
 	struct sun4i_dma_pchan *pchan = NULL, *pchans = priv->pchans;
 	unsigned long flags;
@@ -330,9 +333,19 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 
 	spin_lock_irqsave(&priv->lock, flags);
 	for_each_clear_bit_from(i, priv->pchans_used, max) {
+		u32 mask = SUN4I_DMA_IRQ_HALF(i) | SUN4I_DMA_IRQ_END(i);
+		u32 irqs;
+
 		pchan = &pchans[i];
 		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
+
+		/* The enable read also flushes the pending status write. */
+		writel_relaxed(mask, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+		irqs = readl(priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
+		irqs &= ~mask;
+		irqs |= half ? mask : SUN4I_DMA_IRQ_END(i);
+		writel_relaxed(irqs, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
 		break;
 	}
 	spin_unlock_irqrestore(&priv->lock, flags);
@@ -340,16 +353,26 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 	return pchan;
 }
 
-static void release_pchan(struct sun4i_dma_dev *priv,
-			  struct sun4i_dma_pchan *pchan)
+static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 {
+	/* Each end bit is immediately above its half-transfer bit. */
+	u32 mask = end_irqs | (end_irqs >> 1);
 	unsigned long flags;
-	int nr = pchan - priv->pchans;
+	u32 irqs;
+	int bit;
 
 	spin_lock_irqsave(&priv->lock, flags);
 
-	WRITE_ONCE(pchan->vchan, NULL);
-	clear_bit(nr, priv->pchans_used);
+	irqs = readl_relaxed(priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
+	writel_relaxed(irqs & ~mask, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
+	writel_relaxed(mask, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+	/* Flush the whole batch before making any channel available. */
+	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+
+	for_each_set_bit(bit, &end_irqs, 32) {
+		WRITE_ONCE(priv->pchans[bit >> 1].vchan, NULL);
+		clear_bit(bit >> 1, priv->pchans_used);
+	}
 
 	spin_unlock_irqrestore(&priv->lock, flags);
 }
@@ -375,33 +398,6 @@ static void configure_pchan(struct sun4i_dma_pchan *pchan,
 	}
 }
 
-static void set_pchan_interrupt(struct sun4i_dma_dev *priv,
-				struct sun4i_dma_pchan *pchan,
-				int half, int end)
-{
-	u32 reg;
-	int pchan_number = pchan - priv->pchans;
-	unsigned long flags;
-
-	spin_lock_irqsave(&priv->lock, flags);
-
-	reg = readl_relaxed(priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
-
-	if (half)
-		reg |= BIT(pchan_number * 2);
-	else
-		reg &= ~BIT(pchan_number * 2);
-
-	if (end)
-		reg |= BIT(pchan_number * 2 + 1);
-	else
-		reg &= ~BIT(pchan_number * 2 + 1);
-
-	writel_relaxed(reg, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
-
-	spin_unlock_irqrestore(&priv->lock, flags);
-}
-
 /*
  * Execute pending operations on a vchan
  *
@@ -418,15 +414,9 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 	struct sun4i_dma_contract *contract = NULL;
 	struct sun4i_dma_pchan *pchan;
 	struct virt_dma_desc *vd;
-	int ret;
 
 	lockdep_assert_held(&vchan->vc.lock);
 
-	/* We need a pchan to do anything, so secure one if available */
-	pchan = find_and_use_pchan(priv, vchan);
-	if (!pchan)
-		return -EBUSY;
-
 	/*
 	 * Channel endpoints must not be repeated, so if this vchan
 	 * has already submitted some work, we can't do anything else
@@ -434,8 +424,7 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 	if (vchan->processing) {
 		dev_dbg(vchan_chan_dev(&vchan->vc),
 			"processing something to this endpoint already\n");
-		ret = -EBUSY;
-		goto release_pchan;
+		return -EBUSY;
 	}
 
 	do {
@@ -444,8 +433,7 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 		if (!vd) {
 			dev_dbg(vchan_chan_dev(&vchan->vc),
 				"No pending contract found");
-			ret = 0;
-			goto release_pchan;
+			return 0;
 		}
 
 		contract = to_sun4i_dma_contract(vd);
@@ -458,24 +446,20 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 		}
 	} while (list_empty(&contract->demands));
 
+	/* Only claim and arm a channel once there is work to start. */
+	pchan = find_and_use_pchan(priv, vchan, contract->use_half_int);
+	if (!pchan)
+		return -EBUSY;
+
 	/* Now find out what we need to do */
 	promise = list_first_entry(&contract->demands,
 				   struct sun4i_dma_promise, list);
 	vchan->processing = promise;
-
-	/* ... and make it reality */
-	if (promise) {
-		vchan->contract = contract;
-		vchan->pchan = pchan;
-		set_pchan_interrupt(priv, pchan, contract->use_half_int, 1);
-		configure_pchan(pchan, promise);
-	}
+	vchan->contract = contract;
+	vchan->pchan = pchan;
+	configure_pchan(pchan, promise);
 
 	return 0;
-
-release_pchan:
-	release_pchan(priv, pchan);
-	return ret;
 }
 
 static int sanitize_config(struct dma_slave_config *sconfig,
@@ -999,8 +983,7 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		set_pchan_interrupt(priv, pchan, 0, 0);
-		release_pchan(priv, pchan);
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -1130,37 +1113,40 @@ static void sun4i_dma_issue_pending(struct dma_chan *chan)
 static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 {
 	struct sun4i_dma_dev *priv = dev_id;
+	void __iomem *pending = priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG;
+	void __iomem *enable = priv->base + SUN4I_DMA_IRQ_ENABLE_REG;
 	struct sun4i_dma_pchan *pchans = priv->pchans, *pchan;
 	struct sun4i_dma_vchan *vchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
-	unsigned long pendirq, irqs, disableirqs;
-	int bit, i, free_room, allow_mitigation = 1;
+	unsigned long pendirq, end_irqs;
+	int bit, i, allow_mitigation = 1;
 
-	pendirq = readl_relaxed(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+	/* Disabled status bits are cleared when their channel is next armed. */
+	pendirq = readl_relaxed(pending) & readl_relaxed(enable);
 
 handle_pending:
+	end_irqs = 0;
 
-	disableirqs = 0;
-	free_room = 0;
-
-	for_each_set_bit(bit, &pendirq, 32) {
+	for_each_set_bit(bit, &pendirq, 2 * priv->cfg->dma_nr_max_channels) {
 		pchan = &pchans[bit >> 1];
 		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
 
 		spin_lock(&vchan->vc.lock);
-		if (vchan->pchan != pchan || !vchan->processing) {
+		/* The channel may have been reused since pendirq was sampled. */
+		if (vchan->pchan != pchan || !vchan->processing ||
+		    !(readl_relaxed(pending) & BIT(bit))) {
 			spin_unlock(&vchan->vc.lock);
 			continue;
 		}
 		contract = vchan->contract;
+		/* Non-cyclic ends are acknowledged during channel retirement. */
+		if (!(bit & 1) || contract->is_cyclic)
+			writel_relaxed(BIT(bit), pending);
 
-		/*
-		 * Disable the IRQ and free the pchan if it's an end
-		 * interrupt (odd bit)
-		 */
+		/* End interrupts occupy the odd bits. */
 		if (bit & 1) {
 			/*
 			 * Move the promise into the completed list now that
@@ -1191,35 +1177,21 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 				vchan->processing = NULL;
 				vchan->pchan = NULL;
 
-				free_room = 1;
-				disableirqs |= BIT(bit);
-				release_pchan(priv, pchan);
+				/* Keep the pchan reserved until the batch is retired. */
+				end_irqs |= BIT(bit);
 			}
 		} else {
-			/* Half done interrupt */
-			if (contract->is_cyclic)
+			/* Only contracts armed for half interrupts report them. */
+			if (contract->is_cyclic && contract->use_half_int)
 				vchan_cyclic_callback(&contract->vd);
-			else
-				disableirqs |= BIT(bit);
 		}
 		spin_unlock(&vchan->vc.lock);
 	}
 
-	/* Disable the IRQs for events we handled */
-	spin_lock(&priv->lock);
-	irqs = readl_relaxed(priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
-	writel_relaxed(irqs & ~disableirqs,
-		       priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
-	spin_unlock(&priv->lock);
-
-	/* Writing 1 to the pending field will clear the pending interrupt */
-	writel_relaxed(pendirq, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+	/* Retire completed channels together before dispatching more work. */
+	if (end_irqs) {
+		release_pchans(priv, end_irqs);
 
-	/*
-	 * If a pchan was freed, we may be able to schedule something else,
-	 * so have a look around
-	 */
-	if (free_room) {
 		for (i = 0; i < SUN4I_DMA_NR_MAX_VCHANS; i++) {
 			vchan = &priv->vchans[i];
 			spin_lock(&vchan->vc.lock);
@@ -1233,8 +1205,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 	 * to avoid a too long a loop
 	 */
 	if (allow_mitigation) {
-		pendirq = readl_relaxed(priv->base +
-					SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+		pendirq = readl_relaxed(pending) & readl_relaxed(enable);
 		if (pendirq) {
 			allow_mitigation = 0;
 			goto handle_pending;

-- 
2.53.0

