Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556736;
	b=vfsZ7lGDdYJREnesD9DGr/QjZ0Bu7qiS6Ha6wl5jESHPq4PkiBwLSkcB7ibB1J3pKTQm
	 AmDXdtFgOTdZGbmVFzqGi4XJlWrC24BK7wbQ0SiYUDbbjWTRjP0LnrSUoU/aJDtLRVLTK
	 2LPe0uAhw6SvIWpqA6sNqjYcFLvMjy4h0hqzwrQckUQPVQQIRrdzrteZI8cTxWd/PEWl1
	 E8g5luW6NGLOViNAnoPZW/8UTxhxFs5y4aJKkbtnOd1L/ZELrYYKxYoHFr+4TMW0HAKhm
	 0RNasHff0o2RBqo2Z6OIgvBrDk4OFcY31Q2q9sb0HrT4yrBwJhiyx4mYr0eAPEBVzUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
	b=vgSzScNke7ZzDziqXqXyBsDkR+qPoOAIF6i2Lkf14T0Vo/NJuUktkyytjo7CRYnCeUAh
	 THcZH/NKxzgOIsF0dQOj16Mccq7Rl3GGwqie87UCCz+BXDne1Oe+yYz2yM5+LUoIG9bZ2
	 weCimXJQu00sPuoWytM8AiJ+E1qdTHOPnh07vstm/Q806QtiaZrMKRUhHbvmcVU6Faeoz
	 qckueTZZbyI3wudVfb2tispqMWuI5Bp0KfDP4DIWQp2RKJ0yrMnrXaFkXViku9J6FiFHK
	 f9gzL8aq2kWpJyiLQjlsbJNby4ej9L5YNTGNgyYz5kyFvQ4VY7JQPv1+JqXxCw2EzAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G/70mb56";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354A4606A696
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 354A4606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/70mb56
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so3035933a91.1
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556735; x=1799161535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
        b=G/70mb56HfHMU/Rp9D9FkuiCXIRN78iCYyhIzBvsv6dck74L4ZvCP4xNk8H20yVUN9
         x1Zf9wj/g+0nP5QYFHclHiWwAV2qkKwFp9NKLs9rI30SkuoFRMkjbTgGviAbfqs1QLgn
         6SC15TfW0RDbA0ASbIx501CBX2zdJxAacN9gAR7poyL49Mhb/b8Iyi6+c7f98AWTrKuk
         ket6kcELoCkT2TTCwRScWWnB9skeaw2yHJmHP4Xq8NhbgGBB7pz0mCQP/08y6aI9irUZ
         /HQ6GeNjqTomNSTHSKpuLGysbFNlGxsyrx8T9vq64JDUNmuBmcWzNbY8vaw2NuA9g3e8
         Id2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556735; x=1799161535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
        b=dsQbkLQK2Sj0FX/e5srxBS/0IzwOdmR74pqjTFeyQkLbQUFpMJxbQ5L86ojVl8QD2e
         s/IvWOK1zYlyZJXqL/hhotkiaaZF/PLcsQW0QSMk6XQ0WG1V19AAIcSRkio6HGkXrz6a
         dnEs0lRt2m722gPn6S7NEdZs7ZOGvQKsgrwCMlXarmcnWvTbofl9oRwPLm4cdyLHWWg2
         tqn8/JUrlj/28bRHNirLLrV43XPOE4bOU4l3iZG7dp4C5hIN9JNYgNyiITUqk00/cSKO
         gfwne1ImTkxw0pK/Ga9SlRYSvJPXmZbncJq8DQ9wntMETatWw/469WgtirSbIBRHQzsm
         Crow==
X-Forwarded-Encrypted: i=1; AL+hErG1hLbE7UvAe+DvpJMShpFnbv3OjZjn6EsCQRtGijeusMXHWqOk81AeRL2j8LIZ0TAR9t1Z5RoS9Jk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE25urw4SJOvG5RYALF1DWm0/cORxSg993RXp2iYMdZJgJASPPg
	v8FXSQhuYMMck8XKFEf2iud5Bq2gm1WBrzmfjzcgDvJ7+vaCkO6r5PBQ
X-Gm-Gg: AZFdTZfhMO/9q5SorQZkUUhmKQnvaEEu6liUy7pwL14MTmqH0OUN0rvKs9W8M8kh/2T
	pfrdUI7iS21iSepr9rP+7ucpdLKuBayUpp/8XSXU8YrlsW4ei4TyLrYZsYi+jHb3tC+mtTp8kdC
	+kvmU/2adXnMsHgdadc7GBh0KOglHchLPbQDsY3+1h5P+Q5+CdAU4JiASfol0UEnD2hFuoygOJz
	ELIdDb2Y5QTPEoJqxDPk4Le1WRWnvDTW+Sna4ptXOSbdk5za7tPQquIAksh6vqu1F77hV+lELCd
	12xPsCAgXoefu+dlKNZkrRYACre564e6c+HxGBvOaKTejNfrR7K9pm83/UrfWeSYEBReR6rKg1b
	QzGWT2o/81cenNbjJ+g+XbMK8s80TQvqFH270ZoEEOF8qf7td0fInBlQCDYcQD3GObqC+Dynq0L
	wktKXEhxO0SQD4Z5ZIynbSPeBpxmeokTsDBgcRHSM2LAWpd7vc0dnnj+iyLIlC+bfILdARXDFSL
	nK/4IO0yS2kggDK0iDQnxVaAk09rDTMXCoEt0rN83Wa9X4SsyOx1/9lChHchvl7uMO9LD9aQyOt
	o3dqm5YQ3UpCioqG3tS+0dyNLmPMxZ7LAkj0/RdGMNlEQpcruXc=
X-Received: by 2002:a17:90a:6090:b0:3bc:be52:4250 with SMTP id 98e67ed59e1d1-3bcbe52440emr601341a91.38.1798556735411;
        Tue, 29 Dec 2026 07:05:35 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:35 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhang Wei <zw@zh-kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v6 07/29] dmaengine: fsldma: migrate tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:39 -0800
Message-ID: <adb23f2dd0129d91759b3684b61a6ed04574b1f6.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/fsldma.c | 12 ++++++------
 drivers/dma/fsldma.h |  1 -
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/fsldma.c b/drivers/dma/fsldma.c
index 99a878ed14445..f069d1bbff17c 100644
--- a/drivers/dma/fsldma.c
+++ b/drivers/dma/fsldma.c
@@ -970,18 +970,18 @@ static irqreturn_t fsldma_chan_irq(int irq, void *data)
 		chan_err(chan, "irq: unhandled sr 0x%08x\n", stat);
 
 	/*
-	 * Schedule the tasklet to handle all cleanup of the current
+	 * Queue the BH worker to handle all cleanup of the current
 	 * transaction. It will start a new transaction if there is
 	 * one pending.
 	 */
-	tasklet_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	chan_dbg(chan, "irq: Exit\n");
 	return IRQ_HANDLED;
 }
 
-static void dma_do_tasklet(struct tasklet_struct *t)
+static void dma_do_tasklet(struct dma_chan *c)
 {
-	struct fsldma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct fsldma_chan *chan = to_fsl_chan(c);
 
 	chan_dbg(chan, "tasklet entry\n");
 
@@ -1154,7 +1154,7 @@ static int fsl_dma_chan_probe(struct fsldma_device *fdev,
 	}
 
 	fdev->chan[chan->id] = chan;
-	tasklet_setup(&chan->tasklet, dma_do_tasklet);
+	dmaengine_init_bh(&chan->common, dma_do_tasklet);
 	snprintf(chan->name, sizeof(chan->name), "chan%d", chan->id);
 
 	/* Initialize the channel */
@@ -1207,7 +1207,7 @@ static int fsl_dma_chan_probe(struct fsldma_device *fdev,
 
 static void fsl_dma_chan_remove(struct fsldma_chan *chan)
 {
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 	irq_dispose_mapping(chan->irq);
 	list_del(&chan->common.device_node);
 	iounmap(chan->regs);
diff --git a/drivers/dma/fsldma.h b/drivers/dma/fsldma.h
index d7b7a3138b85c..cab33d010d516 100644
--- a/drivers/dma/fsldma.h
+++ b/drivers/dma/fsldma.h
@@ -173,7 +173,6 @@ struct fsldma_chan {
 	struct device *dev;		/* Channel device */
 	int irq;			/* Channel IRQ */
 	int id;				/* Raw id of this channel */
-	struct tasklet_struct tasklet;
 	u32 feature;
 	bool idle;			/* DMA controller is idle */
 #ifdef CONFIG_PM
-- 
2.43.0

