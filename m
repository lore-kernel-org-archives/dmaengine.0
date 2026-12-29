Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556787;
	b=MMb2w9owThJuuLnVK9h3oVjQEvJ2D+ffeDOQFcBXPccMEfuxsaenqpey0xOZKglpny9z
	 oLl/wUILdUQq7TD3UuExxUAAYqPW7ExOAXn9CfpqxNvP6C2eK3reOgu5lSUV7o3/0kAQr
	 /HZESxJpL2kCqEU24TF9o+dJRk9j83hnGpwCBg1D1YrOZ9ghU0IrCuW0MXgk5Mp0z7Y75
	 fahqQVeRuosrvXjZRxQDUfvlPvZpxpOyAU4fkOFFZISS1//CqwsXsK5Gk/a+EKd/GKnPy
	 RHykzluC6diWZJV7+pR0X5nZfelA0zT9nDE3QGkzIL7wmWrBXTj7WoydbCFCmVmpTmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
	b=A1clQRe97uExL3UXi1hbKSzjXBRBzl1lLSmxV8reEYUVbRXSUltJPRBEHe3GFjBgjhjI
	 qdM1oFTd/cS9TjRGVQO1mBNlJefmi/TFbd/GO9c0o6/2vmWethwxnginmzcdrxrbsrAdF
	 JWh3jMjW4xGrgv6LPkEZGbrpOPWW7Z1W20QX9RggFfV5aPj926+7hOJnvKhrJAyHlxMY7
	 h5/ZVjRNGOlJekSYeYEoiRxfwoQB+oUkbTrGTbW2cie4xWrURJGkY0/X9dJZDLdY82Ypi
	 1++369wkrqjXCmRSsR5VfGsGRuOI7ywF+YPllTC+bqoAKR+nFoJ3hSHhSpYKwqDY/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIBfiIum;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8748D606A682
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8748D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIBfiIum
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso3883108a91.1
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556787; x=1799161587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
        b=sIBfiIummM2ffpffZ3F8uxL7+JyBVIFDtUc0EFYpU1aVLFtliJyYMl1PolGKFpNaK8
         bmqUs9w6RjWN3ifjkCOXueqWRd6twPO7Uvix7xiPaPFlLxH7hZGBfb/yEq8pn6pgAHLK
         t/AawdSJKayg87PYSIIyWL9aNMZ+2HG1uXVmLKmN+/MxrIp5ecBDOaqL1w+iYt/Ts/6C
         GxeIMMHXZIVf5ECn4YM0/MMJl7FW/AY9LTZyNa7fEaAI4OADKKflUJyTD9wB75Kub31W
         HOcag//ztW6c2WjeFAToT3KU551oX8MNDnmio8TARN/Ybdc4aPHvEsrSaqUh+XvPDGpH
         5uwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556787; x=1799161587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
        b=vUN0cmjzVZn1gOlOB3mvigY5gk3pWLF1dYX0nkpDMTHfakwMk8WVhmtzfwXdK0MrAQ
         e01ZL6PhdJlHMAXBdIF33HnoqCLPhgA27xKSc7t67opv+e0mA09mfD5j265Ri9BJAu18
         EJYsiJ3uhIwbYQscsSdQS/qasXbTitqqcxrGC1F+eyrAERFAaoYXVccfTMse5+uIY7wc
         7B221qCRyxqIup/uiZcRyNrrzyISvPz4hK4T1OtRgjJMzvq58yyi1ZTwKW9aLYmEBihH
         7yhNISNK7iPN+A9sCAL2BqxwyKrKCT8bE3S9KHyR2G2Dvf4GafKkHFAOSHOIsiJcSytV
         ePbg==
X-Forwarded-Encrypted: i=1; AL+hErHu7Y6AsrWmW3R/Lfvfx5lEmx9HSZGMoj/DEVDJNB6S0P8xlnPWNXZmbBFncQxDxoC4ZOFs6c6lqCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFckZ8dUAbQJ/hWeB3l6K5i6v2VjwCnQNMZ0emjlgdREXylltwH
	+icvs52EpjgJpjruA+Lhn18hr+B2QbZ/N91DvPM1XjH3hZSPl36gGYxb
X-Gm-Gg: AZFdTZckIFWawOJ/Wy7V3zUVjQkDvU/6n/+RlWzWBmMr1aVHJ8/Qv4+TViWkwn0xrPb
	IaEyjrJs1mvrjzDSIpL8JkJs0pScTmHaXaLPc4QEQ11YaZ7f9VOpgmjplqiQpjNwxMwkjxJHPQe
	l9NwLApY/fPmb5rZO9PCYxhl9mgTfwbjFKWCdORp+/17md2BY0QUjAQNTBiBxMBSFTUji7ElQ8J
	vVEakCv2wHmHpwKPjGoyaimVTzMxR4kDXMmeOJa1Wta6dkANe5o9rr28TCzTH/Ade6kfwweoeLp
	XBjR1nB+OldRr12NDSr+YEyOwLANoWHNPvZ/0jgP4iwJrSVnLMFGctmMCdszLYzmPrrx8X70mby
	LoWkHjgp+lCr9z8xq/Z9RlPH/bGuoIiOklhqeNrW26hJsN0SfFwyyzf8CwoBaB8IHdhboHbwJWn
	hvUyfvqGCGu3UGS6J36DekDFap5XdjnBfVAo0bx3FNe40li6qf3PvLKXzcTeF6UT4oWfVItoSCx
	NfER1xzJmHk4stQqvfxrVejLnWTV+f2LNPEvWrfTS1Do3V6zAxEBZEqnoculUjvn45ct7+rV+RS
	hvW1Gv3hqUwQjU/FZBiXZ+mfcQj+iE65sf466gmRJfkF1T/aJKU=
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id 98e67ed59e1d1-3bbbb8e34a0mr13496826a91.59.1798556786784;
        Tue, 29 Dec 2026 07:06:26 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:26 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Golla Nagendra <nagendra.golla@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 22/29] dmaengine: zynqmp-dma: switch completion tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:54 -0800
Message-ID: <855ec52ed8add146264594a849a34dff74b2b7d7.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/xilinx/zynqmp_dma.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index 3b7dfa53f9725..64ccab1cc0ee6 100644
--- a/drivers/dma/xilinx/zynqmp_dma.c
+++ b/drivers/dma/xilinx/zynqmp_dma.c
@@ -205,7 +205,6 @@ struct zynqmp_dma_desc_sw {
  * @dev: The dma device
  * @irq: Linux IRQ number, or -1 when not registered
  * @is_dmacoherent: Tells whether dma operations are coherent or not
- * @tasklet: Cleanup work after irq
  * @idle: Channel status
  * @desc_size: Size of the low level descriptor
  * @err: Channel has errors
@@ -230,7 +229,6 @@ struct zynqmp_dma_chan {
 	struct device *dev;
 	int irq;
 	bool is_dmacoherent;
-	struct tasklet_struct tasklet;
 	bool idle;
 	size_t desc_size;
 	bool err;
@@ -743,7 +741,7 @@ static irqreturn_t zynqmp_dma_irq_handler(int irq, void *data)
 
 	writel(isr, chan->regs + ZYNQMP_DMA_ISR);
 	if (status & ZYNQMP_DMA_INT_DONE) {
-		tasklet_schedule(&chan->tasklet);
+		dmaengine_schedule_bh(&chan->common);
 		ret = IRQ_HANDLED;
 	}
 
@@ -752,7 +750,7 @@ static irqreturn_t zynqmp_dma_irq_handler(int irq, void *data)
 
 	if (status & ZYNQMP_DMA_INT_ERR) {
 		chan->err = true;
-		tasklet_schedule(&chan->tasklet);
+		dmaengine_schedule_bh(&chan->common);
 		dev_err(chan->dev, "Channel %p has errors\n", chan);
 		ret = IRQ_HANDLED;
 	}
@@ -768,11 +766,12 @@ static irqreturn_t zynqmp_dma_irq_handler(int irq, void *data)
 
 /**
  * zynqmp_dma_do_tasklet - Schedule completion tasklet
- * @t: Pointer to the ZynqMP DMA channel structure
+ * @c: Pointer to the ZynqMP DMA channel structure
  */
-static void zynqmp_dma_do_tasklet(struct tasklet_struct *t)
+static void zynqmp_dma_do_tasklet(struct dma_chan *c)
 {
-	struct zynqmp_dma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct zynqmp_dma_chan *chan = container_of(c,
+			struct zynqmp_dma_chan, common);
 	u32 count;
 	unsigned long irqflags;
 
@@ -823,7 +822,7 @@ static void zynqmp_dma_synchronize(struct dma_chan *dchan)
 {
 	struct zynqmp_dma_chan *chan = to_chan(dchan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 }
 
 /**
@@ -899,7 +898,7 @@ static void zynqmp_dma_chan_remove(struct zynqmp_dma_chan *chan)
 
 	if (chan->irq >= 0)
 		devm_free_irq(chan->zdev->dev, chan->irq, chan);
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 	if (!list_empty(&chan->common.device_node))
 		list_del(&chan->common.device_node);
 }
@@ -951,7 +950,7 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
 
 	chan->is_dmacoherent = of_dma_is_coherent(node);
 	zdev->chan = chan;
-	tasklet_setup(&chan->tasklet, zynqmp_dma_do_tasklet);
+	dmaengine_init_bh(&chan->common, zynqmp_dma_do_tasklet);
 	spin_lock_init(&chan->lock);
 	INIT_LIST_HEAD(&chan->active_list);
 	INIT_LIST_HEAD(&chan->pending_list);
-- 
2.43.0

