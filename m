Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379427;
	b=PknsQdHw2fQSlxU8D4fCgXJABHOnRtmRQYYhaRGOFICRFBa5IiP7FAd9SbEVwMfd8uic
	 odK4IghlRC/ZjYzofN8HddhJJ0/ZJDuemrtCkr8XEd1DpuxWA9UG2LM9UM6QerTgaSziz
	 Mn9YMbBW1vru47x2D/JFGDKSLp7NcEl0O3EFLuFYvpfePSN00GKm7/QUzSY+ZgL06mrKL
	 vA1FDr5BiSEAqXXtp0lgXkHsSbuADLY5+SZb/6vxo6pMLbB1XzoGi8JtfBGWuRen8vfi4
	 3TXco448UUvYyjZS+8xJHk1lRevvsxlk0VN9W3eX3n+PhNudMaJ1TyZz1Xj+K/np/uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FUEQ2yufDlEU5AM7bNLj51xnzo+Yxg1UtIgaLx2u8ls=;
	b=wqPFMWng+gBH9fcg5fQhIZ3hpi0j5SqXXiPh2qdSmPA3S/Dmp4NZKfgOTifiHklUbpJ5
	 tk0hLcSICzcBO8UVIQUocC5DOUL+/0OSqohkHyTNqJG/2+ZP808a84JqCVx7Ko4yU7VsV
	 X95U9zJipAwrjzjmAPeYfE31xwfNWiw0jVIyHbTRRvOd1E5lEPy8/WVjmQCyfZ7QkhHyu
	 rXS/p5dgoXS7Zzn2D17LVHBETsRfASFsegBx8rlwxRiFywrBt/SIgZ3hIyMoVXdvMddh9
	 5+LD0DcfPcYoDDd+YXHWZypxnOZ8rakfnvIyF+88yi2G9jSa048+p6mwUgqoIjbYw5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XUl1p+Vn;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6DD606A334
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD6DD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XUl1p+Vn
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso791673eaf.1
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379426; x=1797984226; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUEQ2yufDlEU5AM7bNLj51xnzo+Yxg1UtIgaLx2u8ls=;
        b=XUl1p+Vnyx0yh1cT1rzoXnmPqxl2JI5QCOIiwAzxq6LN4Eattbnhgw3wQ0p8NQsGCd
         oymF0o1TQFpxG2M+0LeHpp22bJy/trlK0DUGUni8okZqstVCUxxKEYtcG8cVJNyna20q
         pS9hpKZwqeq10HezyRGefHtLuVuuMXqD9PSvadzgNHoIwUk/3jqKdxKg8X1NQy9FRS5f
         +bZHzkCS6SvIZryNpzrHup+is6VL6dQXmkwocjPPEQRW+twExTAZEPebAP36Jf2COXEf
         CsTQw+kHB9dcsdlX8koQ2CM+r1q2T10n5uqxYAywXlsVd3QFjIGuglWU5tZv34bCSZ2E
         tODw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379426; x=1797984226;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FUEQ2yufDlEU5AM7bNLj51xnzo+Yxg1UtIgaLx2u8ls=;
        b=wIZrxjD9ISn1niHwTWJ9vOr5JkE+SXhob0QsLQuuAmM5YI8l00CSaByKakuHWD/mgW
         QA88jAspo3OI0le112bcc1mxdLwnUfF3tD/Raqi0UkuI82yQpJ5JEfTrSX4e6Ahk0w3Q
         UptBEt1YvifaFJEcYbBG8+0QjHQIC8bPXtOfrYkBRRnror4Iw+sNRMgpxBq1LEfvI+i6
         WJz9X/7gg1noYZLf8RSBNzAWoNiKpnTIrGRrJ3KnX4T7sATpeVxpDTmm1ltmWOUPPpBa
         SphjPJP1/0Eh7NLKQPwIZHd7Qe4QtjnB7eT6nilpjApZ8WETIijyt/UVPu43FPrDVGU0
         8Agg==
X-Forwarded-Encrypted: i=1; AL+hErFCC9gI1qiBs6X1Uri1VatwZOXKSCqQ8I0QxxSwY1EUi40OpJoylv1qtwfQ5Zt76bQ++smAOCGilpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uERzvZMK1xBdxJXoliZLonCs7x2ZgNuKwHRJS0qHV2LhZ8w+3ZT
	D6srfDi2d34dLn8oPiYl00szs/aHaFP6kVopmf2IyVYHQK0Q9BkOlhye
X-Gm-Gg: AZFdTZenPfInhV2eTL0RGkvcWYVPbc01yBUc9woqoT2AK3gCWLbwCy2goa5mKBHE7q3
	a/sWaR579u/qHgzvBLu6xvPAbymGh4fWoj1rm6hjFVNt3K4iCn1j8wvBCoQDzSGdLYcAg13+WyY
	qHiuORmYTbDPoMK+m0wd4KlMK6S0EyBETDMIqc+KM0f4Bw0nY+2oRS2saMr0eBA8K269d/QE570
	yrGYJwLRMemCkRoSPDj1Y6fbankhVgbDS15qyKUHr87GUjKZYi8AitSCgcgDpBGitirKmDh7XmK
	Xnk6dJdMSQQBQjcqfUEY47F0/KjGzokUpJv/gpDK/4Zl432tW5kXgb1MbeI2hDNXMXrVXjWZa94
	v+PdG6FCrQLYtKJyrNHUAFq5RePr8wTVsIiyxp7YgiGxomT10P34zQzgU7byMN6LYdlgQFUBxYQ
	rSa7OrvY8rU85HuCAMnDXvU1DnbMhRVGibNx22ux5XrTjjOAFWAub2Qyp3ceRmwXvJaQVSxJNwA
	bROWRRBs+EjEbkYjPzDPdHP2qg6gW6/Ug+DREfy/uEaGToAVlohaG9nIefjMu2bViGRFP++tA2K
	TgZ1U87hvx7vgq8y3DeH1+v06Kngymh00UdbmoxvFeAjxmKd1QWVVl3W1I3+jhft3+Myxu38UWA
	b+URPfpiXKqmUctv8Jeeqwekvg8TryWAfUOfj9qs9x1ICbirDOVLR9hrk0nmGwlQN/zIooOdcgU
	bewt8NHOu7cWqoMcsk1kyaKMFTu1WiNx3iWPMMINYxlqcBglnLSAAYhrqAYxERyJb+CzkFjFp34
	d4=
X-Received: by 2002:a05:6820:83d1:20b0:71a:ecfc:4434 with SMTP id 006d021491bc7-71f6cc9d1b8mr614936eaf.61.1797379425691;
        Tue, 15 Dec 2026 16:03:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:11 -0700
Subject: [PATCH v5 12/16] dmaengine: sun6i: synchronize callbacks before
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-12-71b695390a7b@gmail.com>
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
index 892db173a061..3d261c544284 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -1015,12 +1015,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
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
@@ -1117,14 +1125,10 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 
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
 
@@ -1498,6 +1502,7 @@ static int sun6i_dma_probe(struct platform_device *pdev)
 	sdc->slave.device_pause			= sun6i_dma_pause;
 	sdc->slave.device_resume		= sun6i_dma_resume;
 	sdc->slave.device_terminate_all		= sun6i_dma_terminate_all;
+	sdc->slave.device_synchronize		= vchan_dma_synchronize;
 	sdc->slave.src_addr_widths		= sdc->cfg->src_addr_widths;
 	sdc->slave.dst_addr_widths		= sdc->cfg->dst_addr_widths;
 	sdc->slave.directions			= BIT(DMA_DEV_TO_MEM) |

-- 
2.53.0

