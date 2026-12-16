Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379417;
	b=CKAzmEixGoG/ehD5Erx5afNi0GNCY38gb8rlQ9ckrOiQ0ck1Z0jBSUP1e43ngC11pZ3T
	 u2PcTw8HS8SFgTu/oi9VcsASAzGEAjYl6QWTrDeJBV82A23UffoKysfzmaSkQledapezr
	 a3WtQSvzMP3tGySLIxz2YTBrFaNaEZKXqHyapRo+wX00cdsf4GUpulB9jKMhDbq3TR/dZ
	 Yhlbri7FgHY/kKF5WyqzXA+IL/vIS95RlrLGsX5INYclyOOvjEUdTInc+cMksTXiuxSG8
	 K1HMHl2kcdSYo+BFBp7chyiVV2Cip1HuDd9lpX5PvFyfD77xzwifLDt8lpDT8rMJvdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IG+wsXjpHxL/Hz2+YZcvthXwHMJKs5yqS3DRVOWe/iE=;
	b=ynxnFx+Q9zI8dEm0g+L4Q6dF/+LjHkN/pjhXQfuWm9au0zf5uIohMQNJHf53V2L1FfwZ
	 1lYE1a7kIyjh5QKryGlKhh6TV7lS+O3Ot8RHPzqWKGV8fhBNRHW+lBhDOBZZ/aj++gsGy
	 7sHypvIzHMeQF+GsKpJnEUQGIbzUuia9ZGuB2gOFovat4cdUinJKK53rU3RZM58sx+8sF
	 5Kfwz4KAkcYl7J+YUd3gMyKFbjy2dV6tDgtnjcRNcfbzsDrKXwShr0miHyMBSGalVGILv
	 BQk/8tYr5mJ1D6aqBsmI2HqCVNRkssWEXpnnHqNUH6sGgvfYtkK69z4PxV9i3RRhtnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8y9N1QH;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8F5606A6BA
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8F5606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8y9N1QH
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8643e92736eso856512a34.1
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379416; x=1797984216; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IG+wsXjpHxL/Hz2+YZcvthXwHMJKs5yqS3DRVOWe/iE=;
        b=p8y9N1QHjUZnO8qFq/h+gfEyxB/W1ABGcd0Icg04/Rs99tmGo8LPxEG39Xfdk5ZnTU
         Q/lYOC7+kHZIVW5Y4VjY45SO5GL2pPAuXdf/qvglx6Lx+1vJn4uqgNHQmDNTYS9qLBAK
         pPS+l31qjyYZ/w1AbSmiEUpIhcF/UuKaR/Y9mmxzMcTfyBPiTms+a7ZgBaXo1ZcL1EtD
         YLl+kedpASpgY/IlZahMliLc9uYxVscXwr7ZaXuJKBTLvitSyGteSQeaHPj4aHw41qym
         6iOrQfWTwUXA/6vvZSeG9VBxG5iew/zZvldYZWfwyaOSC152/8Ke5DJbyRzqHEeNUXqb
         sV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379416; x=1797984216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IG+wsXjpHxL/Hz2+YZcvthXwHMJKs5yqS3DRVOWe/iE=;
        b=yhLWDQWZYenI4YKKrYaROFys2oQHuvl8Yu6vnMSeSsBnK/JmoAAwTqtscl+VFD9k/5
         9TTnXIi9kkXlVx6gG0s5wwiBoGgc4r4slLTBuLOwdgqFvPOVjaD6LATpm7ZeEQ3uo9FK
         EnP3fx5Zxa1xwU2yyWK1NiGV7GLdwVSJPlfo5Cd1K2y2SoYcg4heYV9vvB5CmnZTJccT
         2cg4h/k4W97o2aTg0U8MiI0jJ4i68k8jA3sui8HrxNnzcRksowlQQ4QupH8Z9zdI+z52
         mL4YZgeP7iJ7ZAv8qtlp2Q1VrT4HqcKDVZVj1k4TMM+olZNnw/B/LwbBCc1bPFQmhGwK
         tprw==
X-Forwarded-Encrypted: i=1; AL+hErEVMuvaB3ziOFJTPbdTSmYL+ZBL6Xa3P/uUvp4VTea/dq54+MwqukMB6tXfYAtNoGX2jihP5FPlje4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEZcTbjehHlaP3/kvTGygUgSIe4jeLW+zmsYC+bq4eglClIHSH
	s+yRPqprKdUPgOVdbKTJsdvo8BONTph+A7yWixhMUr8/DTLrvKKqKIIY
X-Gm-Gg: AZFdTZfmMRCtXAp+f/dVmj7gsoMgflTbqnL/GjEaOZ47l1x3WSdv4Vru1wLqbQ0EjUu
	MA1pLlKv8JDIA2eGgDDNvSObfGZTPxTcfGKtXuNy8t7COhW8PFFHvmMmSHy+IAAsiRXEQWbMqC5
	dNOFdBQloKfikk+CdI3EwHeL72Eftb7DPE4IrYn0SJQyJazc7MLnhIIARpCLzsLTtJ0qZcyGQxy
	ZkRjpO5j3hy/EWh1BCxbcLJbjP58awb9zsh9fe9rw6ptXDPTN+oax/+bN2tkGjNaIc4pGzoVr8e
	i4W+FlontTdJSaV7Po1sfgY1J9cmRde1bbnn6XNEhZ8mRh3G0WXPWiBvB3fDdPFQHxbB7GdjPz1
	+IINIous8Tv/jPhe9jnihQTA5wqYqjOqBH1bnApDgnTbL8Jy+Mw81WRnCFEtZaAXu2om0Xvw5MO
	SNXlNVzwF9jtQaICreta5RlQD0f9ENLSVmxPf2s4DNkTSa3L2+5KIawnxpyB/OUiVl3k8MK5uc8
	tMyOqTpT3Q+5ACbjO3aqi165W7j+EFx/DQzLBtTTy6uQBzrlXqZARLAv0mSHEL0H2g4e6wI9jSs
	tTsBr55zHtpAAUQg9/2Iz7PwcbQg+h94Pj8GSeozMyRBVkt3G9A/V8yZjaI/ojb7jEzd9TAVjbl
	PQFGWeUcXX0BjNfAE/F4ZC6XIdfKPHgKcBKPIqN+oi1f7va+TuSUjaVeEHSmqwnp0RlKEwaPHc8
	r+1EGDW6M/mCFQx2QJ8SX4nO6zvd0bevy629+TqxbEZaB7u1rWVjKsqQ7fK+bq8b20atUlFqEKV
	chndKj6z8FJDOKQIx+J1i57JA==
X-Received: by 2002:a05:6830:448b:b0:862:a901:21fe with SMTP id 46e09a7af769-86619745d74mr1010234a34.29.1797379416026;
        Tue, 15 Dec 2026 16:03:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:04 -0700
Subject: [PATCH v5 05/16] dmaengine: sun6i: take the device lock before the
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-5-71b695390a7b@gmail.com>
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
index 9533f3bdb949..0b8e5deb2252 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -954,23 +954,24 @@ static int sun6i_dma_resume(struct dma_chan *chan)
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
@@ -1058,25 +1059,23 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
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

