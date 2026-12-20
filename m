Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730020;
	b=Y16z6TZjepjDBBQlc+EcZc6rmeLRXB2aWJD6PzWLKWbnCPfIJeO9wv3g3URl4mQTGoN9
	 L5wkCz+wO2YLhDatD/Q06F4pj+3yzuEgaVq5JFeIVGOMT9lJZ/vaAuDwPCk406AmB0UCG
	 RjNscfSL6Ni95Sy4/R99Mg5sw0WPQJk3dSqOqvVEOknEglwn0Wdo4+hlO7kpIeojRDtoY
	 q9kHUPYThlCYWvirejlQxNrJQrr0Jc7n9FEdHTCUSGJw5KvqWlEpg57eMwWiJyvfl2I/9
	 YF+oUVZ8eYElPLpLffOlw4b24DqFzj8IqcNgSVYfk04abIWk/nglUEQUb0csoleMQyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vIMKVDKpIesves6Ez1nNmy7Kf9MOBAxqiMY6f4diAMc=;
	b=tS2WNmMpDa7ioQ9LUghgJGqNmalSAU1uSsl+dUdxsyEPQaPqQC5J4Rmz2TJ21WbW7fl8
	 od0WPY40dEIMv/sMTaSU8JalQ17TSvHvgnGOE1KfvmeCJCbb7VOr7Fr+zeW01DCAirqmD
	 9zsKmWfyuGQOYNMwmnjJ/TL6ZndOHcMiC8moF2WNkop48AC5asPrnOM0jq519QYWac2h1
	 VmHIOXNZMnpbAF+Z5RX92lv+1/sPWMLuiCuKRzKbciYv2QEYgLHYxcrCaYBAxht6smGk6
	 IZ2NxU5gYtBeSn2y+6ujTD4bdyBvCf3jYiH9tEm8PNGm8pFXmPYGm4f6oGsZUDjEltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKdc0neh;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064AE606A338
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 064AE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKdc0neh
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8665653f0b6so238431a34.1
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730019; x=1798334819; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vIMKVDKpIesves6Ez1nNmy7Kf9MOBAxqiMY6f4diAMc=;
        b=yKdc0nehA2s/mFIkc6IJWuzUL+lToyj/cg1nNJNWnKz8bEqZoBH9evmQ3qvs+Ajo0F
         eZKZOK8doohc1dHryOwxXoC9TsmG0gozk4VRt8PWK2P31EmxOCsidEh8MJANTt6ETxPu
         2IcLEAhKk5SK/5cqUVZyklJZ60WvKyRLLHl/NCqg2ne9p7q9OWVRXzmPW8kPFgw4tl5g
         Qblhg2dMbYoXGrObQ3ZUNC6TChoHNBW51EpJ6p1ABiT/hcVSv61UkLxUOTFpnbIXvR0x
         HTeOuD5D/DCQaiIFF1gTpN4AOybogL+HZi79OyXTIWVvD3JI3WBrRATfnvXmJobEL+sY
         PumA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730019; x=1798334819;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vIMKVDKpIesves6Ez1nNmy7Kf9MOBAxqiMY6f4diAMc=;
        b=VPM8kuW7pIRYWLjyrIwm+lCI5EpgDuPK4nxBqA9Rs4Z3A6z4p2QW4EeftRElX8B9F/
         H3MjbmJbjCyLf97k0Qkaiob7cnbS1/xCFbMwJXf7sE6GELwK1pJed1MjgIlFGVTveEAx
         LU1+zgxq2Oh1YLhvPH68UcHDRMi9naTh4U/VUa/75yaYqWp/z83IERnSrXeRk4JELPJF
         7uyLvcx1AzkKYTNkQPVb5iLuXQfdlq7V90zojn2SR0Bug/O7H6UKJ0d/qTL4Fppj7AnT
         +UVusFszCwPjukM/CA6fMq5tdMEZpNvnbYHKEpP3/euJY1VFcU37jim/817mIBEOSMH6
         CQGQ==
X-Forwarded-Encrypted: i=1; AL+hErGZD2ZMBqlq0wUkf+nyYRAktrz079EgBQQbMgircinCaJ1TDShdv0mWxlT1MBgybU3aVCFxwzGnsm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8mUlHBaW5yoLtvLVKxC29ZjfF3leTIqNtjZCXNssX5I/kLCTi
	QDE3Zg8DsPOSAvfkXb6Cxj3AqUMsnqGCvUDFpSRgfemi4G8OG2jjBs6S
X-Gm-Gg: AZFdTZfM62buJT+mJkHRzNEAMbnO9iGItzfT/SZPcQos7eBhPh+wfSYA8A57FHqt1nX
	STeSwtot5dnDun7Tes9hFdvfqek71RMvEKSicuFwz4qJ365dXTla67sgNdN9NenV8pQRSKmgt1S
	uRnu5m629XsXRe8kajWTUkbU+cF5nnYyzQvSnlDWipqJqZ3GJHmBMWLtCpbB/fC4IvEBaJESkR5
	mn+EhozGjtxuIgIkSbCmwYM8T+rR0Z2MUz82ssVwLCil29GwPL3kZylh517jGyaU+SmDRD15r+9
	i3mwVmH1PfCF8sJyfWOaCRl3MHBp/Wkhobz6TOrcuL12PtC8XnPtstGuDbeeqGK+pza8+A9UzGE
	FSEda4ufCRTBh9dYbOxyQu1vJWnpjsjqwcAC3eYygtM/MIBgmswnMuoAtYV8aO85KAqcvXBcRVy
	AoV5HCqDcIN9He5DpBj0IPkYGa0ZMfqRXdlgzgb2J9TfxHTzOsOyUgxE4EGnqpE+8z1k6cIQYrz
	Ihjrmx8KzHL/4WPCXExO+WwxzPWxmhDTjdFURkz8aEThWzJH7HKwLcg+s23WWzAxQ/F+XiLldUu
	zTgQc2NDnXLcz9ZFrGFw9cNXPpkey0xYy8U4h5M7GNceofT7sWkEmoTzhQBj+vYaj35SRhD8r/W
	6ZLWedEdquNFigFAaQD4MhowIZbQCu+vqNPwGpMHJvqsgNSwx3afbx1nlHe9fJj8VLxygBZJ3YH
	NcXJCZAmZoNTGSRKKwSnzm2242ueJPF1phBe5yV6Ca2dUUOpFmSrsjuSk0f0yoFzbRB4UcycSFV
	8vH
X-Received: by 2002:a4a:e913:0:b0:727:f320:2101 with SMTP id 006d021491bc7-72ec9ab28bdmr2167600eaf.29.1797730018980;
        Sat, 19 Dec 2026 17:26:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:13 -0700
Subject: [PATCH v6 04/16] dmaengine: sun6i: take the device lock before the
 virtual channel lock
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-4-46216713522a@gmail.com>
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

The pending queue is protected by sdev->lock, while virt-dma uses vc.lock
for descriptor lists and cookies. issue_pending() and resume() currently
take the device lock inside the virtual-channel lock when queueing work.

Take sdev->lock first in both paths, and inspect the physical-channel
assignment after acquiring the locks. This establishes the nesting order
needed to keep allocation and descriptor startup in one critical section.
virt-dma preparation, submission and callback processing continue to use
vc.lock independently.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 14daf3662aab..b7f2fc6c7060 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -961,23 +961,24 @@ static int sun6i_dma_resume(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: resume\n", &vchan->vc);
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
+	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
+	pchan = vchan->phy;
 
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_RESUME,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else if (!list_empty(&vchan->vc.desc_issued)) {
-		spin_lock(&sdev->lock);
 		list_add_tail(&vchan->node, &sdev->pending);
-		spin_unlock(&sdev->lock);
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
 }
@@ -1065,25 +1066,23 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	unsigned long flags;
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
+	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 
 	if (vchan_issue_pending(&vchan->vc)) {
-		spin_lock(&sdev->lock);
-
 		if (!vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
 			tasklet_schedule(&sdev->task);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
 				&vchan->vc);
 		}
-
-		spin_unlock(&sdev->lock);
 	} else {
 		dev_dbg(dmaengine_chan_dev(chan), "vchan %p: nothing to issue\n",
 			&vchan->vc);
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 }
 
 static void sun6i_dma_free_chan_resources(struct dma_chan *chan)

-- 
2.53.0

