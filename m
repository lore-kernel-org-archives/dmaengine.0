Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743357;
	b=xQ5Qn/an9de1vvG1XW6A9ErjIKH857SjIyi+Firlp7oIDR+ofVz9JI2e6RJ1m8ETvANC
	 um2YjeYA0DgEgea8Louhh9AICJ1oRFwmeNgtMW68bKvmTZerV0uRg/nb9ECYspjsLG5nU
	 DcSO03N9h7yzfAn0xNidzyx2vXyTwfHO1WemDUAQ17IqTZzF2YcKKwHTZsfctliW1GtMW
	 OgXIwa1+9SYaiioHhgDdjpflchRiqXjXw4JukHzxaHbPr9BuSxQQ6e7c4+XMOOi4KpvcY
	 BKmDiyNlxAwKCExJF7yolCMrKItceycWDw18WTVkWsw5HdDY/q55cDwC82E6fIugKmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
	b=2ODC1o5OxVPBRgGCF4T3rkxFJ0Inv/7bB23LAOUrmCWT6/XuYER9CzEfSQI46+S7oODE
	 cTUVpU6eg4ZNX6a9fdOB/R72YSjxn2vMwytgQnXtjuGbRv7bHuCMl3S7YPqinMT+qhAYs
	 P2fsnnKPq0kwQErhUlv1AUQSZb+/w4o1DGZwE4zqDoE+b4ZQUWtX+fMmbx5vElpN7125u
	 +FVJy4hWl0wRpsUlLKIA8YIN1yYHlGx5hkvYPiVlFIe8I+kQ/yDmWDi3vJFHUepTjqrCQ
	 9h+QJXdBFSDlg3DR5otWPG3behf8bZd5J1WCDnDgeiF070KOAkiSvhcz3P8RLH0rGJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCkUpb9X;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B466C606A68A
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B466C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCkUpb9X
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2989067b3a.0
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743356; x=1797348156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
        b=DCkUpb9XBOv/mShcBIcgyG7YtBce4AsUj4+7VKUJFTznbDw2HrfTYpLsdlRD5uYDcs
         Bc1tiagw6vHMsZs7BiwS3ByaBm65i+FB7PFH/YsUspp1rwg0RYYzp0236Q5jeATSv9lv
         Dt+YenYYLaYQUqt9aOfR8Jd39uThfPG6Hb6bXrDr3QuS1Q4+xtdyDUHUamYrCIaZ80ta
         oCo6uiIsL4r7/YR1TGmafFJgADCFUt7ug3LLFI/Yg96AmMR99MRhR692xe2KzEyRlZlR
         z+hNW/mw9Hyzvj+cWFtUS1/j+x0IBInEMVTh2DtcE9VPvtZPqWl9X8TqQCvrp8qDnZ9K
         YMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743356; x=1797348156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
        b=HxtRKpunKOk8LHiZOqnCPinb3EzoSd1cfK8A1tPkC1+9QPjO2qo+Ytdr4Lp8QdqmPA
         7+00DVcgjmXLOY0tWE7nbCva9kY9bLVboCZm1GMxO/+0C+4EI51mtjnLrc9xvuanKAr1
         3R2P4Cb5Kiphj8ox9hBU5HKfQdPP7tcisu0kOlwoPcOQJg/EKaGbStJwfODCQvBtDSdE
         lKSMMBX5D7A2AnHRignY3xowXdq6xn++EZAJ6q0q82LVsKplcsbnImbBKAUbuVxsjkn1
         5q3x+0tCactMPiAajWlsZ24FdbvP0tjtnYyi5yniHx7AT/qHKM2rGrfuTh2QJ9BXq4ca
         PxIA==
X-Forwarded-Encrypted: i=1; AL+hErEBu/vmaSvS7utiean2lQifxprl3tdJWU4IK+yJrcdqXvHhZ+uJZmRwqOFv7e/VI1/GjdsOimSbiDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDf7qHiXkVHFQrz1YPLpUWMC4/K7EybYOutac+AKFuBKmbKrWX
	tHeyqZ91Q4o/lR2g0+FPWXSbn6PS/FOBeS0oLRHdZDl4fXzxuDjiRXEw
X-Gm-Gg: AZFdTZfHNsxZp9Q5ZYINP8idBjndCFr5JCm86+yRFN+mMV2RS/YzDfCS6hV95V2o5mI
	YUyMGFVC+0CY2cxkfNQwK7EeAkuEEKNFZhiufc7XaaFK8bi9pVsiQsmz5RnMeBuuBxIZEDgLD83
	SfBHQvY4msW3An9s1RoO9FyWacWpXYVrOot3iHux3ppl5P5u6342TdQRsUaeSLSb3/HD+D7KXtg
	6s5ZU4CBCYk+VgdWrJkrpqv10d3JuQ+LDhDrA2fZfdbjNvtcb5qlMxgzvTKRhlGar5BXVsWoOr0
	gnkTNxKP9Mg4iVak3F7aAKnpL5LaxVDxGAQZk0Uy6yN2hv+YXhQ1jityNf0Et2wzTrBDzC0n5yW
	5B2pQTkWraDJJIJH20RJafL04q5yj9/mv4etMM7KjpHmH2dWdi/CRqTMAdaxVINY/AY5/sXuu0s
	dsYgaL9cF1cf6kiHTdE4xU270o+i6vp1+ZfxtonuI+y5NkXI6izN54OPUn7jnT0IPRGy8lVuFXp
	TVTT7dchDQsiwJSBd+r2I2WB1VenS0S5eBN7n4wTOWJu1714eJuz9ORw+2qvl29DYzcUvrIVjBn
	9z+mVHSxi6uIQYZiwGiLefdPx345rXA=
X-Received: by 2002:a17:90b:3bcb:b0:3b3:ab74:74f7 with SMTP id 98e67ed59e1d1-3b5e0680035mr13029281a91.39.1796743355874;
        Tue, 08 Dec 2026 07:22:35 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:35 -0800 (PST)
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
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 22/30] dmaengine: zynqmp-dma: switch completion tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:39 -0800
Message-ID: <e4139d4807af2c7d81ed73794134080f6602650e.1796741956.git.allen.lkml@gmail.com>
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

