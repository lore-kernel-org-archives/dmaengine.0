Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556729;
	b=ueNJ/8jS1fQd32qpfAYsVJB/yX+7coiOUqGH6hAfpxNPOe6zv6Ec6/AFv5rpuJIHlo+z
	 s0AcTfNopAfRnf540kQI+ChPVVPPKdwu6OPPsUmDED8s7n5N2vcsCi26P2c4Bv5coqgFR
	 HasLj7yONx09hHKwzOf4K38aZphojuJAPkK/1JEyaeNxLcJmYT1A/8WEnYBBu04MyJq4u
	 hooVU1WzqxQwUt5S7tapsRZuSqoZgVi10eWrlPFjdUOjgD6/r/xUlbNHTaip92SsljV5F
	 QrLmqexBa6YdbHufeWzrJWYE9uT4LR9dd7GkzRFYNMHCv/7pmwYd+x33zR4I54Igg5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
	b=tPgjvOIDin88Pqsj35ozWHiuQTi2QqECtA5LGSINGW58puosgzoW9wxg5u1XXS6bZxv0
	 PwP7LlagwmG0T56XLC2x0Ec7/0kPaw5BBTkWaXvTwciPuHLa5LElIsTLzymz5GW8MH9ns
	 LCR3sBSuG2qneVZRSfS536f7LQ+v253DPOMHjm7BIqzw3r8htSKZAmQ/I3s49s0WJP9Wg
	 rxNw+7P5PXrnyruGd2yFMneF6jTRSnGopd3sI0SMsj/PkDb1XmKherRg4m2lwhOY/SfCJ
	 deRPpKM+Zn3JXh+BBogP2vLPigf6f+0ndBsucLf4eVSpd6DpkcA89NpW3MmDdEIZwWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4CVSiC3;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B696606A686
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B696606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4CVSiC3
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso3036989a91.1
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556728; x=1799161528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=J4CVSiC3oxnqIZZ4A/6hyOAXT+O9CrGOEF91hK/Kp67DZbxdTPd27sXNY1wvMOz0Je
         QGB47h68AWQ0wLsVQR9d1nZtypDI7pAXPcnUAg8X1bu5aE+fcVZiwG28Nn7gfpWsRwm3
         apC2rFUuWIT8grPBW9l+xlWhtAIcG4gaEOHDdt/IR0XzRPJh2SXwwCow2xwKKknNbX8c
         WqLasBFLbB7dUA6y/9RlnejxFVPRsjoo6r8AXt9xgPAmWNLMefGdVLMWryuPFA6QaD49
         VHWswzONHBLRqxADLOUCBixhxVt+OJvnE3M/d62Ot/F8tnQia+Llwqfm9nTZkg6kiX/1
         +S2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556728; x=1799161528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=XmEholc8ydsYjg0slYI8ERMiDqd8kYUnUXGbsy1ZU8PNY+0J7JGiRuV7raNdp82ZvP
         C/ygPyptU/m4zIrVaMgTioreHGTgiUmNVeHhFwih7eYnIaeNg1TNlTUWRAVYlHSDc2za
         HLpXygZy37X1QKh/mrMQTkFj9mqdNtYdJgYvKy5/DOQyLwzIPfcD9f580Ct1HR2nQpna
         xyV7BmXwdGh72sjG8+YRMZhxfLeoQ91WK4ONaaaEbQFJPBAgZhS9+eWZCO0UjHRV3NIk
         IWx+zMyRQK3PUHm/VHCoVTUd+v2yF7t4H0R0UOKch25L6wnPgmaPyUU3Dw0LkwQjwYiF
         hj+g==
X-Forwarded-Encrypted: i=1; AL+hErEinTk7XRWn0ODfmGJyTOzZX1yVCL8PpVFmxmigpp9vKAYl9aUtRaO6xD3nXpXU/ZlLAeXerb02QUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvX9oVh3TlO6QCicoIGkvwMbP3UpWnb9aPETjNcYK7VZCEBAS6
	ukT07W2MRMnBHMPIwnlFlaroShBd7wgzRss9pJMN7+vbLtnbZiKYmluM
X-Gm-Gg: AZFdTZdR4bpC9HWAde9ZBZMmgPQT8X6dzvd0Bfyxr8KdtG8cPBpaQ4O/OQgx6vWqboj
	e++zLyQjZ9u3sQHnbPl9i3vlezMnydwpwDIdfdJoGEEYR2Csyxyzin+l0wgi9/66hYCHnNOAW0j
	DIvhvEUurcLn1Ut6dfi6Z43DM73fxcCPhNFMtDEDRXm79wgGzD05vTaM3mabzemUIlRR1FZaAEl
	OFRBszf8pCW/+blF61/CuEWexVsj9j25Qd1GQq+mi0WXjI0rADQ7Vb3o/6hgsPVDRnra6aaRYuc
	JKJIBf1HNHDtCB73C+b9U33mTSaFI+N+GuLr/rkotHeooFhhQ2ifImfd2xs9gF7EbrDoSxmreZd
	w3vxw32F+DTxhGhr3Rq4QraC/r0ByMgdQiaLc86QJ3sGI2KD+Dfg6tB9FzY8eNj6TqVutCp6E5m
	bvSEArByfweVRoCL4yA6zz9REQO1kZKA9icJ6d90KW0YHKw5O9eLb/7U+vIUSLb3t10pgo43B3D
	6G57TEh11inc8TimV2Xy6cZTlbvwUbSKy2Sq2MZtbHRNoyXcaUGYHnV0Xum4SN83ayJf6iHFhCv
	dyCZiPDfpioCvZTE3SWdBNxifiu0mbQA1JL5D8JVkKJanm8BSTw=
X-Received: by 2002:a17:90b:3fcc:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3bbbb7c6b85mr17508176a91.63.1798556727839;
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Frank Li <Frank.Li@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 04/29] dmaengine: apple-admac: use dmaengine BH callback
Date: Tue, 29 Dec 2026 07:03:36 -0800
Message-ID: <8b923b6044e7e870317f324dfa7a01ae0af59ea0.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/apple-admac.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/apple-admac.c b/drivers/dma/apple-admac.c
index 9a1c79c12268c..4a4ba4a3e7fee 100644
--- a/drivers/dma/apple-admac.c
+++ b/drivers/dma/apple-admac.c
@@ -97,7 +97,6 @@ struct admac_chan {
 	unsigned int no;
 	struct admac_data *host;
 	struct dma_chan chan;
-	struct tasklet_struct tasklet;
 
 	u32 carveout;
 
@@ -530,10 +529,7 @@ static int admac_terminate_all(struct dma_chan *chan)
 		list_add_tail(&adchan->current_tx->node, &adchan->to_free);
 		adchan->current_tx = NULL;
 	}
-	/*
-	 * Descriptors can only be freed after the tasklet
-	 * has been killed (in admac_synchronize).
-	 */
+	/* Descriptors are released once the BH is flushed in admac_synchronize */
 	list_splice_tail_init(&adchan->submitted, &adchan->to_free);
 	list_splice_tail_init(&adchan->issued, &adchan->to_free);
 	spin_unlock_irqrestore(&adchan->lock, flags);
@@ -552,7 +548,7 @@ static void admac_synchronize(struct dma_chan *chan)
 	list_splice_tail_init(&adchan->to_free, &head);
 	spin_unlock_irqrestore(&adchan->lock, flags);
 
-	tasklet_kill(&adchan->tasklet);
+	dmaengine_kill_bh(&adchan->chan);
 
 	list_for_each_entry_safe(adtx, _adtx, &head, node) {
 		list_del(&adtx->node);
@@ -671,7 +667,7 @@ static void admac_handle_status_desc_done(struct admac_data *ad, int channo)
 		tx->reclaimed_pos %= 2 * tx->buf_len;
 
 		admac_cyclic_write_desc(ad, channo, tx);
-		tasklet_schedule(&adchan->tasklet);
+		dmaengine_schedule_bh(&adchan->chan);
 	}
 	spin_unlock_irqrestore(&adchan->lock, flags);
 }
@@ -721,9 +717,9 @@ static irqreturn_t admac_interrupt(int irq, void *devid)
 	return IRQ_HANDLED;
 }
 
-static void admac_chan_tasklet(struct tasklet_struct *t)
+static void admac_chan_bh(struct dma_chan *chan)
 {
-	struct admac_chan *adchan = from_tasklet(adchan, t, tasklet);
+	struct admac_chan *adchan = to_admac_chan(chan);
 	struct admac_tx *adtx;
 	struct dmaengine_desc_callback cb;
 	struct dmaengine_result tx_result;
@@ -909,7 +905,7 @@ static int admac_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&adchan->issued);
 		INIT_LIST_HEAD(&adchan->to_free);
 		list_add_tail(&adchan->chan.device_node, &dma->channels);
-		tasklet_setup(&adchan->tasklet, admac_chan_tasklet);
+		dmaengine_init_bh(&adchan->chan, admac_chan_bh);
 	}
 
 	err = reset_control_reset(ad->rstc);
-- 
2.43.0

