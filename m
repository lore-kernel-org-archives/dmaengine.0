Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556751;
	b=5KWHiLNHz5b17eAu5WNJz4Ae7e52Uit9k3dOzl6Niubg6lmPmaNLPybq4Ivx6JUST4x3
	 SvlfNKTWM8UNbxClMkg9PpDhl7KLk/MKS8eN4+Cnh9abMmAS+ZXaBqOohoE0ulZjtUM6T
	 AeTBky1nfohXgChrOZq9c9WmmAvwMGZSQ+co1HwhvRPfSU2KfgP8gpcKGg/1uMpYinfIq
	 W3cIwKKe3/CbXI8vV38Cv8kctMLDYi2EApXzu+2BTpPAsRTbQ2oabWzzXPqnaqlhuBOrk
	 TdcRTWDMs1ryCKE/DYgXUedKxWm3P0rX+iHcIN6HUBnTJjl1HFklCoWpt4s6GXzFfaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWZVYXMJ24i6HitkrhsBkzSEC4LQIfBF+/2p5i6QI2M=;
	b=vaFvOm+XcXLaI9YDLC7xXRIOVZFggSIcha6hnQHOxHkBdJIljkouj6yUe3+op+uaOsqa
	 +nGgsbVUQ4yOQupIRQDl2BOWx0lyYj6hSqofZL1IfynbtIj7tL9M4Sn1W5MfRzjE2njPB
	 o/f3lebCFXihn5IsRCnzsVzvqLDMZ4Pjg6bR5mOKAOh0OKc0GoaqO7ujXXP34JHLGhLhk
	 gIULHsfZ3+Z51KvwmH/czMRo5onY4QG03SuRj5TPewLoZAN1lUh8xk9lx61Ef7+T7jtOa
	 gCxGrk3wFFtVuQAsGeCzLqx7Ag4xtSIUN3+j/TGFXeLq7yeyYgxoGxj7KTgzsmIkU2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFGOJh8p;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DCF606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFGOJh8p
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so3088381b3a.3
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556750; x=1799161550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWZVYXMJ24i6HitkrhsBkzSEC4LQIfBF+/2p5i6QI2M=;
        b=VFGOJh8pNYGiQlfg7yBz/RsUh/xVIphCSfCiLk2SWveRT4f1gWkO2osJ2oyX6Bw97W
         loT0VkqEZ2JLXV/apK5pjzRcIJcJHC8TgBjScJJM7fn0D1+8Y16o5seQYGZ0bT+eROnv
         WJt0kuZhtmtfDyyU7ERG0Spxy9J3/e7iOJQIqxXTvbLWeX5hzVYQpnWadoUoK55QMGXy
         ay78kN8hlVVF2ZkJzdH1Uojmn9kJZhzmyUe9r3t21KC1YrBhTIrNxdOh7WWJMWi0e8kn
         IJPdEUY4WWRrY2KWpIIxKSUzuaneBtJHjHcZZ2oCSHh3CCi+BBkeTM+oY0mz1mMT9vE2
         7KBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556750; x=1799161550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWZVYXMJ24i6HitkrhsBkzSEC4LQIfBF+/2p5i6QI2M=;
        b=lTpHy1c9dPQw0n5/jSRVwtTqyqXqDdxmxNEBCP5/P1NiD9TDP1LbEyUZkl7oRpSnBp
         gWO5BD5Bthw2j/1tb4EpnJTJaqC/peEcKUGIe954CpYAmnKKQfmESizbDFB6A7/dn7Jb
         Rhrevb3jWzDFIUyW1SrAbaVlH8ONWoXXC2a8kA8VzNwAi3vAlQsNf9M4Ib1c+Dp8OxVs
         qXw4VpD18Aj0dnmFH9uylnU5BMUB6oOQrlOiPygUgBlJaHsUMpP4rlAC0frYYjS1ck4z
         JIvgkRanyXAvDRBGWt4AbGwWiyRBD0dv2ubTiEgglE80XTGYungK3JbEW8vUQfuakzWJ
         LMUg==
X-Forwarded-Encrypted: i=1; AL+hErF4YQZWDg2sHYku044JUqJpSupsR6GZfOdQap//HTvnk20w/vp1EzhR4Iwy8awvaTqxRZy2JU+FoOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLIBCBszO6zNScCBrykZZe3z9lT0qHmK7RJjKo2+DqIBDtufU2
	Z/rLIiFfkTg7wFpXYo7IZNtUfntg4tCBj8a2agckgd51N4Tgx5fj8bZr
X-Gm-Gg: AZFdTZe9TaBjB+pHawHrJ6tV0ncAZX7T0TVCiAS2n2PortQyGRhfky6mmrmM0prOccl
	yjg32ZfBk/yy9btEd9kSgMJZtiy3xhc09TK7bHF+vygi/rbg1H1/fJ8oJu2+LFUKYHY9U6z36/m
	IqnWWOZWE1BKUZ10/nHQWQeblxoDuwMHmaTF61vdWCMTzb2OyqkECoUCg4SkjG0ICeZQKzFi+DE
	eGseg7eEKgRntdn9DApif025T4AljJH4NEGnWN2WieN8QvMhRuqjufGwT8oBsIiagUa4v1Tai2Y
	Eq+094oySP1CFaBjja4n3pu5QEcdzwpTQXnj5x752t/H2fhxCdWFiGE7fxfsrDPNE2zrwEW4zma
	aE6UB8xjf36LEelvuRryEL5elVY250EEV34aKtEDUS4Qjwo5kZX9fX4FJY5WmjRyN2igTyvZyza
	giW5Yz+YXckQecDtmFRMePkZ8S7eZs1y6hBLGv3aqv0oUs2zCKCBf6n70TJ2tsYOrQedOMhBurn
	R52krWvXtenJZgytnDqEtDlyko7iR1l/jZBaDaMxrgTb933ZSn8FdsFrq3vCGkTpBaLTtuvPn+p
	xMUcvP6ZgGoE/qoSHQCdlNRWrN9sD4NyngzDTktGjff9uAa0q0Y=
X-Received: by 2002:a17:90b:57c5:b0:3bc:4d11:5def with SMTP id 98e67ed59e1d1-3bc4d116f89mr7404801a91.40.1798556750386;
        Tue, 29 Dec 2026 07:05:50 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:50 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Logan Gunthorpe <logang@deltatee.com>
Subject: [PATCH v6 10/29] dmaengine: ioat: convert cleanup tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:42 -0800
Message-ID: <66d46ffecf601b3c00f5eb0eed5e46c79069cb19.1798555165.git.allen.lkml@gmail.com>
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
Acked-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/ioat/dma.c  | 14 +++++++-------
 drivers/dma/ioat/dma.h  |  3 +--
 drivers/dma/ioat/init.c |  2 +-
 3 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/ioat/dma.c b/drivers/dma/ioat/dma.c
index ee93b029f9e3d..c7a63dbac6e21 100644
--- a/drivers/dma/ioat/dma.c
+++ b/drivers/dma/ioat/dma.c
@@ -110,7 +110,7 @@ irqreturn_t ioat_dma_do_interrupt(int irq, void *data)
 	for_each_set_bit(bit, &attnstatus, BITS_PER_LONG) {
 		ioat_chan = ioat_chan_by_index(instance, bit);
 		if (test_bit(IOAT_RUN, &ioat_chan->state))
-			tasklet_schedule(&ioat_chan->cleanup_task);
+			dmaengine_schedule_bh(&ioat_chan->dma_chan);
 	}
 
 	writeb(intrctrl, instance->reg_base + IOAT_INTRCTRL_OFFSET);
@@ -127,7 +127,7 @@ irqreturn_t ioat_dma_do_interrupt_msix(int irq, void *data)
 	struct ioatdma_chan *ioat_chan = data;
 
 	if (test_bit(IOAT_RUN, &ioat_chan->state))
-		tasklet_schedule(&ioat_chan->cleanup_task);
+		dmaengine_schedule_bh(&ioat_chan->dma_chan);
 
 	return IRQ_HANDLED;
 }
@@ -161,11 +161,11 @@ void ioat_stop(struct ioatdma_chan *ioat_chan)
 	/* flush inflight timers */
 	timer_delete_sync(&ioat_chan->timer);
 
-	/* flush inflight tasklet runs */
-	tasklet_kill(&ioat_chan->cleanup_task);
+	/* flush inflight BH runs */
+	dmaengine_kill_bh(&ioat_chan->dma_chan);
 
 	/* final cleanup now that everything is quiesced and can't re-arm */
-	ioat_cleanup_event(&ioat_chan->cleanup_task);
+	ioat_cleanup_event(&ioat_chan->dma_chan);
 }
 
 static void __ioat_issue_pending(struct ioatdma_chan *ioat_chan)
@@ -690,9 +690,9 @@ static void ioat_cleanup(struct ioatdma_chan *ioat_chan)
 	spin_unlock_bh(&ioat_chan->cleanup_lock);
 }
 
-void ioat_cleanup_event(struct tasklet_struct *t)
+void ioat_cleanup_event(struct dma_chan *c)
 {
-	struct ioatdma_chan *ioat_chan = from_tasklet(ioat_chan, t, cleanup_task);
+	struct ioatdma_chan *ioat_chan = to_ioat_chan(c);
 
 	ioat_cleanup(ioat_chan);
 	if (!test_bit(IOAT_RUN, &ioat_chan->state))
diff --git a/drivers/dma/ioat/dma.h b/drivers/dma/ioat/dma.h
index e8a880f338c65..4bdb1ae937e44 100644
--- a/drivers/dma/ioat/dma.h
+++ b/drivers/dma/ioat/dma.h
@@ -111,7 +111,6 @@ struct ioatdma_chan {
 	struct ioatdma_device *ioat_dma;
 	dma_addr_t completion_dma;
 	u64 *completion;
-	struct tasklet_struct cleanup_task;
 	struct kobject kobj;
 
 /* ioat v2 / v3 channel attributes
@@ -385,7 +384,7 @@ int ioat_reset_hw(struct ioatdma_chan *ioat_chan);
 enum dma_status
 ioat_tx_status(struct dma_chan *c, dma_cookie_t cookie,
 		struct dma_tx_state *txstate);
-void ioat_cleanup_event(struct tasklet_struct *t);
+void ioat_cleanup_event(struct dma_chan *c);
 void ioat_timer_event(struct timer_list *t);
 int ioat_check_space_lock(struct ioatdma_chan *ioat_chan, int num_descs);
 void ioat_issue_pending(struct dma_chan *chan);
diff --git a/drivers/dma/ioat/init.c b/drivers/dma/ioat/init.c
index a57024c4b066e..ab5068d601104 100644
--- a/drivers/dma/ioat/init.c
+++ b/drivers/dma/ioat/init.c
@@ -765,7 +765,7 @@ ioat_init_channel(struct ioatdma_device *ioat_dma,
 	list_add_tail(&ioat_chan->dma_chan.device_node, &dma->channels);
 	ioat_dma->idx[idx] = ioat_chan;
 	timer_setup(&ioat_chan->timer, ioat_timer_event, 0);
-	tasklet_setup(&ioat_chan->cleanup_task, ioat_cleanup_event);
+	dmaengine_init_bh(&ioat_chan->dma_chan, ioat_cleanup_event);
 }
 
 #define IOAT_NUM_SRC_TEST 6 /* must be <= 8 */
-- 
2.43.0

