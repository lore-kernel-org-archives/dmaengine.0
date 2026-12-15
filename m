Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375357;
	b=kNIWNnCIwso6sdfvmWuAxzwFuxoD7F+wBl5PMmfkHnZVKToY5Rq2OYx/RHRMgKfKeBw8
	 qpKdH/MlG+Fs25FpNNgh5p2A2wLfwSF5+ar2U28tmlCEDjJNfOt5CfsS3ObGkNRi/2CLQ
	 liNwIyNGUJgFD4loiq8VQ3DSapU31CRHtaM3rzIfzRFWa1cpk/Yt8Wewntt+89l0dWjKL
	 IjBBEeLiPEzNbVpvA7MTt8G3pP6I7UxMsF+qbQy2uG3kX2vgHphRmicEfHL6V4gRzbp2i
	 ZDnJi+J9Z5uWddrTtCqnI6zIU9k8t+46XwVRBkWJQ5JEWvtFIiHEpv5rBc6gOSv1Kzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
	b=2qDarzB2gv6I1TQjyo2SHFZBwLbLfW0L/9/qgsgKSNpANk9SiLnS+W9tOg3KIE+62v7b
	 psVdhF1+J7GPcYIbedP3rK9bma2Gqq3cwpuQYLLIS/Q623qg1/U5nOkk8prHf3vTQ09Kl
	 Q7omA2I/2OiGqRQ8rinidU6VyBdRDTlaCnyJxDYamL+ia/D5pJFWciAN9qCnQ9oISwI/g
	 OWVV246F6YwNaDeqKlr6nBIxoDh/b3t22YoSQHtI2NYMU0Qcq6TJF38fyCdgXSk68KK0M
	 5QzQBbBPPtl/0hOGV2zkTICgQX/O/D9bR1/eIa2y/Oz1DcqZaHZcIoCGQH8Q6rB1tQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jk6Kd7rt;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DDB606A69C
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 22:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02DDB606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jk6Kd7rt
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4f14642adb4so785753b6e.1
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 14:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375356; x=1797980156; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=jk6Kd7rtoJ07qlqCZp2wKVTxLGyte5fEMSqa024BNqdVUvKcRzCpDaVEcYilM9cCAL
         xgYKT/QpTjUDAe+RuKa9NWBYEOS5EBhgJOepWnTCT7V3lOJlPqHmugjxINtibfz95KpN
         tmlVbFhx6stKdhEtrYGy5d4oWC2QYeh3peytMQfbsG2B/XZnNQv5Arqh0tnXoUDQ9fjS
         RDtZhSCrxbGdNgyUaV61UN2Aq+kibTove0gmzdlBbCXD+E7LewKlecbZ2RZWptSNi5L7
         nxzLHQlsBJ+qVgjHVNU+LAow0behXQOgYxo2RmcfUXwgmO6kFxnR2NdjNDTCXP2rA3vS
         Y2yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375356; x=1797980156;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=vbdI1suK12uMQCytLnA9caAIncWuzrHgQuF3UR5bVIlB0BWxzhScy0eNNXdWIMR6hn
         adKkO0rhr/6uQj4FPwABkTnd2oy3lvEN5dLEV0Jf7GP6cTJ1Xds/+6efEBF1LY9TGxGf
         8di7tQ4JGurdDWxKCb/Stpqmc4wczSO3zSCx82n7jNZZn4Jfybio2xzTC/k9TXog2gnt
         aez09oQG6wJIuMKi6VEgv/BwiCQdH+33L5Nr7G2KP+3SFteMrvyYPX1e7OPh1F1qa9rd
         YnCdYAMl/QnxGnEYmrwD5WN0CN7ZvJ1feByLRkMC5jG3rExwANOtrV0PS1S7P0Qw6gCu
         Ay7g==
X-Gm-Message-State: AB4q+uEc8bVQFLvONqP4oK5HvywyPSw7SfMQ/CGCrKqQ7YezW5+AeJzQ
	65kmEpuVuoBMsiusJH/TRmxN9hSTRG5/LgDPt5X28gA9zlS1hYfcApWW
X-Gm-Gg: AZFdTZdnEPUb20SQbM1qOc4nbCvdKqzdme2FRcV6nlJGKX3QGO8SoE4Aw6zSzvXBVvL
	ZL+Fu9eGMLOd7WICuU5IZ0efDQvCoKLfQZCr08tdr3k1NXW9MxopnvhMhNGjnhMW2oaMwOSvoIy
	3Pod8htprDMlC2LdDIcK9GSW9IWxDSJkONCGPwDDZg8offJ4LOOPY5Oop67VrnPW2ni3bps42jx
	8KKOZfvDWTt6nwEHCFB/xdZlWTpaAUGqPhn0onc4UBELtkWB82a3scOiQEe/mW1EHz+wjGJFvgi
	gIJ38c61YmmXaSer5y+W0DSUuSsdZbEEjUQJAPX5prxrsK7GuQJ4AZqU0KYRqN9mJtwk6adz7mu
	8bchf040Ud1nwbIho9mctL3Ei5C+1qso3VoQFuJr6iiGwea6IcpotqEiWxTwl2BoUApsDjXBbdW
	6mpppJwoLRjGMy+ucvtPHhoDZme3Qg2OTrzDzFYkHO90unPwQ1oNnTeMQzPKPzFmIO5mxlXfVUc
	Czq5F41bbffhMWPJtIxvFBg/e24WdkF19x11pjYR3LMjeWcbmMLIA0OAdkegwwRxc4QEhZtVKTZ
	h34PLWRAnK7dtx9xVdIhphGCCY3JXYcHZvC28xJ/Fy7g+CJpD8PcBf269qNVfIUlLy32+PtY6h9
	WzQkdBqnakVE89/JCCB4o+1df1kSc5C23Po5mPdDUEl2DP2cKJS6Ru+CA1MRIcj1mAzhooQI6/B
	FUfphpdLOvIlhIiXqholsy585/pxapmPP4Gu4VFK4WSvW8cQXuCfpTZTrtu/DDM+iS6KEbOP3wu
	3wH1NSFgqzGxA4BWpBMZvcXaw==
X-Received: by 2002:a05:6808:3198:b0:573:8745:a983 with SMTP id 5614622812f47-581f1e3c289mr1267852b6e.27.1797375356042;
        Tue, 15 Dec 2026 14:55:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:44 -0700
Subject: [PATCH v4 5/8] dmaengine: sun4i: serialize IRQ handling with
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-5-e71a5e5a8994@gmail.com>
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

