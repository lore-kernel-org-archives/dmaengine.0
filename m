Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379421;
	b=YjowbR9uitb8SCZYBXPjS/y5ahxXGXTT5rJkgZgHKY988hrbpSIw/wSrFDvMFBVdzNQK
	 M68ietyUEQM+8qO27OmGMSo/syioE5go7cFi1bXDj1mArKme5QoX/ciQLZjewi5i+1Qd3
	 SVprRcFmVt1H31IVBxLHj1vs+gQ7k0GfY6X4Lq5tgL1tewL2yuk0pEobYzhXJqo4D3KH6
	 cxu7FrS+bZmAxfaaXVc2f4UCd+D8BVpM91gsMjtVGgQYcLjJ4lpfQqCxGJKOjYmdSRWR7
	 x2DIBdMAOclJ3gGlatX8fxM1dOT/HFmrLjDi2HDGXRPjCN9PcxBrebxGw8K0SppuAGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IsgOQhYElJGqa7tAd6HuuvuSQEKoNRpR2G7q7FFNTM8=;
	b=SpPg1cD3o4yptNBmEjhnX8Ky4Eyeqj6UYxTsURO4LoiuvsxVSxrSD2B8y2Ot5bEQ2LsJ
	 J0y0frHoqb0BYiJB3YHL7Dmng/9RIXqmVjjGoB07hCt2A3EFSxiq0NeN6Y9dMaSxiBkWQ
	 PdeakLQAxKkCjkFMvqUYurmmhjQ1AoeV0uLBJmAMLsxeBAFGHaAVV+nwsvXoXIHUwB5OQ
	 SREqVMxYiPTqwKI9JDZig1r6Sn52ed8yQhsx2YTUv6qlKOZxl//7oY4XzcSeAIqoKbkUN
	 S8+jlfKhIPjEK5Xz9YCQ9p5jO5zPC51CR6p2l+ZYXv3J8y3vRah6C1AewRM234bYFyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0clpslz;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEB0606A699
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EEB0606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0clpslz
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8479f46ecd8so601394a34.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379420; x=1797984220; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsgOQhYElJGqa7tAd6HuuvuSQEKoNRpR2G7q7FFNTM8=;
        b=v0clpslzrkfVgSPTKo5PY79qcEeGcW7mn5KFWOusS6M+LHzYHAnHOrfNHK1TZX7Hbr
         wIrD5b9lr9CAMZ592UGCQfBNVpSeE9VlcxeEDhgvLvPlJ4JZBbFu6O0P5tX+yuIEiQxY
         zsTgi0FspuKwu5hbH0fh/FboiDS0HUVcLrGWk3Ia8BSVcK8V/V4LKYe8UhETci6QDSxS
         dpcJEqXWGu0pORmriNumAdVUV24PH4Cpx+zlXfiszAj2FYp4vWNApYnsTwEzvs11ulZz
         rodPlXwvwim9rBsTl5zjo6EiTWyKw56JfJfBOIvgau5SjiMo+/ixTq+XtO+/PTECzXzz
         O8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379420; x=1797984220;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IsgOQhYElJGqa7tAd6HuuvuSQEKoNRpR2G7q7FFNTM8=;
        b=FxdUTAvKDRv1ZY1J0ZmdmdQnmhCPymm0ej7N53j44ev1RSRM2E9vZGZFMi12jUvbsg
         tRVa1DY9wUjjlgPqWBhdmFpfyu3zxp552+N9EVi0mRnQl4Fe5Sy3ylx50hDJfThY83iU
         Uh+VXPZ5XmKlb7M6jDUhdIAHvT8qMaO76B945oJgyZW+yRoIVuVBRtNNIbh9lbCY1iUf
         E1c3BXTiVZ4kWw3MUq6v+pbh67mA60c6ZWEcwnSgA08UA2vIWf5jORkWlvfWs2qfFHe8
         ILDJMXXjggtv6BTT1pAHzS3atDCE2Q/c0sgPM9qUHnbqPu1RJgTpDPq4WfK13qaqrhe3
         rW4A==
X-Forwarded-Encrypted: i=1; AL+hErH90PF9n71I+CXtVUrl+owK4BNOFobs8RP8ur9I3Xe9eUoMUrbQmZw7NQQBVq1vcv9bDT6mpClaSq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRPbXfUus6OSuLFJFeNkfyHzOkh94qt2Dp+OV96/LlvquAsDuD
	VoBhlFs3Pa4bdvZ5hZBlRtjRDT83cCawFKiBVQW8ko0im7RD41vMXz34
X-Gm-Gg: AZFdTZdVtJmoZr2qIYse3G8Z+ME8oJXhc/SR2IpetbpCNSqsMjgTnB21BZ/Lw/tWyTn
	genW81OtCM6+eY0armSgb2VeBcArSGkoCbxQzJ8vVK9svdFWy8ZGS7Ix+3EsbiSuaY307mrQwRz
	kWUTEqPFQc/v+UDRWm/13PfqMgzFy+DJYLvgnwD11sA8kuDpBoQK2pLENuxO5i2R4uq2aW7TeMX
	bHKd/dtOlOrklB6oob9muAUQGi0IMqG/E5M4DyoIUJAS4AxcqmJXlun3OExMc5FmtvnUhsQTzwg
	mUrXpj3eNkuWkiz62uVd/4rLkg0zoIltdzaQ/aIa++6wfR6+y6K/FrLSDHcyQOCoiRySgDhiyY8
	AzcmH2hA5vkF/+JnBwtSVCUIxI+VLLt9H3Oj7OzZ7cClKSzqDyGnIdvDeJoOPm3/mciCQEOQ5vi
	QlbsZaMMWhh+qw3IIKviqusLhyJmGmKAvCvAgzH7avFN5p5FuuAD9lInTN+DTzyJCcGk6nodWpQ
	W9xUHR8ZPtgvm61dbQ9WKduPjfaOYJlA9cvs89xu0TdC2h7Usd7ZmDSmuip/f/zJDMTw/sBCg6M
	duzxWOL9DO0aNtjYa2Ko8VGHWzUbU69a1O4+sKIYeURq2rPdWdsusX4DtLqVlpEQyk0R7UVteTM
	I48aFoBI7NFy7GYWVdkAOslRWMxlFKITso2lR3WYO9Llj6OPVsEAA1mHVZk7hG3QZC/m6HpGaKH
	rR7FuZSwqYOHd8LT7xhIZoLWatukAmaq6xB3Awy1FH9CtreAQF5dbk1QgCm+Q13Cz3F1dywwY9r
	/gF6V0YYg35343IPG41f3GG
X-Received: by 2002:a05:6820:569b:b0:71d:a6cf:9db9 with SMTP id 006d021491bc7-71ff41eed1emr316139eaf.43.1797379419852;
        Tue, 15 Dec 2026 16:03:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:07 -0700
Subject: [PATCH v5 08/16] dmaengine: sun6i: serialize allocator shutdown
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-8-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

If removal races with pending DMA work, the allocator can start a
transfer and re-enable interrupts after shutdown has masked them.
A client can also queue the allocator again after tasklet_kill().

Only the interrupt handler checks tasklet_shutdown. Making that check
atomic does not serialize an enqueue with shutdown, and a tasklet
already queued can still program the controller.

Set the shutdown flag and mask interrupts under the device lock used
for channel startup. Check the flag under that lock both when queueing
the allocator and before it starts more work. Drop the lock before
waiting for the IRQ handler and tasklet to finish.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 29 +++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index c30e244e50ea..18a256972a67 100644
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
@@ -520,6 +520,14 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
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
@@ -528,6 +536,11 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 	unsigned int pchan_idx;
 
 	spin_lock_irq(&sdev->lock);
+	if (sdev->tasklet_shutdown) {
+		spin_unlock_irq(&sdev->lock);
+		return;
+	}
+
 	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
 		spin_lock(&vchan->vc.lock);
 
@@ -615,8 +628,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		if (!atomic_read(&sdev->tasklet_shutdown))
-			tasklet_schedule(&sdev->task);
+		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
 	spin_unlock_irqrestore(&sdev->lock, flags);
@@ -1061,7 +1073,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	if (vchan_issue_pending(&vchan->vc)) {
 		if (!vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
-			tasklet_schedule(&sdev->task);
+			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
 				&vchan->vc);
 		}
@@ -1110,14 +1122,15 @@ static struct dma_chan *sun6i_dma_of_xlate(struct of_phandle_args *dma_spec,
 
 static inline void sun6i_kill_tasklet(struct sun6i_dma_dev *sdev)
 {
+	unsigned long flags;
 	int i;
 
-	/* Disable all interrupts from DMA */
+	/* Exclude new starts and allocator scheduling before draining either. */
+	spin_lock_irqsave(&sdev->lock, flags);
+	sdev->tasklet_shutdown = true;
 	for (i = 0; i < DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg; i++)
 		sun6i_write_irq_en(sdev, i, 0);
-
-	/* Prevent spurious interrupts from scheduling the tasklet */
-	atomic_inc(&sdev->tasklet_shutdown);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	/* Make sure we won't have any further interrupts */
 	devm_free_irq(sdev->slave.dev, sdev->irq, sdev);

-- 
2.53.0

