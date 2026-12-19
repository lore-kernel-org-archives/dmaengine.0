Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665000;
	b=Nis5rVx3QllPUlRcwXMVcJ5WTn4EH40dHkvSn3OD8CYZ1e+mWYM4ssfBTJJGfnXIVq2M
	 2SyuF+biWkauA2qYOhe9xpyypNiE+lxmV2eYfT2W0ai8WfspFxbynIXLIa5cP8OhccUbL
	 Ift7aT8YEg3JqbUj4u8HEzrvyDrULkGn7s8x8GlFreCxBFiLztQI4YWEiO2EeTQECVqq7
	 FudymRTyDKirW4kt2188AFMA7tgNvCQbE/At7on+m00JJtIhqUq8d6vTMbEk2A+O3LW0L
	 1i8JKGzx+hiofuSweb+jZhRsKxqDDS86FmXOh9x3d3Z9N1m18Eh4lmC8HJVUlqPmBZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=Z4SpfLBffcJECHlibZy+TcF3HYYxLUzUZynTdvyuQfxuPtDFvb5RTUP87M+X8gmxsq6J
	 7EigWIB1CX/Ds58OkxmcvyrxC2EDeQk+zC0d6ZFNIa24B2LO5ynebdxwwZC+K/Ra0FiiW
	 X3D83AXZPId7DQiGueYS3PFTSKORxK5nuNj6zRIWOUIfe1dQRg1fdLyXOcyd8HJyFhCuA
	 y5IRc92XBmmmNF84wqk4Nmt+NdonROXOtCMgW8FbME5xIurUeCswHayrFNoX1nT2k8PCC
	 Z1j7fR8xfBz8JebhRWMZETRrTuw2sbDzd4b+WgLKN8QqabJ775vf/l0kFemxvOWjmkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7ORfBiP;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11787606A687
	for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 07:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11787606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7ORfBiP
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8643e92736eso1741368a34.1
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 23:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664999; x=1798269799; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=z7ORfBiPUJs9FGO4r2E8mVuOhn0E3TaL+iNOLBDoJU6gzchfDdTzlTR+lDaWmvmOgg
         SFH6ZB+M94q6C7u2LHWVrFmgqsp+pTzlHBzLr6MYkPl2cYzroiHckorMh9FbpCD/oNCa
         Pnfbzy0M06mSe6y6eFwncx//cQRBLPLMdrJ7Po94YZ8BF3tanMYKDK3UtKyKAa6UoD/U
         SP7DthGG71FQbzRH7u0t2Sp6LMUMZ7azFHmbpBzeoxY6z25eN05G+vDcmNu9lsJwAIft
         US2lRgJvdtHpCWTJwQ+sBR+2Fcudtv7zZ6R4PBbJ+7vaUNXXXVBW6oELudFLxNFmO3BA
         TgQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664999; x=1798269799;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=TRI/nwuccK0RMWZqscITWw6Yxeb3hB1U3sCSk59oG2HKtM1y1w+n9IyXNIXybMKL2s
         kgaCrzqSork5SS5WFo6KR36RotNqulFYJad5vLmxSNdAuB9yQCDhO75e0REXKGfskG76
         KQDyO6wE+h/K1j/HcnwY9v0YJpT0tk6E3Gob8NVrt78gRQN9IU7ynlvG4KsN6KV15s1j
         yq+5aaN3DdDqPgT6Nj8DtgeGnMkEYWiqUDxKEslMc6QwyG2HDaUyz8WAK2Zs7pavz/Z6
         XIMLzNK7wA0PWBN07coZZubHEd40s9RCSIWfpYTw9iRGR0VMyhRzLXZ6WzOK8n5txFl+
         o7eA==
X-Gm-Message-State: AB4q+uG/gFmH3S2kxi6gOUsgk3pvx/C8090Y56TEIcFSCv3PZCotKWms
	GSy6IdDcxJNRTO5SVbJg7Zj7GUH3rxJutsGpK0423wq9KhNHBfu453+i
X-Gm-Gg: AZFdTZcNBOJKnsexELcMOyuZZdojT/t8pqXsoYgXlgPs/SlmjD103iVwDkDeV9oEHiC
	yKqShkG4pqsMSc3MJ/s/a5CkGtn1D1euIppn5qACLH4up9f49rKo6rCAPH5Eqo60hxv1atM4QGv
	VntUbBfuLBNlvOhiXXl2kyPrGrOm8UquBhz150SPcVMBB3dsT2n2Qtf+cEocffWmf4Qj+S1qWpY
	ysJcnNvI2ef4SuUPHo7/2fFqjjxLec9eTH7lzfAu8nD9l8RyseABdav/T3Vu5UdMsoLSPoP/es9
	G8sfknbpJeVQ+bFwJK/7waTMv5PQnYu1WB92S5b9C2DaSi8h4l5aDBZyHeAmDvyBeBxB9UKljT3
	ur3xHcTEjIFr+AlUib6yIm2DJYCfwClQGbaZa6AnqvDiQSgKPIC0EGpFCAUrnr7rYsGDaWaVJ1V
	lPXUEvEnQFJvNmziKN+bw8I8iKPmBlOdoK61hx9WfWd1Ous6xvjO+aAvM0OeeAqb7nLffud9Jp/
	B8B0PwVybybenY6wIi5dMyabzSd+k6ppl4gYFLsutCyPq0ibwoZg9U2H0BfF9YvAjTBhb+QWfKJ
	ttS9CcG7X25kVPSSjIDxFaNwkYOu5ReHSMxEWMpoBBflATtbg0C0ykqJEv+7cyvn8yVfd4kK2Yt
	g9vjLHxM/rsGEZj8SCAPO3VXFYHHNNzA+OpnW/ONwilvqkdeBkCKuKg3u3Zy0MBu9Y43zdzfm3B
	7XE+pAopu4DGbE+EAxa4ZJvIGSUudJAwzqRYnGPjV4ycDr6FqRG9K3NKHeOQE+fx7g4NsUmwp7M
	0G6d7nuzNkXN1WTJj+OhXod
X-Received: by 2002:a05:6830:411e:b0:862:a48e:24c5 with SMTP id 46e09a7af769-8664ba646a7mr899814a34.7.1797664999007;
        Fri, 18 Dec 2026 23:23:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:07 -0700
Subject: [PATCH v5 2/8] dmaengine: sun4i: mark lockless accesses to the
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-2-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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

