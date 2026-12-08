Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743307;
	b=zCGfoWJlgU8dLIrnD2y2VUTzC0p5CPQ2/mjnFZP9uyXNt9AcEut5IWMWCgLZl0Rnj9NY
	 Y8FnwVm4XHwZj+KbBUWymcjlxnxr2477peuFrePyYoo29FQaiV0FYJ1rGy+qhDuaQwNXm
	 y5sxSWnyMH3kbuxtg/m2E6LWv/n/1p6ioHNV1c2AtGxdWB96ESATO7YCldH13kvqiDPWE
	 etcr7t+/N2AcLnkAvzFFllsM/rN1000Fv9dmvqPG59c2yQXsIkdb9oY/6gTCexJ8bt3MT
	 p12kYB7AgdTAFXkmgaitdUBgezjnCid5dKMWOXak6Nr/q2CY/DkVAD/u2uEJFhgNo2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/PQq03KrhRTrnndqgw8mhmpA9iP3gbVts9Ezj8yhckI=;
	b=xRS3Ye28OR+MU3z9P2OB+zag673AOdo6YI3wO5RLid3MTMJ33qOHswtAX0fW3uGF0bAl
	 +AQsVPtWfPcf/cGeGLEJjvGoOirvGlFMeY+v7lG81uru0WlSEQSWRPssjKXva4ISdn+q5
	 sQQu6/2I/Wc6nCxEYY7zt3FseulueM2yUfhrjugBbF/Nol2yC7tA7AGtpvLM4Mi704IWs
	 WoEZspvp0AvP4hGIgR7XsWPVUnwE2s2BgJztI0jqm0ZcrrUuDGETX/2+fA9iC+jUaWASR
	 6PRkSs1UViMuByn9JG/Q04ZGM5onbBKR/9EyrFGDx3rQ+q6T/NziND533q7Hjlff77A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRmbI47A;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5086A606A695
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5086A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRmbI47A
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so3244586a91.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743307; x=1797348107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/PQq03KrhRTrnndqgw8mhmpA9iP3gbVts9Ezj8yhckI=;
        b=aRmbI47AeBan+jJxeOHO/I7A7/FFXLbGBvt3qbni1JkrDw46ABBiWeAVdut7JE8av0
         ycXLDzPiTvGRPZsX8UxCQwpbFiHPw1nRNOmdAYX/57VVmWlipz21hHn6P9uUfObVFu9r
         G+wiQ3Eeoi7wPvTUkMehdWqkfSDVeKQl5KvLReS6e3A8zqHQ0qLIkhFE3b6+hgVNWyXn
         6eAAlMR1boZaqhWQU/mH98mes24LT9GYINGL7cfJtbhrMFvaR87RhFsCtcdA92bawC4C
         lmTV1oQSMU9GxezjyR+QHwSTNIZ2w7vUJpwmy9pAAuVyFi8wPpR3Hue3ACmJ5ifIy6qV
         yG4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743307; x=1797348107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/PQq03KrhRTrnndqgw8mhmpA9iP3gbVts9Ezj8yhckI=;
        b=fThy+KxmVNfIAaXgrNOJarmLUxHOLD3GZwZv6GiY5kyMC1yOf7hLhOGNWGs5HiFKps
         En7JYWRUl4OW3iIdbJgVoEAw/kiDlYwL41Ec3gko6XYPb9JtEa/4ZIs0/ZTZf9nalC+W
         atHEKER/Yd0lBCNMeu9KMJhV+ifd4f1NE7b1Elxa5kyQRjqUIwaZEtuBnRTuXWJq7m44
         khiFQqEoiMPYrGbU2sDACZ56uC8M/QrVxISX/G5dUDinwD36fDAZBksi10XvbrqxfbTP
         4g1eW0de0eGjkafKQyQajjHAouAydnaIS1GUDzFIakit6/4AI9Nv5HS8d88FCrdXTqg0
         kBoA==
X-Forwarded-Encrypted: i=1; AL+hErFm4d7tCrTJUDQkvlcnarhRPoHaGcU8m3NOT63I5ooXRSq6Z8xCmKG+7VbnJoZUehUsVYAPFyQz2Yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo1JmhW9564KpcpPlbsPYVnZuurK7kNtHJeHetN+bbKAP12B1l
	JDbe9CJ3lofruauNEy4FtJP6uTBfQgpeuerXPcAX5SrjlA5hAGlZrGmF
X-Gm-Gg: AZFdTZfVCpspOuSO3XkAQYbyzqC/tP1ujNghc5GlscHEnI4h4WEkkMddp2w1xFnychp
	8/7Pg6mwYU6Nhb8ySm0ekR1Zl1MYD1hPR9/K6LfHKG1xIVnH8I+DsMfxWTJpFJRxqqiaznuquOd
	fwA8KZMOULcqQ3OUmbBYpShzvPoXUr3uLpzfSUTirlc2ZACGOYcXFytvLmov5nIH/0s4pxUdDQA
	d5jEa0DBn2IytQpOu33NRnFGjOS1UkkR73qTPTnOOesgvIQLnnp4ng7EcaYqVIqxpivW+VyQTba
	FquaqbKIVHSqzno1XYj1WpMSZgbP01yB3NKpHwgCfFEXvNsBFv8LUUhHuJ3Br3KPzLGiXBLax3q
	SyuU0K/g4+QHW8qVgG8+UtUm0S+IvMLp0AOLJFGEYY2Mmcc6MvPwF5G6ENrqp8jv8neolGarH09
	s6F2LhghhoiaTYZ6DHmnbYf313h7z5ksKhtvOCGwQS/XckprLneq7MQl5+pOhzYzzVaiWMqF48j
	wPBnuvHRulr8RSbvCyWw6fPusKYwOA/HdD/SOzeMhuvBCyySAtayxxx1LAdIVulWoDGICNQBMqF
	yFueIegKNP5FoTv4VoHbd0aNrstaRPM=
X-Received: by 2002:a17:90b:4a06:b0:3b4:d22:8601 with SMTP id 98e67ed59e1d1-3b5e063ed41mr13340596a91.23.1796743306740;
        Tue, 08 Dec 2026 07:21:46 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:46 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 08/30] dmaengine: fsl_raid: run completions via dmaengine BH
Date: Tue,  8 Dec 2026 07:19:25 -0800
Message-ID: <be05167a9c9e3c10a5f87964ad394cffd53ef413.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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
---
 drivers/dma/fsl_raid.c | 11 ++++++-----
 drivers/dma/fsl_raid.h |  1 -
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/fsl_raid.c b/drivers/dma/fsl_raid.c
index 9cc289f7129ed..e843f029ad054 100644
--- a/drivers/dma/fsl_raid.c
+++ b/drivers/dma/fsl_raid.c
@@ -155,9 +155,10 @@ static void fsl_re_cleanup_descs(struct fsl_re_chan *re_chan)
 	fsl_re_issue_pending(&re_chan->chan);
 }
 
-static void fsl_re_dequeue(struct tasklet_struct *t)
+static void fsl_re_dequeue(struct dma_chan *chan)
 {
-	struct fsl_re_chan *re_chan = from_tasklet(re_chan, t, irqtask);
+	struct fsl_re_chan *re_chan = container_of(chan, struct fsl_re_chan,
+						   chan);
 	struct fsl_re_desc *desc, *_desc;
 	struct fsl_re_hw_desc *hwdesc;
 	unsigned long flags;
@@ -235,7 +236,7 @@ static irqreturn_t fsl_re_isr(int irq, void *data)
 	/* Clear interrupt */
 	out_be32(&re_chan->jrregs->jr_interrupt_status, FSL_RE_CLR_INTR);
 
-	tasklet_schedule(&re_chan->irqtask);
+	dmaengine_schedule_bh(&re_chan->chan);
 
 	return IRQ_HANDLED;
 }
@@ -678,7 +679,7 @@ static int fsl_re_chan_probe(struct platform_device *ofdev,
 	snprintf(chan->name, sizeof(chan->name), "re_jr%02d", q);
 
 	chandev = &chan_ofdev->dev;
-	tasklet_setup(&chan->irqtask, fsl_re_dequeue);
+	dmaengine_init_bh(&chan->chan, fsl_re_dequeue);
 
 	ret = request_irq(chan->irq, fsl_re_isr, 0, chan->name, chandev);
 	if (ret) {
@@ -852,7 +853,7 @@ static int fsl_re_probe(struct platform_device *ofdev)
 
 static void fsl_re_remove_chan(struct fsl_re_chan *chan)
 {
-	tasklet_kill(&chan->irqtask);
+	dmaengine_kill_bh(&chan->chan);
 
 	dma_pool_free(chan->re_dev->hw_desc_pool, chan->inb_ring_virt_addr,
 		      chan->inb_phys_addr);
diff --git a/drivers/dma/fsl_raid.h b/drivers/dma/fsl_raid.h
index adbfede330a77..3bc11b12fa37a 100644
--- a/drivers/dma/fsl_raid.h
+++ b/drivers/dma/fsl_raid.h
@@ -275,7 +275,6 @@ struct fsl_re_chan {
 	struct dma_chan chan;
 	struct fsl_re_chan_cfg __iomem *jrregs;
 	int irq;
-	struct tasklet_struct irqtask;
 	u32 alloc_count;
 
 	/* hw descriptor ring for inbound queue*/
-- 
2.43.0

