Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730023;
	b=Gtqu7Gmty6zQZVS1HwUcmGcCAHJIYrDilQEcQEhLejaHaiTU33Q4c+4SOqpJ9h3SLTyu
	 c7qYlzwUqjJIrGjoSZiHBwONl3uJ+QkYn7IOyF89aEVcrnc41mCQxxdAng4Q1fGFajf6t
	 NAx5pJfFTgFIClFQZWtOFq21OyKHAJH0F6OBN2J+/T4SzW/SmtRoJHSnm4vdCdHo1US7H
	 7ZXID0xdv63MTXbZOw8aTUdihCLZXXvTsw5mWxHD2RGvsCzucma4s2UKqSf486UV8xvoo
	 H8OvQVKqqy/celbkNH/rgE5u/ootLwknV/FihkSrqiPMg6RZ0SktoQa+JMAvEtNDTMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dwDIOg/lrwX5+jgLkk4YZTAOSSSrxUOf8Zy03InI434=;
	b=YUOMtDO38PFqvnmqrLDPaOHkTuMurh6OFFdEPrTCihKZ990GmDT0Ie1afXJwHRSydrUN
	 k/8P9ENsbLNFTw2jWUntoF27gg2qP+a70uvrJ72odjJcjKtwUIlOxzhQ3grzipQ+LXrKh
	 3fBaBLtyp9Eku2BgJ4KtSU/qZqTrOe6zGYR19Nbg44Q3X2+GB3JC4QCPlxALoX51jbITx
	 SOAbnBIqOkFk7/+P4nje77UiVzKvN6fUx5Hh9suUgZe+E8bNq3eHude1HMD+yi4YjG3OO
	 RA4lDLZy7NPjSjy90KT4c3NRv+dkQxy1055nYNL4WEAvKyvmDG5VHJnFY3wQykVQAow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=re4SCryI;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58090606A6A8
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58090606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=re4SCryI
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so1935234eaf.1
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730022; x=1798334822; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwDIOg/lrwX5+jgLkk4YZTAOSSSrxUOf8Zy03InI434=;
        b=re4SCryINbU9XlbDeDeEwUiiMH94Ey9HK3/HFIWGhdUkgtxdEQufTqEOg6YV54eNMB
         w0rJ8zaUK/fgXKK1ooDeFeX7UuXs5vJbQIjtAGB9Nj8og88+fPQSU4t1BbBBXUJsLB+F
         tVwA8PGhWL3MQQGMaUaQrCn0mf2GTADPKRfJQlDpS3FZcUMZsQNM/YBk073eTFt+TtAG
         HW7UnFP21JRmRMcEHB53cFyzX54Kl9KfasJKxeEhmBX7yu1mojVSpFaMFld/uKpUVbln
         ksPcifvyb8aWD3y3Jq1wWKqmtdRa31l4AMnJmvgT7dYunYU+YmgkMLQCKgCp12iNMBUU
         +Vtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730022; x=1798334822;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwDIOg/lrwX5+jgLkk4YZTAOSSSrxUOf8Zy03InI434=;
        b=ztxxuy+BNobOwwjR2vmcpKhZrMFeO3H1ziY0ch3uhMN+q3lNQQ537l46uiAdwgtJo6
         1V+ajK0/FySPG+y6vR/oIi5EzBmvOFpwQ3Dzw/TPN5LUR7P8I9gyrZBNTfTPs0yeuHqi
         okIbFKcuTh+S8wOJqa5GEYE0kLTUwmhkkVuPjv3MXyeAvQQF2s8A9fiShRzBGC0+aDAn
         IOJ1up8gF37m7ZOEwGvjH/6qiA6aUEdbm4+YbuPtALYCOyazzo8NEToAOmaNv20bzDkg
         2UkHIb1jtL4+RZZW7A/+ZacrAqDgUiwFn9HejvBHc5H1xoVK6MaTzNaVxsjhI8PWhvaT
         vbhg==
X-Forwarded-Encrypted: i=1; AL+hErHSqnwa0rosaNg2UUH/SI/37pp79a8yDiBQihq0cuTKFwhpUl3GTgrmNgpYGnoFORoyIap9yFJiMEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG32qt29pB6hkcNSH0BB+0HARUioiaT6Ov2Y2HLHpWPheBY5KHf
	wk/1/BBX665JxrC8Rq1ckWHyoNiETnGbhlsvqXjSZcX2crIfM71xKrto
X-Gm-Gg: AZFdTZfjjhlGipPsM1QDbnZxqNSruG+53VJBaiPz7RfMhRf2MTkXGp3uint/9CBJB6B
	ewHa9ci4OmVUPsR525plGLbWlBq4tRu0DEFjAXoySgVoRc4KfVb0EuNV5xON4w0Offe7IirJHCi
	BDxYJoiy5VNJlRvj7oQKDyz4fbcdD3RVex+Vtt6KVzeu0Q47xQd1OM8eUJpy+tmCzRngV13PPhJ
	RAxqOYp+33nbHvGvQWNzfbBwhqKuE0f117zkY7+44hsWVpzrJRQ4qzORNIGzi3Pfhujcwv+6M3i
	vWF1zwvAF06a+eNnkEtTAGSVOZMhFeKwGIzde7cwrAiXgjujxes2HHCPvw7U2v/CMRtFl67tqNo
	4sbQ9zLH5gImfcvREXzt8N/UiFvqGxE/Pr5RVN/1Dw9YzvX6LyIGIcsIc2G7hhQ9aKKKyGVk1ll
	Up7QqDMB86eS5u+9hNz8ztRkib8lCrlH3ynl/ec1ae7upPS8f32hk87jLoQCxhdcP5P/Z8DxG5B
	jiMow8ytBYV5QSHCggHU9Ns2FMy980uLFtpnpBjMxUF3NfRXbalbM5yqMW1mKw/WELO8m6UH2rI
	eIwlV2GyCezSYCA5CKQcB0iJv/3OGoWEc3wokwRHJJ0OKYM5JjpBWFZilYg+GQ/n7x38Bsc2EtN
	T1fBJq94rYAMFZ+tFfAxBAxMYQWKZwsEVSjD/kSfFn4Lww7yzTU8Ai6+A42fZGD2oW1cr794kFb
	MBx8oGArElx3/xNYD7qeeXUmL8Gtnx9zqHy7hkxulMIGyKY3OR0ncnT+qwYJaTHeZiWtZxx/0z4
	7ci
X-Received: by 2002:a05:6820:2d85:20b0:724:ade3:960d with SMTP id 006d021491bc7-72ec7f9bf87mr1674574eaf.46.1797730022300;
        Sat, 19 Dec 2026 17:27:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:16 -0700
Subject: [PATCH v6 07/16] dmaengine: sun6i: serialize allocator shutdown
 with channel startup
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-7-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

If removal races with pending DMA work, the allocator can start a
transfer and re-enable interrupts after shutdown has masked them.
A client can also queue the allocator again after tasklet_kill().

Only the interrupt handler checks tasklet_shutdown. Making that check
atomic does not serialize an enqueue with shutdown, and a tasklet
already queued can still program the controller.

Set the shutdown flag and mask interrupts under the device lock used
for channel startup. Mask only banks covering configured channels,
keeping the existing upper bound. For example, the eight channels on
A64 need only the first interrupt enable register.

Check the flag under that lock both when queueing the allocator and
before it starts more work. Drop the lock before waiting for the IRQ
handler and tasklet to finish.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index cd5ab3524891..bb867ddc7175 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -223,7 +223,7 @@ struct sun6i_dma_dev {
 	spinlock_t		lock;
 	struct reset_control	*rstc;
 	struct tasklet_struct	task;
-	atomic_t		tasklet_shutdown;
+	bool			tasklet_shutdown;
 	struct list_head	pending;
 	struct dma_pool		*pool;
 	struct sun6i_pchan	*pchans;
@@ -526,6 +526,14 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	return 0;
 }
 
+static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
+{
+	lockdep_assert_held(&sdev->lock);
+
+	if (!sdev->tasklet_shutdown)
+		tasklet_schedule(&sdev->task);
+}
+
 static void sun6i_dma_tasklet(struct tasklet_struct *t)
 {
 	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
@@ -534,6 +542,11 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 	unsigned int pchan_idx;
 
 	spin_lock_irq(&sdev->lock);
+	if (sdev->tasklet_shutdown) {
+		spin_unlock_irq(&sdev->lock);
+		return;
+	}
+
 	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
 		spin_lock(&vchan->vc.lock);
 
@@ -622,8 +635,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		if (!atomic_read(&sdev->tasklet_shutdown))
-			tasklet_schedule(&sdev->task);
+		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
 	spin_unlock_irqrestore(&sdev->lock, flags);
@@ -1068,7 +1080,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	if (vchan_issue_pending(&vchan->vc)) {
 		if (!vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
-			tasklet_schedule(&sdev->task);
+			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
 				&vchan->vc);
 		}
@@ -1117,14 +1129,17 @@ static struct dma_chan *sun6i_dma_of_xlate(struct of_phandle_args *dma_spec,
 
 static inline void sun6i_kill_tasklet(struct sun6i_dma_dev *sdev)
 {
+	u32 max_banks = DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg;
+	u32 banks = min(sun6i_dma_irq_banks(sdev), max_banks);
+	unsigned long flags;
 	int i;
 
-	/* Disable all interrupts from DMA */
-	for (i = 0; i < DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg; i++)
+	/* Exclude new starts and allocator scheduling before draining either. */
+	spin_lock_irqsave(&sdev->lock, flags);
+	sdev->tasklet_shutdown = true;
+	for (i = 0; i < banks; i++)
 		sun6i_write_irq_en(sdev, i, 0);
-
-	/* Prevent spurious interrupts from scheduling the tasklet */
-	atomic_inc(&sdev->tasklet_shutdown);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	/* Make sure we won't have any further interrupts */
 	devm_free_irq(sdev->slave.dev, sdev->irq, sdev);

-- 
2.53.0

