Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375354;
	b=CxEVyAYwLReiIj/LLCpmA+Dv7mNe9ynJGbaolG8NnySrHkSAdCgLcmYJbkg2I3NZifvP
	 Sz1TM45QylFLSuCAvHm7As+TsKpvyzWkVZbT0g/oRgi3l/HpyBVnxx43fk6qbBO8i9NGU
	 OxsKQnaQD2T9LXSBjb9syBh61gQfHMBg16czVDjKn0S2KZAdSlUageM09ip3h+3Va/9eB
	 6vmVYFYVCthMB3t82FvEtfq4no+S4bAe7ebqDXDQn6TE6bQKlNQQYUq2oeqfFGRCAq+CV
	 AvLCbiDYGeAb8smfqAcaBmJOTzi77nCBx75/wZzhe0gcujvsFY5HPQtHeeULl7Wrp2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=sZiNiqwOBPcGXwvO73novEroigY36QlLqEozErbPvEEinEwq8Q0oo4q/3Dh7Bh5hU4az
	 2oCSobzDXeI68QIgolCmakNNY3sWznRWPGiqH2PuWwY/uXxryMSRPgV/XDaRtC96mpFmD
	 j+vxnZiM4KPiX67usboMYq9Q4rBOcuKDCVKd2S8YM/ypjJJNBr7mOvOfahK3jUNU96RUo
	 bi5SafqLBye47mlPukhlB/oV2LlNY55155cVpEPaYyQ/24BbJ0g+lam3rRWEsabxkEeU7
	 hLtpv1EtsAYuvGgLmY4r/yereaKm4VxDw7u9NrjsFM2JOmmE3U6EN0/2gMO5b8fM+2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xU1McF31;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01409606A685
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 22:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01409606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xU1McF31
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4b28d9537bcso896033b6e.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 14:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375352; x=1797980152; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=xU1McF31z3DAddo7Apr75FmYbNdnJ/3vfx6v1LLDHm3RLleA/HIEOrB6ynaGEPShWq
         4DMbiIbfpVevzhiYHyTmUKavCPbyV+420ZULcmI99ELB741F9RrYL58li99QfwTprI02
         hSiJxQunOi6xBjWkEAfxatgI8uBJ6i1Qpqx67h2aJ0CHaQmElxikL27Ztb/ElbAxA8jP
         QCO5/RhR1dlzlZwf4W0xDir60G6VtyrJd+WcClC0+TN/IisAwJjM9fxP7KQJSP8gNxWK
         1wXkIiUeJuLLm2Ep4rt0lzoLzEsA1Jw5kMj+P1+jgGvSugTc7wz9q7NEZ/ggsBSeHEFK
         JTYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375352; x=1797980152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=NOi1k/lmG+YynY1kMuf4/IAiH6sfWOpyZ81fEGI98m4sR+mMkVbsYrqgiJrQwJjh6M
         xa9zrFJMCb0qLVujcqdsBhWogFWgjKlbfKx/Wc//UgH0GTA5qiql7TVUu1xVVFqKHq+M
         xRUnUN4z08TGKEO/qHSWJ3ngCjFhyTEJiF5vBzn4IB3aL+8eR+A53vPRFRJ4x7og6DcA
         AJSXiBEfeji+dmGyZhtbH37Y0yhhlsjsNyUiWm1Q4F5ZSGWWlIchmsyYG0+7nqbxJaIh
         JZ7o8KBucB6SVMcFGW8HQlQe3b5TF62pWDRrh+DignMicP/WMj7ekW3SBb/yItkoEjIZ
         IilQ==
X-Gm-Message-State: AB4q+uHgMkiNEAx8VY1U9H69y0Fb0gLRW+wsi4+/Wo8MCbzZhKwuST4u
	ee44kGAKx+n/NcYyyVWyBQzo/44upEh/sZIeq7RCwTy8UbSteQ++espE
X-Gm-Gg: AZFdTZfQq5JlPuAsZ8cqgkXyVuorZ9kF5oBJdFlXzEJfKr7mAnKJJ2pN5yDWF52U+mN
	sh3diaytjl88H7aZyp3VXAi5ciNRCJZKnWucSvGH8sedYITflH678MqflG12jyc8MQZEDxwJSRD
	cKqWWxYfUCCPxxG+eBciIIUXa5WlyaCPwt+lHHgV1X+/+0dHnxxait9umMTwYsaYtNpv4fFlitq
	/QVe37x+Aoo5i1m0FeNHQNlfLseehUHFNQhWL6pGVCDy391dI8CkWMt5rvB9BRo0Q+mEA/yRFZc
	HreHm+1mlA0v4DV3QLXTn0Yzr4HFJbJDIbX5NNCctXiqYHOygGOwhTuKbR4WMNaIVB1s3ZzxxLy
	3O6dVWRnBUrwLtS2DFaRz1rS66Hu+HjwI6MNmzh/+spnV4EtKt9MO2did1+JWSWFMkl+G+fKAmA
	K8A9uUsm9V7+qDf/lpAzceXjF3BZKISJbFrCJu7JjfmXF4YIm+wYsVUW76QyqTXNMgBbjXzFaWL
	FpDh7jaKWM1oMF7obXTCm1h7sJvwp5f30Rf7BWEqnYv4Pze1VPeSDEQOKICHjno4T2fBWTGAnC+
	fPUH4i/0saP3qjRfhY6asLEnPsEbuDeRls5NT/oY7YnESgfyJxl2RXELs1hdF46TMwDBDmzTYRr
	MZDkkdTFbz/HIaaGxmAXmE8kJNgmwwvh7ZnObedYVHMKhQBucwfCYqFijlDVfrRdZRWB2hOo7BZ
	+YB/2jba713SQ4glGlP8UgE/nazXwJdeIDewTMH6GGOHn/uiZp3kwSk49n32zBb4ouHo0GLFxRF
	RJvXA==
X-Received: by 2002:a05:6808:67c2:b0:4f1:a3ac:a637 with SMTP id 5614622812f47-58242c346a3mr168053b6e.27.1797375352265;
        Tue, 15 Dec 2026 14:55:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:41 -0700
Subject: [PATCH v4 2/8] dmaengine: sun4i: mark lockless accesses to the
 physical channel owner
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-2-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a physical channel is released or reassigned, the interrupt
handler can read its owner concurrently with the update. Writers hold
the device lock, but the handler reads the pointer without that lock.
The compiler could reload a different pointer after the NULL check.

Use READ_ONCE() to take a single snapshot in the handler and pair it
with WRITE_ONCE() in the allocation and release paths. The snapshot
identifies a candidate owner; it does not pin the channel assignment.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index c877defeddfe..776b3951ea1c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -322,7 +322,7 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 	spin_lock_irqsave(&priv->lock, flags);
 	for_each_clear_bit_from(i, priv->pchans_used, max) {
 		pchan = &pchans[i];
-		pchan->vchan = vchan;
+		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
 		break;
 	}
@@ -339,7 +339,7 @@ static void release_pchan(struct sun4i_dma_dev *priv,
 
 	spin_lock_irqsave(&priv->lock, flags);
 
-	pchan->vchan = NULL;
+	WRITE_ONCE(pchan->vchan, NULL);
 	clear_bit(nr, priv->pchans_used);
 
 	spin_unlock_irqrestore(&priv->lock, flags);
@@ -1128,7 +1128,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	for_each_set_bit(bit, &pendirq, 32) {
 		pchan = &pchans[bit >> 1];
-		vchan = pchan->vchan;
+		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
 		contract = vchan->contract;

-- 
2.53.0

