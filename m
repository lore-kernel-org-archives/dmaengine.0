Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730030;
	b=REAa5ZFnUwSdxT3lrXq8yOoD0UpRrXETlzFviig1NFh0ehYYdwzbI9b7GH7ZsxV7MR0M
	 Pium32XKWwV6HV85J3V198rkzFhVpsp/VbT5CSeck+u4eok78z/80M7PnNYXl7dJjihi7
	 4qizbPEp3RiulT0+HLkfrLSkcAHJEMoViUuDcO6LQDLHGIP1XAXf7C16VDoulxvZyrqu0
	 T0K6DSxPHOiwuLYi/DsZtF6fu55o3mVFkktSDv8mwurMavYS6mu4FcETGp9+NNxFKcTwb
	 QGDgm0DjWlIfY/OEwIrD3M1UyuqFD1c1maSG49ieSB861UojXOlusU/nkTZAiRwwJyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mjQmxqNh7dbnTFeAlEm7Fje5BXD/F1lZUjE/MXgm7aY=;
	b=C0Ab6B0unqQLeETzogcVn1E80YsfmkK5grLL5DeWVW22e0bwBkUpk1N/Q4jp9E+qGKKb
	 tJcJEIq44i4dp/2Vo/fF+/8M4uutwHyBVLYZc0T36tGsHkrHqOpQSDSvNKjgHFQiR6Bx4
	 6pm2DHEu1TkRhRlKTSMSCVhws5stoFtcW3viAYaxV+l54iZhJF2O14tt52BAfyACM1zwz
	 4W808YZpxi210oeZxs7LC766TynwQn9kpM29Ul7Wh/b/17wMkuIRXR8JBS1p3Yi4BU0nZ
	 n+XNx+0iNjgcTk52nujD7wjAWIlpVzut/Z+DM1pbNVfqkHXP4D9DAUnY00CpKLAeuEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+xwf32n;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08ACF60A2609
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08ACF60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+xwf32n
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866530caba5so322393a34.1
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730028; x=1798334828; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjQmxqNh7dbnTFeAlEm7Fje5BXD/F1lZUjE/MXgm7aY=;
        b=B+xwf32nThlACxOn2vJOvXez+cOWpmkYukI/DYVKKfvqsSnv+2TIWruxKc6IqCmbPb
         qPBGYDCLT2HuxkiFqznDNF+r66Q7VEYoseXFmoEnsAJ/tpq1sPP4qHEC+vjF++uEyooG
         SXcZv+XvrCAf0xA3Kbhnzsd+bO0AjRm10G7s+8y4E7dBzuDII/+X8zvSQ3+btU2oC4um
         dx8RkLXNXrBixzzxq1Vwz0bk6Y1aOUAjBNCZc4v7B8hLqurux0KDmZ2pJuFLhnxY8JO3
         Loc70P1C0DJXPYK2mf/6ry8SqI3fyX/6oIV+H/7y2tFjXPPY+Da9ShWEylKcqjAm906Q
         zCpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730028; x=1798334828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjQmxqNh7dbnTFeAlEm7Fje5BXD/F1lZUjE/MXgm7aY=;
        b=OwGo8U/a9dsOjDE5eRB2WSQlqk+DT2LLnimLS0eV+s5brdNJHG1uz/QAccn1LpdB7A
         p9eriLvAQvBpLxtPXdLkU/4fVAyLhhkY2FSK71QTAfaq2cFPRVIcStTQ1dtdB3Fgz+Qb
         IQWeyl+I+ew9w4BQYG2mXtvheqgym5VY0CdNySFI2EW3HjXcL5Q2c1YLavk4feOP55SR
         6FtaeG79O054KMeq+koDhuGfmy0eH+KQLEeWLCCbiqA8ol4kxPn0awp2Y3BfLxaqtuG2
         z/62S/xalqZcdBEPVAUrPEAHIiueWw5cumnHuzgGQeDgF5MhtpTHw8AAkVryhgJpCNsA
         F1yw==
X-Forwarded-Encrypted: i=1; AL+hErG0tCDbxeejYOjf0XSEkDkRJ76OaSFOlcnnr2CZ7dGNMPetbgEPY/JjP/QrBD4w3tGxOP9xGyUK8h8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfalKb1cpOVem/psOlrsZXyJFFdCoyjcSgwDWb2MLTREbhwaQy
	glATbaKNIq7nX6sHTdws4fupJJa7YWySfrqhNB3vSVobQq3IKUuhNMoM
X-Gm-Gg: AZFdTZe/ma6raSrzIHNv8MFSwwPSUbqLdS4nvaodj2qzRE5oNmWfDye7HKDXE1cOBvL
	Sv0N0Mbr8XQYQWReU28jCRnFC8mhczLcZIGWvLF14rnMJOZuKlvAVEbtX//Xat/IhRq6IW6YbET
	Nq1nVwjZs8kI4s85yk1acVh3HbIOPxDBqo4oYgni589539Db/90QmvJCAJPnV+poF9VzK/AjblF
	kGo60+CGK23wA+SahPiZhi+/nHfrfVmS3RAfQYgwWWfv4RSK5esaokXYO5uTQH3+2zatYf5KX6K
	EH/DQq+tj80KwDcNpwS5UfGJGMffcvvclb8Jhup4belqqFJb0UmdvCSfSS+uchIWQhCgRpN7i/Y
	Sb+Br5mfs3SNtWrT5mxSaWKeQ/y+oYnDm9Wf1iy2DJenneSZBVVZ1C0HqrjszVaBZOoC/B8BvcC
	jYOWmYWbAd08F08GdkkBxjvUrPkz0vQ/BitBf5bCN5kqOMSrwLqisaJr84JJdEolwaE6f8olbaR
	vQI5pUu43k+AtAqTD5Uf5JBX7mUz+t1Z+ILTsNsKy+O+GpQ284wGGP+pjNaW97Sf9LIArboz7MX
	BTw56lfjOF0fdMcyNJear9kHfryBgIiVMTGFpBtsCU1bEh4EWcgRe5qxSIZ0mlBIOGEAkofaXhq
	+pzfKK1SeC7nQGlYH/+YfKwxX5UqT7mz5haOlNMFvWD5dOOvMUDRmvI+pMsheyjPbQjMCKIAIxi
	0kj6RbXnEjadeBdwGLY14PpCWCCqdKacxzKPlukIhCk9J3hb24xky+IKg/qnGctq2XeIkq1ZLuA
	csW
X-Received: by 2002:a05:6820:e032:b0:715:10ef:578b with SMTP id 006d021491bc7-72ee0fd6276mr1580863eaf.62.1797730027911;
        Sat, 19 Dec 2026 17:27:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:21 -0700
Subject: [PATCH v6 12/16] dmaengine: sun6i: synchronize callbacks before
 releasing channel resources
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-12-46216713522a@gmail.com>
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

The driver has no device_synchronize callback. dmaengine_terminate_sync()
therefore returns after stopping the channel without waiting for the
virtual-channel tasklet. That tasklet may already have removed completed
descriptors from the shared list and be executing their callbacks. For
example, serial8250_release_dma() frees the RX buffer and unmaps the TX
buffer immediately after terminate_sync(), while those callbacks can
still access them.

Use vchan_dma_synchronize() for device_synchronize. Channel termination
excludes the interrupt handler and allocator before detaching the channel,
so they cannot schedule another completion for that transfer. Also stop
the channel and synchronize when freeing its resources.

Keep terminated cyclic descriptors on desc_terminated until synchronization
finishes. vchan_complete() may retain that descriptor outside vc.lock.
Ordinary active descriptors have not published a callback and can still be
freed by terminate_all(). This avoids accumulating descriptors on each
8250 partial-RX flush, which uses the atomic termination API.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 039b583c5c8e..818f2fb0f260 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -1022,12 +1022,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
-		vchan_terminate_vdesc(vd);
+		/* A cyclic callback may still hold this descriptor outside vc.lock. */
+		if (vchan->cyclic)
+			vchan_terminate_vdesc(vd);
+		else
+			list_add_tail(&vd->node, &head);
 	}
 
 	vchan->cyclic = false;
 	vchan->paused = false;
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* Leave terminated cyclic descriptors for the sleepable synchronize. */
+	list_splice_tail_init(&vchan->vc.desc_allocated, &head);
+	list_splice_tail_init(&vchan->vc.desc_submitted, &head);
+	list_splice_tail_init(&vchan->vc.desc_issued, &head);
+	list_splice_tail_init(&vchan->vc.desc_completed, &head);
 
 	if (pchan) {
 		writel(DMA_CHAN_ENABLE_STOP, pchan->base + DMA_CHAN_ENABLE);
@@ -1124,14 +1132,10 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 
 static void sun6i_dma_free_chan_resources(struct dma_chan *chan)
 {
-	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	unsigned long flags;
-
-	spin_lock_irqsave(&sdev->lock, flags);
-	list_del_init(&vchan->node);
-	spin_unlock_irqrestore(&sdev->lock, flags);
 
+	sun6i_dma_terminate_all(chan);
+	vchan_dma_synchronize(chan);
 	vchan_free_chan_resources(&vchan->vc);
 }
 
@@ -1507,6 +1511,7 @@ static int sun6i_dma_probe(struct platform_device *pdev)
 	sdc->slave.device_pause			= sun6i_dma_pause;
 	sdc->slave.device_resume		= sun6i_dma_resume;
 	sdc->slave.device_terminate_all		= sun6i_dma_terminate_all;
+	sdc->slave.device_synchronize		= vchan_dma_synchronize;
 	sdc->slave.src_addr_widths		= sdc->cfg->src_addr_widths;
 	sdc->slave.dst_addr_widths		= sdc->cfg->dst_addr_widths;
 	sdc->slave.directions			= BIT(DMA_DEV_TO_MEM) |

-- 
2.53.0

