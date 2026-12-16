Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398761;
	b=fOrCga3P7RpvaB+kbD9XnHeJ3vJAzeRVrpfaeYwYY2G9mztW1QjcX5w7eD2GUm9AeY92
	 aPClvaz+t5YBwedwnr6FaQgT5AjqtVW04yUrFLiFgO9eJGBPVvMYwx+S6U/jnLLjsBBZw
	 R93zc87qyXnPsdyLKd2jWE1xy9zhizlNhGMzgUxhwR7aUw9Vvume4Hd7D93x6maKy1oFo
	 V/dW29anVRi9dp+F2l/a4ufrRgTm8VTqPql1fE+7EnurjPCk/itfyoiBtn+YSC+9rTEsn
	 iBUq1rMRIZIUPhYt1OzxpsU6w3YzcG6Qizd1wCwNbI3galAn/XexrBzBPH3ZCOGrEGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=CWD/jGDzEVHPmtL6BrQoi0pzsP9pbeKgWXGLc6UJZ2I=;
	b=HfoI2vV5gItq2wgL81ps3XM/5L/nJXBWSea65+WWnzFokVuGOHaVJitTTboM9N13Q+BV
	 bGPNTM7IF4FFbhYzFYlM3viStzuUEvHCtOoBW1BgaKBnqBbixghYYOZAC9UtS64D6Nkuh
	 KDJ8FjC+MDa+k7toQl48sDekJuYPPDKkSoUh8Gs4VUgd+fpLJQIcM1LHnvSVqeQZrgC9A
	 whAyGnUPOVwF/41azoCzOlE77won765BdxBPk4D5wtnhwWQSKfcF9M1bmGpW6EuZnk3XH
	 pOy/ZTk80614OOHZhVMlX15OHnsJGEYx1Ye/6Rz0ZO4bO8fB68bwUVjqEPy56+SpXaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8qgDG0R;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2361B606A6BE
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2361B606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8qgDG0R
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-847ac7ccd85so1444202a34.3
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 21:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398760; x=1798003560; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWD/jGDzEVHPmtL6BrQoi0pzsP9pbeKgWXGLc6UJZ2I=;
        b=S8qgDG0R3hVgGZ0+k4/83luB2Y1bwoFzdAZq8z/AO3+Q2CXcIXaHlOLZEEoFJcEldG
         SWWpeYixNtcaNlAGUnawSQ4oEVGKKNbP3wxzsR6fbxSEoA4wiLAMZISGgqYxku0dFQBA
         V5zGj/CTgMbg7bxkCLXciCEUIM2HyWjpHKRwiXfbYL42pkFEln6SS08GirHKEnpfOimV
         KRi283X8/Y+oN2qRQlZ0fd2rELFJ1jhwTZhk5i1Au675qdE0XftieCsUlFUFISkCDYDH
         pzcYQqzGrfW85ProB4B2ajJAtkBoNSgvqskYr2aO/bZbbszxvN6icApGyulZ3q7L0QPt
         PceA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398760; x=1798003560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CWD/jGDzEVHPmtL6BrQoi0pzsP9pbeKgWXGLc6UJZ2I=;
        b=hYLOpMNcyJqeX6pcM1PMy8X3TXNkbCdOVS2yxO3vfnFdGH0qjPhpNI5V/xtC8quL9l
         NW//9TnmPxKVjMWB6Qy3wuL72rVteIYngy/HKp8zkHhdOCkOCWAXWFkbhyZUXIpEGXXQ
         SJEtqXkesB4MlR0f73jy+0DVPg+Uowy9loLGu0Gd6e1yyDY7Bn3itvK/4sFSURjEUMwi
         PEDD/DUnHcYQ6zJ8brdgMMscL8M2QNoWUaHgg24eCmO74qNs7xc4IgpR6tjmWU92C9OO
         iv2p65DAnHsigcGvuSJk9Ky4tQKaSYANOpu7hxP3DdLAVrDimtgIhn2/J1nG5eWKTB7z
         V4cQ==
X-Forwarded-Encrypted: i=1; AL+hErGtQG+Gvu4SUhiff7Yd70uKrjqppMCDUygV18uqNzCogcMbTCwudDmWPQKBbGJN8O9hz7ogarzEA8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHucaIxb4wDkqbKmaNj8eaHQvuvGbxD0musC1UPxSx9fVGqlw0X
	w7JUlUcbwwnDpXCTkbeQX/Rq/lQtPOQlMwNO5Fi/vIUx8I2w1yTTru/3
X-Gm-Gg: AZFdTZd3WlFu+JEew87GJa4Ws5vGd2zryNBzoEAvbWyRygImidyuhBPtFw2EeIp/fxH
	zqdsjsWPmJ+NGC3CRgChZMffJE1fs6iTWWIoP9iVe7tI/GbN6sCtYimEtJ/3jJL0Iv17z8HqWmc
	NTItA2JTR2Axq0kyS/FObNUncvOP/dNTpcZUkIGqmgHDfTxUF4pAt31W+Y5BTbnxmI73AIhFR2l
	BKkYFfEQJQQPqkC+UEceEQDEFjbuZjp6JarvNeqPFZw+rjQ8nyCaKow/XgcvuFG0oxmFeiPOEY9
	KVWGiLvDZhBDegJMWN0XU8QB0HXGidWjLr0Q4f7sYhSnexLY2tfShiG73j3jmO+kXm5YofMDq6q
	6u5u7R9ukS1JAY4Sn4ZryiVPnN7NrST9BXVbKJNJ2Ax24qwyg3QeQakecNV+JzR9YkvMjKphaIm
	xW4jRpEZFEdJLEG1bgzANo2IoGAn1gJF/RPdPvCF2YDU3UOOhwsqCfR7z+nV3pscUcreYJOpSYb
	UeUl4l7S3LIvN2aZHfCI3p901gg7IMRgssLgh0aQUuxOvzTiIPhJzmIoa5xoApYqj0aD4hjm/Qh
	QrCkS2zWyNDYS2YL+CL9ftPUlsZseAAw84BH8Ft7IUjd/ye6WeQuI2EBI1GLaHhDjfpqDRIFHyK
	NMzvN5g4wkQcpKXFfvzGkp8gKvH9ScsxL1SYAKDfIIx7jVLfO5TeKtcixhXhkNUbvvk/63OfQ7g
	oqIA2UoJiE6+XDOc+B/4Bp7p7Vt3xSCU3JQeGipbYDViEP1h/60IHq1UFn8j9WmRrnCoDKHfhI4
	oCf
X-Received: by 2002:a05:6830:3916:b0:81c:e293:7d66 with SMTP id 46e09a7af769-8661970a3fbmr1650617a34.21.1797398760049;
        Tue, 15 Dec 2026 21:26:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:57 -0700
Subject: [PATCH v10 5/9] dmaengine: dw-axi-dmac: preserve pending pause
 requests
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-5-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

dma_chan_pause() clears SUSPENDED even when polling times out. Hardware
can set that status after the last poll, and the unconditional clear then
discards an acknowledgment the caller never observed. Another channel's
interrupt can also consume the status because the shared IRQ handler
clears every channel's status before taking its lock.

Leave SUSPENDED to the pause and resume paths. The channel latches the
status for polling but does not enable its interrupt signal, so leaving
the bit set does not assert the IRQ. Track the suspend request separately
from its acknowledgment so a timeout can be followed by either a pause
retry or a resume. Wait for acknowledgment before clearing the hardware
request, since hardware ignores an earlier clear. If that wait also times
out, return -EAGAIN with the request still pending.

A completed transfer is also quiescent, but its completion handler may
still need to advance a cyclic descriptor. Defer that restart while a
pause is pending, and resume it without reprogramming the first LLI.
Track the active descriptor until its completion handler runs so that
resume and issue_pending cannot restart a completed cyclic segment or
reissue a completed noncyclic descriptor while its IRQ is pending.
Start queued work after the active descriptor is retired, respecting the
pause request.

Clear stale suspension status at the start of a new descriptor rather
than at each cyclic restart. Reset the software state after successful
termination and when allocating a channel for a new client.

Store the lock-protected pause flags as bitfields in existing padding.

Fixes: 1fe20f1b8454 ("dmaengine: Introduce DW AXI DMAC driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 99 ++++++++++++++++++++++----
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h          |  8 ++-
 2 files changed, 91 insertions(+), 16 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 5b9c20e78751..05db8b191bd7 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -482,6 +482,8 @@ static void axi_chan_block_xfer_start(struct axi_dma_chan *chan,
 	irq_mask |= DWAXIDMAC_IRQ_SUSPENDED;
 	axi_chan_irq_set(chan, irq_mask);
 
+	axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
+	chan->desc = first;
 	axi_chan_enable(chan);
 }
 
@@ -490,6 +492,9 @@ static void axi_chan_start_first_queued(struct axi_dma_chan *chan)
 	struct axi_dma_desc *desc;
 	struct virt_dma_desc *vd;
 
+	if (chan->desc || chan->pause_requested)
+		return;
+
 	vd = vchan_next_desc(&chan->vc);
 	if (!vd)
 		return;
@@ -544,6 +549,10 @@ static int dma_chan_alloc_chan_resources(struct dma_chan *dchan)
 		pm_runtime_put(chan->chip->dev);
 		return -ENOMEM;
 	}
+	chan->desc = NULL;
+	chan->pause_requested = false;
+	chan->is_paused = false;
+	chan->cyclic_restart = false;
 	dev_vdbg(dmaengine_chan_dev(dchan), "%s: allocating\n", axi_chan_name(chan));
 
 	return 0;
@@ -1088,6 +1097,8 @@ static noinline void axi_chan_handle_err(struct axi_dma_chan *chan, u32 status)
 	vchan_cookie_complete(vd);
 
 	/* Try to restart the controller */
+	chan->desc = NULL;
+	chan->cyclic_restart = false;
 	axi_chan_start_first_queued(chan);
 
 out:
@@ -1135,11 +1146,18 @@ static void axi_chan_block_xfer_complete(struct axi_dma_chan *chan)
 			}
 		}
 
-		axi_chan_enable(chan);
+		if (chan->pause_requested) {
+			chan->is_paused = true;
+			chan->cyclic_restart = true;
+		} else {
+			axi_chan_enable(chan);
+		}
 	} else {
 		/* Remove the completed descriptor from issued list before completing */
 		list_del(&vd->node);
 		vchan_cookie_complete(vd);
+		chan->desc = NULL;
+		axi_chan_start_first_queued(chan);
 	}
 
 out:
@@ -1161,6 +1179,8 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
 	for (i = 0; i < dw->hdata->nr_channels; i++) {
 		chan = &dw->chan[i];
 		status = axi_chan_irq_read(chan);
+		/* Leave suspension status for the pause and resume paths. */
+		status &= ~DWAXIDMAC_IRQ_SUSPENDED;
 		axi_chan_irq_clear(chan, status);
 
 		dev_vdbg(chip->dev, "%s %u IRQ status: 0x%08x\n",
@@ -1200,6 +1220,12 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 			dw_axi_dma_set_byte_halfword(chan, false);
 
 		vchan_get_all_descriptors(&chan->vc, &head);
+
+		axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
+		chan->desc = NULL;
+		chan->pause_requested = false;
+		chan->is_paused = false;
+		chan->cyclic_restart = false;
 	}
 
 	if (ret) {
@@ -1215,16 +1241,49 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 	return 0;
 }
 
+static bool axi_chan_is_suspended(struct axi_dma_chan *chan)
+{
+	if (axi_chan_is_hw_enable(chan))
+		return axi_chan_irq_read(chan) & DWAXIDMAC_IRQ_SUSPENDED;
+
+	/* A completed transfer cannot acknowledge a new suspend request. */
+	axi_chan_disable(chan);
+	return true;
+}
+
+/* A timed-out request can still be acknowledged. */
+static int axi_chan_wait_for_suspend(struct axi_dma_chan *chan)
+	__must_hold(&chan->vc.lock)
+{
+	bool suspended;
+	int ret;
+
+	if (chan->is_paused)
+		return 0;
+
+	ret = read_poll_timeout_atomic(axi_chan_is_suspended, suspended, suspended,
+				       2, 40, false, chan);
+	if (ret)
+		return -EAGAIN;
+
+	axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
+	chan->is_paused = true;
+	return 0;
+}
+
 static int dma_chan_pause(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
 	unsigned long flags;
-	u32 status;
 	int ret;
 	u64 val;
 
 	spin_lock_irqsave(&chan->vc.lock, flags);
 
+	chan->pause_requested = true;
+	if (chan->is_paused || !axi_chan_is_hw_enable(chan))
+		goto wait;
+
 	if (chan->chip->dw->hdata->nr_channels >= DMAC_CHAN_16) {
 		val = axi_dma_ioread64(chan->chip, DMAC_CHSUSPREG);
 		if (chan->id >= DMAC_CHAN_16) {
@@ -1251,17 +1310,11 @@ static int dma_chan_pause(struct dma_chan *dchan)
 		}
 	}
 
-	ret = read_poll_timeout_atomic(axi_chan_irq_read, status,
-				       status & DWAXIDMAC_IRQ_SUSPENDED,
-				       2, 40, false, chan);
-
-	axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
-
-	chan->is_paused = true;
-
+wait:
+	ret = axi_chan_wait_for_suspend(chan);
 	spin_unlock_irqrestore(&chan->vc.lock, flags);
 
-	return ret ? -EAGAIN : 0;
+	return ret;
 }
 
 /* Called in chan locked context */
@@ -1295,6 +1348,8 @@ static inline void axi_chan_resume(struct axi_dma_chan *chan)
 		}
 	}
 
+	axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
+	chan->pause_requested = false;
 	chan->is_paused = false;
 }
 
@@ -1302,15 +1357,31 @@ static int dma_chan_resume(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
 	unsigned long flags;
+	int ret;
 
 	spin_lock_irqsave(&chan->vc.lock, flags);
 
-	if (chan->is_paused)
-		axi_chan_resume(chan);
+	ret = 0;
+	if (!chan->pause_requested)
+		goto out;
+
+	/* Hardware ignores resume until the suspend request is acknowledged. */
+	ret = axi_chan_wait_for_suspend(chan);
+	if (ret)
+		goto out;
+
+	axi_chan_resume(chan);
+	if (chan->cyclic_restart) {
+		chan->cyclic_restart = false;
+		axi_chan_enable(chan);
+	} else {
+		axi_chan_start_first_queued(chan);
+	}
 
+out:
 	spin_unlock_irqrestore(&chan->vc.lock, flags);
 
-	return 0;
+	return ret;
 }
 
 static int axi_dma_suspend(struct axi_dma_chip *chip)
diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
index 3c86e5d468ea..b18c9880711a 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
@@ -42,6 +42,12 @@ struct axi_dma_chan {
 	void __iomem			*chan_regs;
 	u8				id;
 	u8				hw_handshake_num;
+
+	/* Protected by vc.lock. */
+	bool				pause_requested:1;
+	bool				is_paused:1;
+	bool				cyclic_restart:1;
+
 	atomic_t			descs_allocated;
 
 	struct dma_pool			*desc_pool;
@@ -50,8 +56,6 @@ struct axi_dma_chan {
 	struct axi_dma_desc		*desc;
 	struct dma_slave_config		config;
 	enum dma_transfer_direction	direction;
-	/* these other elements are all protected by vc.lock */
-	bool				is_paused;
 };
 
 struct dw_axi_dma {

-- 
2.53.0

