Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665003;
	b=r7xM+2thPqVT+6gbRUCwy5PMgbyueAALntoCU6kOU8Ocq6iWAqVxiAfP3OCEw5J8SbYX
	 5ZuHEQ5od2IJlfxSkjnkN/UfzJ3h4s9tFIn0XH/ocCS9nW2GsQHQtvNX2hDH9O3vENr5q
	 9P4PqToqdnqvtfCh0qss0TTLNbFLxfnnA2P8F8OvXXP6KphDnnGTNEgGUBikTsMc3q5QR
	 LYWPbsGuQ4fkqLJ1Of3leEw2BCAdyiruflwFR8wsCnpAM431D8TE/t1RheednXJi63K1K
	 ixt3HOTwEF4BA+TTMg9x/jORZUF8wQ4UM4AQx4ASSfy1KssJFHGb467Q/Bc7lTT1uLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
	b=wAwuSQQ4UoyO/TRImXuQBj+P8crV2ZvgPcbcqNsh1qww0nXPSO33Q5TvyLOyEa+QpVyJ
	 h0qOiHDpyj/sokWoWVBD2qZeo7DfghbU/t195b7lG9GYKKjTyzE0H44hjWCHlM9Nx3pfq
	 fh1aRPqAKllXVT/nGD6QRQ5wJU24+15ttALCOWP+R9RM4PU9TeqIYHgoqOOFP2WAXDILt
	 rTpxjL2JCNHz6vCuFUgn6ImIRDO0PO8ceEQ3l325sgnQLocZzW5vthi0K+1++wWoGEHu0
	 LCYeUv4v7dbFF+GIDHaZMDgugxP+96xVRnAh3v/I6ts6In7wEUuF54kaRotep9RW8yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="leoNV6P/";
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99125606A33E
	for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 07:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99125606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leoNV6P/
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86611ce2fabso1645624a34.0
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 23:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665002; x=1798269802; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=leoNV6P/K/WI8C2KAfUc0Sazf4WIqmFXOCUzDNzDvuy+20qvA8Hhb2Bmzo2FgIGlAl
         507rGbMpvcM6MK0p8J2rcl9lO5duJq3DMKpMA8DCaxw8tjS/0948ChF1Q5We5SD1r1PZ
         hlzzF5DRlAFVVCdUXarqP+mJhzfYdxiuybV0vhB8/8xF4r2sYNy9aWitxyMjOO83OWz0
         2jGYwWqxWsHWdu3Gc9mgPyBt9PF+BXPj2TcLtGIxH/wmIp/n41k8viWn67dP85C2CMkq
         t2H6lbdA9ac6VwK1aHqvBWmii4dD87cOXDLYcowjrkNRvQlez+gx1dFDeevtqU8fPZEl
         P6bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665002; x=1798269802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=zkPN9AMqFsP2g4m8vdzk2gX7CJOctenrts7uQI5tXca45fdqXQ5JCQ21lq1dvJbSRb
         bBVJIHlIeXL+Ix1vuRRZVyJ2yoTQRt+GwVO24tetJhQbriBOSAfX7X25EA1Bj5/u07gc
         jWFdjmdXhsCel06kUlrsg0FV3RRygl6+U1Ty0EB5KwQzvJhIutPde0C7u9e6oDyFeNWV
         zHHd1o9EuvPQjrVRhUR26esrKNOSdvtYlGAzDPdO1Z8gGkyw49CPcbqE9CXG2C4FJlEu
         HAjhL6Kug/j+dP+p5mVW4dZGKjkbqSJ0I+MEKRXk1SyuaglPC+PuPLGSwQXgD/qT0yq6
         Ov8Q==
X-Gm-Message-State: AB4q+uFjjFFuqEQuP6hKI7+CHLeKoUX93+UD/nAy7l9RaIJ1Q/Y66/Fq
	omcj3g76X/UnVWjaMR5/qbEQqEloIsL2WMzAuIfsbctzCNOJNtoEUGlW
X-Gm-Gg: AZFdTZcyURD/k03lb2JG4wKIX8UoEHpB2IH1/F4GZ8IuXJqyXagDry4Fv4ogavgCnLs
	a+VGDggh/JY98CPexf116cupyzmjS56koPqZFIZ5Ob5XtKwy9mwQ0zT7Fs3fPv2+QUVXMNBtBXp
	MXp9NtN1Hk271SwDOhh0QcelCHAXr00TsP5MAw1t4D1Z5lOsbsImPPM4BKk+f8g2UYVqX+ies3j
	UPQ7/VUnyTkxyY8dnGa6Jc9t8JK42DaON/SBDajZMgGR+5ZD5OjffxO8XV3S1hUn5Y+XFf3Dz9U
	ZqcoUWi+yRHz35wf26kZI5+/9ZC8ywJcIxAmlVtSMgFoFSaAyFm0cRxTfQjheYtW0qClExq/HSE
	SX5mIie9atk5SYV6HSyjO/Ui3XUK4TiPCkVdKBEHP3kDRZvx2xenOai6BSegTaJdUnaF5d9T7yF
	03ErUIpCMuom7TbRLhbeaVYbKBnLhFVXceM9X7HwkJXkZAwyiCHPJzRzzCy7apGh/s8Da4tRatz
	w8TKQjQyFHyrj1nnoazWduT9xUsLW6xGPWN5cPCqWKKCuAd1xTArxpffIGHlAj7CXgMiULcEF3j
	CGTZJJe44cchqSqWqEQVBIZgCPOdw/lg61a7hV9/xSOUaRJjXl2Ag0qzIRQXk9VmTOReBuF/TZ1
	xZr2IrYaqzy9amXcomDTxRQ3DvC8SBCLCwRSH75MKJVDenGumNIouio4TeqOgUiLNpDHII/lVn0
	UwsGV8SNsZgEwYBVXO5LhAdXs7KdIbgwzgRJXvF0IBSWI8L9LA9YF3xmSLRpiwWYgWONwgqaIqA
	vM=
X-Received: by 2002:a05:6830:25d2:b0:864:9d4:8397 with SMTP id 46e09a7af769-8664ba1dd56mr854273a34.7.1797665002653;
        Fri, 18 Dec 2026 23:23:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:10 -0700
Subject: [PATCH v5 5/8] dmaengine: sun4i: serialize IRQ handling with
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-5-7f67d9962409@gmail.com>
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

