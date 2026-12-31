Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733565;
	b=v5ZQ0XKZeyD9EG25V5jije5bbY8O7sq5KKwHkug2BYrIIDeuGE183mkyBBevaikN+hl1
	 Ll+0geyl4vNh1Id3UTnUoVuXT9CCP8yCJQqWOP2+uPQfX6xrJd6s9Ncca7/s5hK6gI0Xr
	 zoh++jVupsetf0eCCRX0zS+Q3VrGZwVjdnmo7fcvUk8ni3gxLwcvxEo+ChEvG0sDxnezD
	 zv0FfseNd45Phqpor3zU6CM5nEsUU+zBvIrZMKvQKqjrQ5T8a30aSuyT7mUbhNx5/f2IR
	 rYDCKe7BaTeS+YWG/d76VUUOJV4/y6FYo1ro0L6kzIY25AquGNBm1QOa/Jfk/U0JPng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
	b=wQ1PBO2x5GeXGEpI7ycs13v+nQBtJm2LgD7PQz6l6oHN5+Vq4Vaas5OJMmiESrn6CUOE
	 EEEgAcKg5AfTL+3+LuH17xM4CgSeynoGi0dWmURXe8VgcQFTxWe/DkMgIeKhasIdMdrGk
	 dXFzrxZnpw4k5PF1Dm1Zh0L/AIPSGjcwri+q+vcb+YpWTWyNPrflToEj2MW/ndAnufg5u
	 bc90GqgrY1BWU/5zMQnE0o4hEQAG68lChJXm8YriO2Y62RL1IbxU7JjxxzdcPYDrjLxe/
	 Ki/YuFMiuTDJjIHaYcVq6vkX85/MXLReeLwdz+hp4ZkeUOBgpSkFPhYnnTYB1TEGPAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RC4Mvc3K;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0B4606A6B8
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 16:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0B4606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RC4Mvc3K
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86851905879so2139342a34.0
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 08:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733564; x=1799338364; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
        b=RC4Mvc3K1TEiyfxRl+C+g9sp4t7QXmp/VSgGwBzyvPsRD77f9pLDKjp27WvaB0dxng
         Be9T2Svz8wFvUCh9zpbaGxQKX/VyqmMLA4n5uKpkinzFcGlTVxhXZLpNnF3/vr9qeJvG
         Hra7TFaWGyvtXEV8ePEWDyYdqmqlMGaHE5wTl0Bm42IdF0pSoUHdYH1B5TC4rEQQVL++
         B/mldwCD77RUQCMkq/27Rc2Y3dBTOuCD0TVYV7EmXH7uHySMllK/Iy1ypFPSyiHsP6vX
         Rm7XBDwJznGtSmOE3C02EBft5PghOTHPN3lKyDgTm1ZJIHd38D4lY6B2ncjKAFvHH+tD
         VdSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733564; x=1799338364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
        b=RYBg/6YVksk/MkIKN9qSblNFWIprKJkHSTYQJor+R8ZB5a4s4w3L5ErpfPOGhy1pae
         oPWX8OvJiuLsBkRXDZ+O7ABIB0JemV93f0nKqxbMqT/7U1vdPAxBY1kyyXfLKCBPOC0I
         /AtvApB5alhhSToGeLGqltFlZK6yrtwdPeisCSO1M87RxdorKGAzr9n3apV8U7aIj24U
         QVRWpOd06oTnyepgLDGrWvcIDDKEMP3/phIKHQi0Vv48prUVZ0onOIOwyY4vaWcXZww+
         P/aPAN5DVcS9E+zXjued37hgvl73pdc+pZr4HAnD3cx19S5NPryelrF7+euu0KQInqkW
         kaRA==
X-Gm-Message-State: AB4q+uERIMoJy0Ssk1HY9NoFRtDTkd++5CiyaUXSzVZNchu8VbrI7nz4
	GaBJNnubeKDK81UnPH6obRCIIuEWc9D3qMk8jKRY/XPvvk10/gCOIGay
X-Gm-Gg: AZFdTZdL7AEX0hHasrIabPWdhLjz/eqTOS6aUOAw0KGbazm0TUvZq0MlleBxe7fdIpY
	dawX9p2fGqV2HMG7oWzDD9DIsCDVGVUWVdSeefpK3H6UtRc3XQ3MoS3yYCvZa9m78cyeUAOaaPE
	1L80h5qMBALxSpGifTGSGgYFQqegxgTjIsB9XA7dk9bTyAiwXIJdjzIC7Etdajc2FToz200otg2
	h7DozeoaFRDXyN23SNSUiSSAUBhS+TsTRLFjF+yGrfwU2B4Cg3eArNlLSyD0in2pvFRwyAIDCsz
	BMyCJQXyTXyabhRvSBvfTGmuYupUzE5Vu7o7OEk8A0b5QAalWnPOnSq3zvziztar6BZCtM2WeKt
	Qeoe7e0GI5e+Nrbt00kGE5V7S7xmZopAFfWIirA7cLbz2175iRUVdW92vu3Bucxc2Hy6V1q9A2q
	Yhzz6AGDIVo7im9pgvohaF91tJpYgzPxe/maiDhVSTkOwZE9PnR8g/bYQkPriDSKclA5FQRgZo5
	6MIIYHbgx3H9Vcwcmy09e+t91YqsYXSqZmVVd00C2aZOJvWQ1+v+oedBCANzsUPhEpbuSHIjryH
	3bYcTlxwWzEJ4FyVihI4m6OhLxaluH5sQHZ/RMxTZYHcp0r1386zpmpSS1r8dEdB6OpoNzSa9aQ
	PMtSTNQigElXSBanWKEZJLV361CVVOGmxlbpDOYkkXm7YYFc0NRgZX9zfQQatjQNp6ff4kmWB9A
	6b6iCNn4HFZZ0APeLfJyZjORJV/JVP+EPrK2kv86q/c3bBQEjebIzs8eUs6PdtSoaGyG6rSgEvN
	vMf
X-Received: by 2002:a05:6830:90d:b0:868:7318:bfad with SMTP id 46e09a7af769-8687318c051mr7415230a34.10.1798733564102;
        Thu, 31 Dec 2026 08:12:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:34 -0700
Subject: [PATCH v7 5/8] dmaengine: sun4i: serialize IRQ handling with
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-5-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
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
hardware byte count under the lock. Since all physical channels share
an IRQ handler, contention also delays later channels in the pending
snapshot, including cyclic transfers that need immediate reprogramming.
Accept this serialization so termination cannot detach the transfer
between the ownership check and callback publication.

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

