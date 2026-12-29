Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556756;
	b=xOT1UXKo/7nZbKcMevTg3GOC3/muwHM2ZhIAZTCU8JQMTbZTr9xh+1Ikl2y8pP0uEqB5
	 6jSLf8sP1nVe0+n5yVA3iRijb3qihIUR/9H+b1eE4npejZHjPjGf58gu9JHdcfflUfMXn
	 eJII0kp439DAvtZFYj6sabBsZc925VSPwo6PPGg1P+/t6cFqnEvmlWdblGESjcuLQSTpY
	 HrlygozNUp+4pIfhsV6YGujDifW8tn8wa57sobanha5MDRqLG0s9SJkAb+Ira5oe8Wb4K
	 uNScqYRZhyeAJzxVpA0/5MF0dpgP0xvye6uAoMX6D33xPlqvAcE+ynLH1vQC+u9EG6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n/NFvCcEOLTWenwXXPiABsc+Ef6FLqt4bP1umsnOyTw=;
	b=0nv3YNXLelFUsgDeIQgHyJZ65KOgNrJk1+6trNUCY7/aJRyXhgzgvO/5b6yYGtlWhOnu
	 XdvTsfJ4m4V8f2Zn/gFkD26xEPQNrKkmkW2PkYUUTf4W6iY29BNDZJK05W1t4gG0ELFb0
	 f43O65EKY+B0IDDwICtbw6dkyyto2ujpL5d9J4pOnAN1wAC/i+6QiRSkRI9zLi718yXBe
	 cClyBjih/cfZ3ZNzxr8ycGaPYdmxi6AommPfSiKBd0A8jZASARqplrkUTz3806ektnzm2
	 bPnhoZoyw0nz8zrTrksqanW2CzhZGZXeBtjsjSowpW/guXXdxwjf7CuqJA+opY3qQgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jc0ByTqz;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276A9606A682
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 276A9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jc0ByTqz
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso2068658a91.3
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556755; x=1799161555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/NFvCcEOLTWenwXXPiABsc+Ef6FLqt4bP1umsnOyTw=;
        b=jc0ByTqzX5bmONuYXTdGA2E6tJAWpb9IuVkawCIl8UfrRxxgYpkcDeFL4iVC76FFfu
         mxGgxO2kSUQN59WIAeXOipou17+cr5PZYZxqAo5ypMrGTEcBe76dNNgvKprpaRobq0Ow
         BCQpZ0x4OPwWW00ZrsU8XHf2x8Lo8rFYIhp09wuK5PwqX/yzPr6oMY1mZny18IggDzwH
         2p4NzlfeiYDZt+mqudCAXQdqr/mMKZ1VB/0hOVxWBhf4xs/jlc16GaWwC1e4kHSMfnsL
         p8wrD9FCbqPIoJ044SNvH7rsixIiNvVHy9pao83iNURbX2EADP0NQxrZ442vbD6riY9a
         dZew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556755; x=1799161555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n/NFvCcEOLTWenwXXPiABsc+Ef6FLqt4bP1umsnOyTw=;
        b=x2OArw4dT6QtsSd4RqodE7yVl1dijiNPqH+2FT3Cvad68Ij/0QOsy9SNv2ScQeJyGG
         On7vDo5DwzhP++znC3EfI9TiCbGg8v7wM0R7A87rda7ta7vmQNRxePrQYGWQjzK+azBz
         FLsBQH90dq9KZki/1kU8CyI6vqielxlMYf+lJkGpNYxo3wc7U+B7aZZZ3W6bHVvoTN6i
         PYXo37IfYqQkQegDwdbbeLqGKh2zt4+wWy4uaJP4SUWNeACkKA0Enfbjb/hTPWa1qMMe
         V3OF6njrw5J1q6lLJvpk2NVM8sNWOTs1Xw8o0js899ILOM6CnQ+2hVBMCWkHI7dFeoMo
         75zQ==
X-Forwarded-Encrypted: i=1; AL+hErGVVwWozslR0YxNV+nK27vnEleJqFaNJfRDEHBzQhBzBTQ830DjgxKaq5mVGLKp6SQqNnq9h/LKkiM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiNqjOAZbYYLS2LsnYa0jsmm8AMUFhBxNaxjUIkvkcsQ67S/hH
	s1m7zYWOxk3kK5jjw2Vg2AStr6db/3vc+q8/jS6pgIUc+8StH6cIpQE7
X-Gm-Gg: AZFdTZdGwshsmTLcqCiHu40XE3qBUtCzCKwzIqBXmdzvx9CGlbviGoPuvSD5zPTsc2f
	PGJXxncg9ZRMbKQ2yVBNGi/M8kuLz/rGnETpSFZ8ziBbRYus+xvyde2kib19oAX69zDQmCGw+h5
	TkesRPwZIpD+ZgqCCmZG4BZmg98ZR2OdVBt8UItQDCjSjjUlfCqo1kZLaPoybe8MHTBik50Zrt3
	AdXBTr+cxEu9EGq2TNPq1OpEn5ortmPs3o5N25vLCyLg55lU7g4eYDuxGtmF69abU1RU18oI6eV
	kKn27fTqg+KEdykVZm74MavB9WWjdyB2iG3qi4zAg9GLtN7EhBVCleSlZLn9ggKxq2I8NEuTTas
	KOa8+uW0pKZ/xzclwjKRLy9tnQq/IpxAH6+FTzj2n5ViQyIxEt+SKB7GAvd7cQZ4Bn6LCfcq7eY
	TouPMwbHmlji2xpLbcDt6ndpRRyrDQ68vwY1UQ7NlTZO/QC/0GAUEvEFhhQwOGDY+GAfjcylDD1
	qTNiARAahSypUYsBXqgPefEXN+ZDp3VBVJ+UADhLeNemO05eUQhJKwbr+FpQCbVG+oS51O0xEu9
	Jtrg86aQRStd4H0PsK9+HsIapox4MC40pLwHijva7Q3arLMpmHMgl9O+xmkYnL0S6yHNq0sp
X-Received: by 2002:a17:90b:53c8:b0:3bb:da18:3a3 with SMTP id 98e67ed59e1d1-3bbda181159mr17376334a91.49.1798556755474;
        Tue, 29 Dec 2026 07:05:55 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:55 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 12/29] dmaengine: mmp_tdma: hook completions to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:44 -0800
Message-ID: <9b95b24cab84761cec2fc229c4ecdc62f2961916.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/mmp_tdma.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/mmp_tdma.c b/drivers/dma/mmp_tdma.c
index ba03321eeff79..d20aaa7567a6d 100644
--- a/drivers/dma/mmp_tdma.c
+++ b/drivers/dma/mmp_tdma.c
@@ -102,7 +102,6 @@ struct mmp_tdma_chan {
 	struct device			*dev;
 	struct dma_chan			chan;
 	struct dma_async_tx_descriptor	desc;
-	struct tasklet_struct		tasklet;
 
 	struct mmp_tdma_desc		*desc_arr;
 	dma_addr_t			desc_arr_phys;
@@ -320,7 +319,7 @@ static irqreturn_t mmp_tdma_chan_handler(int irq, void *dev_id)
 	struct mmp_tdma_chan *tdmac = dev_id;
 
 	if (mmp_tdma_clear_chan_irq(tdmac) == 0) {
-		tasklet_schedule(&tdmac->tasklet);
+		dmaengine_schedule_bh(&tdmac->chan);
 		return IRQ_HANDLED;
 	} else
 		return IRQ_NONE;
@@ -346,9 +345,9 @@ static irqreturn_t mmp_tdma_int_handler(int irq, void *dev_id)
 		return IRQ_NONE;
 }
 
-static void dma_do_tasklet(struct tasklet_struct *t)
+static void dma_do_tasklet(struct dma_chan *c)
 {
-	struct mmp_tdma_chan *tdmac = from_tasklet(tdmac, t, tasklet);
+	struct mmp_tdma_chan *tdmac = container_of(c, struct mmp_tdma_chan, chan);
 
 	dmaengine_desc_get_callback_invoke(&tdmac->desc, NULL);
 }
@@ -583,7 +582,7 @@ static int mmp_tdma_chan_init(struct mmp_tdma_device *tdev,
 	tdmac->pool	   = pool;
 	tdmac->status = DMA_COMPLETE;
 	tdev->tdmac[tdmac->idx] = tdmac;
-	tasklet_setup(&tdmac->tasklet, dma_do_tasklet);
+	dmaengine_init_bh(&tdmac->chan, dma_do_tasklet);
 
 	/* add the channel to tdma_chan list */
 	list_add_tail(&tdmac->chan.device_node,
-- 
2.43.0

