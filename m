Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491692;
	b=tVvylYs9wDZ/j+hmmMsElIMpR74r6qsMELoo0lZk7R0u/ZQSo9ynp16vifGmYUiPj5sB
	 ixYfdxpmsspBy9w6L0MwOdXJoYs3Bz5tq0g86Spg3aS7aMxabo+hC2nGP/dn7W+uNDsQC
	 AAjTPE2Y+pps+tn5a2Eihd9IKX+Sx6LRft5yuYdbxtGlDsKaNKPtIjWuJ5sipgrOyKFsw
	 htX1rE5iRXWKxntZqYkP2aFEXiBdpZyJvrE4aeln2TyP7FNwdVqdcq92L1n7dQYBH4cHz
	 bTcsBAp5MBoK7YmvGszeW+2RYzQaNljyhpijj2QSo5eh2OPUbkru3+xM/DqwVHo7VWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
	b=Ex8dXxBfHjnvAxHorf4GFqL58N04FVf9hy/qE5w6C4qoWe37gYoVkhHK84KpPKEy7je+
	 oNYTXBfPACTdrvvZTe51EAGtOd95HShaIiWtHzep4Xt6TR2ji/5W95vBHC6uzwA15127D
	 Qwco3KSsmccx/gsba1KOSlQuicWzDyaOXvg9cXPXCcc1zM960eCr8nVcTg+CMwmQmjKWv
	 jXG+TPCISoGlmdb9+TTEbU6Ez4kOlC4BJ39Cw/a1nZ97+YCCPKbx+2ySI9hj7rJV4VIqh
	 wbx2JQg0vV0WgE+LJlIFZ3+GfwiurUQwgCFQbmJ6MnAYVk1E1BwCxTz3AYO15WG8tIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nE9SnCPI;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F09606A6A4
	for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 21:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F09606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nE9SnCPI
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-72fdbc0d8f7so3296665eaf.2
        for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 13:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491691; x=1799096491; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=nE9SnCPIy8vyglcSvD81w1LGq6WaWvpwdGejoR/14sU8mjUZRLNa6LHWNcVe6vJySS
         ZLrm5xaIeMaY/I2xt7PEAqSL/CLaVMr0I0S1xbawWp1H8HxQKnnTMZN/9nuz55sWth/h
         3ULU+N+3SGEwHDCt7G+TzgPYw4QsjUe42Ls2/XYNHgCGor2HB38NPyqx3Sgps07aqBlh
         LSqyI6vm7Rxal8X/GXP/WBLxnpTydT3prBlpXcMFqTE1UK3URnuDH2/j5NiG3spAg0IG
         sRjjZZsDJjRXX9niqdXMHeKA0WtB8Jj+enAqNq4YclQrpYRyxOdLcz42IcgwZkBIkpNJ
         jP1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491691; x=1799096491;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=CNEpnjh6NdSPak71zqXjHAVTqnVVglL5xkFlYXewJ2lBojX+nKfHLuT6g5ZHiHVY+m
         8QNUuqWMXgOS5rkjFY0vPECEkmkYDNthg7RCaur932rbZSQ0QzaIXShu3Tqirbyox6Cf
         2RygZyTUrJVxdHJHhk+RYbeFuiSCFog4ua1ciQVC8pwV86tOtLt2dXlEIo/YfaidUVCE
         ji4u70imaHr8YwoAoZM5BL7w5qpIo7yLV7sZNucHUX4QeChBhF6Dv8Oeva+tzBV29fT7
         8wVVRYIn2YPD1i6+XcFucDuWThre0a9gj0qGcnWu9kPkw6xygVGG3TXdXYQ4vX9G1JDa
         NZ0Q==
X-Gm-Message-State: AB4q+uG5ALusfSeCwLgaMoBPEAC+v0pQA/GO6FPoFkRXcFQ4ma7oTZwA
	HbFY3XuKrjqKzF3/VVw2pbXYQYO6BCcnU8soTrl1uPgzCpuzA237HryA
X-Gm-Gg: AZFdTZcGV4FltOZGuvS941ntSMH99HGZWLlLuqAR+/hmrRYhlbiYe9Zmqo/QSlrqkPc
	E1QH2DaXmllx4THZJs5HyiVINTM3XRU5NYdWeUbfgkkBalaFJg/crQRfYNbzKHyQ1SzVN8jwpqq
	aqpsViRaa6hV8B/1/rAIGEJeEnIYvXUuKWXboMft1vN/jTEiLjmBa06zEzoZhBCLCEMq5rUiO7/
	GT3MQW2HRo0bB14kMr7RWFgBuYcldbq48yWq4tefagbr92Dwf6d1jSv1wCN+tVtt7w5OOvm+zLe
	kTJY5D86pFqsgZe0FHh7+VzBZjInzeHwtkp9z3Tu57GZEisDmVe5UKss5W4yigXAqnORXBUvIk1
	Ibu3acdAA93WcnMwBDUzSImPgaK/amNcpOjMSfJI+w6/INJ0bSxsxLuEIOSiiyHl56ThwdcXZ1u
	wZJmKx2lHeyUsDhyfcdtpT9Db+4xTg7TTX8vFKYjcVem9jxRSmeFOxcu9SWP+LCWH+4FRoLXR6o
	jkZiLVivA72z3qD0m7Rijhi1/l74ayLulsr99Mws9STheUhaklWdYokKRaJrtsKiPctnvid/h4t
	iCF+7GG5nDZjx1IZTR5j5S6r2OzWYw3bd9ubeT+Umf8lW1KKUkeIkHlQbyejsSwZy2KIdSjETT9
	E1zjuM/g7LvOpQoV6s20UzqJK88LtLSo2xFltdUAx1EW+XsuTIWjqMB9to87auQFZ/2rLll4t3k
	G4fN/Me9NYvw+UUIhMsTOIVxjg5AZtf/mYBs3rnQVhTE8SxeZHnN99IVIZL4TYHw7BViba8SL1A
	QNb
X-Received: by 2002:a05:6820:1513:b0:73c:4ac4:7ef4 with SMTP id 006d021491bc7-73c4ac4807amr16735189eaf.14.1798491691226;
        Mon, 28 Dec 2026 13:01:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:01 -0700
Subject: [PATCH v6 5/8] dmaengine: sun4i: serialize IRQ handling with
 channel termination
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-5-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

An interrupt racing with termination can access a detached transfer.
The half-transfer path reads the contract without locking, and the
end-transfer path looks it up before taking the virtual channel lock.
Termination also samples the physical channel before taking that lock
and drops it between collecting descriptors and stopping the channel.

Hold the virtual channel lock while stopping the physical channel and
detaching the transfer. Take the same lock for both interrupt sources
and check that the virtual channel still owns the physical channel
and has work in progress before accessing the contract.

For cyclic audio transfers that pair two periods, the IRQ handler now
takes the lock twice per pair instead of once. A half-transfer callback
can therefore be delayed by a concurrent PCM position query. Caching
the cyclic residue avoids the list walk, but the query still reads the
hardware byte count under the lock. Taking the lock prevents
termination from detaching the transfer between the ownership check
and callback publication.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 390d9943434c..d811feb5dd39 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -973,13 +973,12 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	LIST_HEAD(head);
 	unsigned long flags;
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
-	vchan_get_all_descriptors(&vchan->vc, &head);
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	pchan = vchan->pchan;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -994,10 +993,12 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 		release_pchan(priv, pchan);
 	}
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
 	/* Clear these so the vchan is usable again */
 	vchan->processing = NULL;
 	vchan->pchan = NULL;
+	vchan->contract = NULL;
+
+	vchan_get_all_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	vchan_dma_desc_free_list(&vchan->vc, &head);
@@ -1138,6 +1139,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
+
+		spin_lock(&vchan->vc.lock);
+		if (vchan->pchan != pchan || !vchan->processing) {
+			spin_unlock(&vchan->vc.lock);
+			continue;
+		}
 		contract = vchan->contract;
 
 		/*
@@ -1145,8 +1152,6 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 		 * interrupt (odd bit)
 		 */
 		if (bit & 1) {
-			spin_lock(&vchan->vc.lock);
-
 			/*
 			 * Move the promise into the completed list now that
 			 * we're done with it
@@ -1180,8 +1185,6 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 				disableirqs |= BIT(bit);
 				release_pchan(priv, pchan);
 			}
-
-			spin_unlock(&vchan->vc.lock);
 		} else {
 			/* Half done interrupt */
 			if (contract->is_cyclic)
@@ -1189,6 +1192,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 			else
 				disableirqs |= BIT(bit);
 		}
+		spin_unlock(&vchan->vc.lock);
 	}
 
 	/* Disable the IRQs for events we handled */

-- 
2.53.0

