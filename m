Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379412;
	b=r0jS090STQwgqdcoKPP02toCRraLlW8ihgtuGWUbuXVJSj0TveySNENgTprsoqKnnFhd
	 pkcb28wExz/D8wyePxx6VgPG8a0wYUtFDbhqYlx3+RCkyquTTbVM07uqmGIG5Kkm5UC+l
	 UxLNZojovAgD2Oz6cZ1EhRz6F52vABT7qexBedq+ngC0+LuESNh9n63USHkqMI9grt7oG
	 3rB9gxY0VC05y7QC/8o1/dIO40G9XJXDf9cBUZsqT9pfOZ+06GGsTR/EsfwyAYiRO87jW
	 k18KNJ4EdS+npP5iA3ksLhFgGtoOC54ZsTgArjw2BlHPuzPPNWJnCUDyJuTrDMddSXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
	b=tJ2CMx7NGtayGuoW7sB/g0M7/wV9gfXDXkyAXsRLaJ671EQGYeahmWkCygf8nywK9OrC
	 wgEbWzEdWxyzE8wfJ6mPmlbZkkCba1utQNALHBq/bXdEI0lwQHMOqpd14EgAQoziEjn8D
	 j6xRvMUWkSuP3mdCDtacgkc2lBvp4tzql0cjfuNua9I1rZf67prHJKyLTeg6Qn0rXv0mI
	 k1uAnZ7W+E7sajAiSz/nNsbOgGA6pouP65aZKwNrZ5unAFQeLurLBAGD6HxqDWuv2hHzP
	 y+c9XBMuZplQeSRvR9ZztCu4l0cXlUORar3ObIN6NZJljWbVPPwG1BnEOsUIFJKDFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKN8EqSM;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7DE606A339
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE7DE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKN8EqSM
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71b45386310so920086eaf.3
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379411; x=1797984211; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=qKN8EqSMdE6KebqNeedNo838aOJdcRsnGPRUnCbC/BddIBKAEooit9wFU1y7AN5kRm
         rIL7ftvof6qNIyMYQ2HIc9wPYJkqLC/2x+lt9g8isHgf9dtNMaaps28zii/YSZfNB7yo
         4co5XjcvYcTdx1vk7PqtiXE1+tObuT51A8gWZuDxKC8Kc+USjYPXrzE9f31j7bxR+sye
         7mbRb9XMlI6lI3B/tba9x9+qRZe8/G835edrl2Bzwx2lSblQqylWPK7ffBa/5kEPvH9O
         H/rss/YIt69V8Azcoa+skzIZMTYogHnWUdVWoy5bDRtaDVJ4YODjUl1UKk10UYCwPCua
         SgMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379411; x=1797984211;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=XJ3G3VM1oyTRfLZZpvLNB3ZSKi9B/kx0eeqR9ItF+f1HyWw9ezDBqA7yHy55Gm7cvY
         xh1xHUB3ky5AuHuNEm3Pd1DUXx/UghZCt/xih3OB01SksfLsz9fnAAGhsAefWIl/TQT7
         J+MiO4m7Z9xBka6zX8PTTrKbTJS4vDp9U3En1v7WQyyWzoyVXAy2dRt+mMTqWAVP+k8U
         xzoiuVMUb/6Nu6y333emDjwpLhsnOs0Nq0cas3ZFgsJXYjrr4UL6xelSnFoms1k1BlWm
         TJa9H1FHny0dxOw9K3bC+cyQf1OuGxlsT61nGKbqLMW0f9x1Q2KSlC8ji5bjHtNeJZGs
         UBvg==
X-Forwarded-Encrypted: i=1; AL+hErGIYTvkbdf5I3dDvgfBMHaWciYObQR2nTA9T75oVB/Sse4MTzd7pB1ePh+iQ49ze9A8WvXiMoUgM+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUksOFSFMPipYCIXxexPt9y0McYPwfbyWQFXwJ6AlM+7oq1TMH
	7ju46ofmRkl0S2Yvf418vf77zt/5Tt519kBSGFJ+wF1/79sam1bHnCmR
X-Gm-Gg: AZFdTZcKZ3bai9G+rTCJ7mIfkH0xhj2sgVOL7iOEoAycoKHrhTFoVPGpljbiCJGda+Y
	q4r+MnZMRqz30FFApU7kzAa1MBTficA5jJz3PIySVPy6uCF27JaUdZBc7G6dyfiqjuMlreOTZwZ
	aJtR/kc+OLOk+qAMEVgunb/d9AfDPbq4sSYVPTqZMXm/mJnHtbNI0bTaP7u1nCKiHU1YKgpHd4r
	9wlNm5b4T0NGFWFJSr6fevoyzCfQH0v0V2/fdLtR1TzTp3wOYtLFJYThx12b7MU1T+IVEfcxRdM
	YTFK+xlOLbPhoeg335kggYWLf3cKjAodIp1GStgmYMMDbfasoOFqK/c2+hzlrFi64NZfYFMSEbP
	qfFljKSfACHJCqsSbU5YioTAiDPukAenBobdQ0xLeMiduuMu87w1VogM/FjMc4KD0v9tn0hR8iS
	DH+Yd5OOT20Cz+X/1CdTpkBKHwlTPltnA3iliGMKvW6MHjN46pJk3TpujD/ldQ8lcl9lfayLMHt
	3OSWYdN3chKuhQ+7WTzVAArns+nf9l/hwTzELViXeG7UWvaeYDpasVAPBhiEbrgqQAJkA9Fzt7B
	ceMi/pTcBov9CwqhXoXrkr5arXxlCQcAalCDlZ5RGjX4Muc2wTCjP/4owNMiGhTOcYRMIS2O2b0
	8eHYOLSsPOXGc/Ws8dcDvlHLkViLilq5OGV/VGjgJlV8WrNBKVD9YHKIdWgcoajGvZwesyY1NOR
	yqxJQp22fWekU+mPuYhOr8gUBW5edYB93lGKH1w9dpTLnJZsx5MRnWiZoLxCBx2Q2/U6aNOrhVm
	no=
X-Received: by 2002:a05:6820:c748:b0:71a:f2a0:a9c5 with SMTP id 006d021491bc7-71ff0dcf466mr284770eaf.23.1797379410772;
        Tue, 15 Dec 2026 16:03:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:00 -0700
Subject: [PATCH v5 01/16] dmaengine: sun6i: Fix potential deadlock on
 &sdev->lock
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-1-71b695390a7b@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, 
 Chengfeng Ye <dg573847474@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

From: Chengfeng Ye <dg573847474@gmail.com>

As &sdev->lock is taken by the tasklet sun6i_dma_tasklet() in softirq
context, other users of the lock in process context should disable
interrupts, otherwise the tasklet can preempt a holder of the lock on
the same CPU and deadlock. sun6i_dma_terminate_all() and
sun6i_dma_pause() take it without disabling interrupts.

This was found by an experimental static analysis tool for irq-related
deadlocks. Lockdep reports it too on an Allwinner T113, where the lock
is also taken inside the HARDIRQ-safe vc->lock:

  [  299.389380] WARNING: possible irq lock inversion dependency detected
  [  299.411196] c7109568 (&sdc->lock){+.-.}-{3:3}, at: sun6i_dma_terminate_all+0x40/0x2c4
  [  299.419137] but this lock was taken by another, HARDIRQ-safe lock in the past:
  [  299.426398]  (&vc->lock){-.-.}-{3:3}

Use spin_lock_irqsave() in both places, as
sun6i_dma_free_chan_resources() already does.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Chengfeng Ye <dg573847474@gmail.com>
[tien: rebased, added the lockdep report from a T113, Fixes and Cc stable]
Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Nguyen Minh Tien's notes from v3:

I ran into this on a MangoPi MQ-Dual (Allwinner T113-S3): with lockdep
on, stopping dmatest set off the report above in
sun6i_dma_terminate_all(), and a small test module set it off in
sun6i_dma_pause(). While looking for a fix I found Chengfeng's v2 from
2023. It never got a review and no longer applies, so I rebased it on
dmaengine next and added the lockdep report, a Fixes tag and Cc stable.
Chengfeng, I hope you don't mind me picking it up.

With it, lockdep stays quiet on both paths on 7.3-rc4, and dmatest on
four channels passes while another channel is paused, resumed and
terminated in a loop.

v2: https://lore.kernel.org/20230726051727.64088-1-dg573847474@gmail.com
---
 drivers/dma/sun6i-dma.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index cf06cd9bb385..495bf2e239de 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -932,6 +932,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan = vchan->phy;
+	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
@@ -939,9 +940,9 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else {
-		spin_lock(&sdev->lock);
+		spin_lock_irqsave(&sdev->lock, flags);
 		list_del_init(&vchan->node);
-		spin_unlock(&sdev->lock);
+		spin_unlock_irqrestore(&sdev->lock, flags);
 	}
 
 	return 0;
@@ -980,9 +981,9 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	unsigned long flags;
 	LIST_HEAD(head);
 
-	spin_lock(&sdev->lock);
+	spin_lock_irqsave(&sdev->lock, flags);
 	list_del_init(&vchan->node);
-	spin_unlock(&sdev->lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 

-- 
2.53.0

