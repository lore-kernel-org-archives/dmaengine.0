Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556764;
	b=b5Ih0MeQ4Le4ZhZiArF7im+fczQVE/akptFPdnGbBuzhqfbWYUGDiWnCGvx/UqeEo+w9
	 IYEUYILIEKfQbjUwrZAldFMZ7wNEKI8tjAi0Gzm+ANuRlll5u1e6e3scvtd+D7tqfznRo
	 prUtjMUlpaMcwj5TcJoElEE7rxWR4GYT4RLB7U30L4nhHs4cAWQYSIpPjyxq6LstDmFU5
	 D4OLcqVr0mWrcHPgxsFC3ArkPDsyAAwqZbouk/65dZFUWJn9PV+aL1+jHRUGtuatw2fXt
	 9yLq1Je+rtjfQCKoj04FrtRohrn3CAz4xXW+gJIXOtCRMKO2OyEJvpYiN4qqoq68GqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BO2r/i6achQN5XrWTBVKZms30iwbFHRNKCR7Nnx8pVE=;
	b=hXeXZhrWMMpG8bEYqYtZrK2ZLwoGO/E5xryXLLIdwila1d59YBevW+ckuNZ6YhQ3fL2R
	 sVtn7tk6AK6jBh+qit0U/Y1UWq2mh3PbE3C638YRecbtQhfDN250NfS6XMCk5zx5f0jsh
	 Ya8OyLViYzQ7E4nCuq/pHlZVnIWssSe/8CVTpVBvfwU18Q14KX4vpfZb3N29jlaSjfChx
	 EheugLpo3k63pLo0LcUNPhftIhiG+zBhMm9RMwDl9Zw5UYMcatiotXNOArPQVtIFtzQR7
	 /gjE/UnY9OiJIpM7m7AQAWOQVD617o+iQK8Reo7BFVa5yZgI6qjT/aRYrwFgi1IXjjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdDtPY76;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50771606A68B
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50771606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdDtPY76
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so2516615a91.1
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556763; x=1799161563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BO2r/i6achQN5XrWTBVKZms30iwbFHRNKCR7Nnx8pVE=;
        b=xdDtPY76KN4tme/urQ6/XtrU+e8kMeUezcjfbTkMNM4ALB8x4z7giqR9PiCzwTeoP1
         WITAhbDDQNrGdrAILliDHaQTRntGhLLFwxPTnw+00q6IEhZOb96ahSCbFhbKAO4T/pqA
         AI3LSXsTqoNCyhlfXU6ogUYvBf8WY4xj8C4z7rb9d9HVx9OseEeLhrKV/76gy1pDQf23
         3rGnWNQub7fYHs4XlF7xg6v9b/YBlpuLE/s3+RaOFeiqV98zZA1OecRWrTBZOCmmu/jd
         lMrjVAsN3SpLskvnCa/pSLN0VgzDY1fiuWZ1RoQIa+lA3ZlNa/KRf/SkA+tU+l4F7noU
         uk9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556763; x=1799161563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BO2r/i6achQN5XrWTBVKZms30iwbFHRNKCR7Nnx8pVE=;
        b=hNyCKBXK+O7VsPtigDc0i7KnXJNKO4LG/kkgraND7Qi2NwzHtPtvQ4JfDI+HgLoKC0
         iAIhti/MrX8+Ja/mCOsTyI2zVJJ6LA1bxrNQAlW38iQ/I7bXTaZaVOlM/EEFzbBPgPlR
         uoA0kW/+3LIp6+lmoOjBDvwDOL/Xv415EXbBn2yOLTDsoD5Ck0EEbjuqrrrK6MK1erNY
         bjcpQ0OsQ8GrOBp+zdVxs1odNoNCz54qJFMxoDwi0aJAf8TiHmL8DixUFtOjufeu3Csq
         znjVQTRxl6wjaFK3dUCKC2iNpOjaO904+4hlLeSOJjRtxecygCJtDCrny+A+1FIp8nxh
         KT9Q==
X-Forwarded-Encrypted: i=1; AL+hErGcOt0d/w7PTo3n+w8pM7YTCJBn4fQ/a9bC5jxPDGF/gIQf3gRov7ssqeH/heoak9XderW/ha01Oew=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYomd3gm9Ef49nAR1xrjj9XYJVwRZiTfzqrDChfWlGfLkr9NsM
	9xFNW3NZ2W/bFb14w99bAnB2xHUF/Ntrmxz5EjMXl/rqZSE6TPwHvG2/
X-Gm-Gg: AZFdTZfvJVh+BXkpTzDwrdyK6KLWqEqcnAmi0PobaDdmt/xv+VOZ09MSbQkcHR+jXcI
	srnB9sqyi3JelJyNr7Vs4px4AtiBn80bjlt+ESdGIrd/sczn1fXKcmgDfToQRVfI0YLof0+ES+r
	g103iufVytaR1eBJ0ynDUll1Jlr7juMC4yMUIpIZrlErL9OS3LCQ/WX/7pI1+G2ccj281W6tkt5
	1qtT9jeb8S4uNOrCukGpIbd6ZMuWZQmjEm7e85SiR+YyS5W+ixaiS271QscmG91lQxWDDcFd5J+
	zEqPgaskbo2urfxg6ajXOmN5iyKHcgU1LjllOzgxLYchTD2lY/8x4RVZlGGbRcuV/mkNYoiFUT2
	+TZOjnkEHzZ29sxNsWlGLEKEeqca8zPpsqZpfHZyXt9JUi3bflvUcY6SuEs+uR5fjfyNUBfcZeH
	VOlj24ATfoOu2/5FEs/BqyqTuwePPIptJ3XSh5/O9tXF0eVj4+pCLKs40TVGZKHappA0FaAZnIC
	cZAO5d8zYQT+GQK9i+q7V5JmvdG+LgUuqrVHHeOyIsJucm+FJdmpZ8mn2o45GkPRgOpivz7cTTa
	AYQo7xNJybVgIjYBvRkuXM5C7sVTraFQeQg/IQj6jC3VqpIJaoQ=
X-Received: by 2002:a17:90b:39a5:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3bbbb7b4640mr12525801a91.30.1798556762708;
        Tue, 29 Dec 2026 07:06:02 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:02 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 15/29] dmaengine: nbpfaxi: switch callbacks to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:47 -0800
Message-ID: <b04b5c7add88b51df07320d18dff6e17d4980362.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/nbpfaxi.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/nbpfaxi.c b/drivers/dma/nbpfaxi.c
index 744cd14d78725..cba397360f0f7 100644
--- a/drivers/dma/nbpfaxi.c
+++ b/drivers/dma/nbpfaxi.c
@@ -174,7 +174,6 @@ struct nbpf_desc_page {
 /**
  * struct nbpf_channel - one DMAC channel
  * @dma_chan:	standard dmaengine channel object
- * @tasklet:	channel specific tasklet used for callbacks
  * @base:	register address base
  * @nbpf:	DMAC
  * @name:	IRQ name
@@ -200,7 +199,6 @@ struct nbpf_desc_page {
  */
 struct nbpf_channel {
 	struct dma_chan dma_chan;
-	struct tasklet_struct tasklet;
 	void __iomem *base;
 	struct nbpf_device *nbpf;
 	char name[16];
@@ -1125,9 +1123,10 @@ static struct dma_chan *nbpf_of_xlate(struct of_phandle_args *dma_spec,
 	return dchan;
 }
 
-static void nbpf_chan_tasklet(struct tasklet_struct *t)
+static void nbpf_chan_tasklet(struct dma_chan *c)
 {
-	struct nbpf_channel *chan = from_tasklet(chan, t, tasklet);
+	struct nbpf_channel *chan = container_of(c, struct nbpf_channel,
+						 dma_chan);
 	struct nbpf_desc *desc, *tmp;
 	struct dmaengine_desc_callback cb;
 
@@ -1228,7 +1227,7 @@ static irqreturn_t nbpf_chan_irq(int irq, void *dev)
 	spin_unlock(&chan->lock);
 
 	if (bh)
-		tasklet_schedule(&chan->tasklet);
+		dmaengine_schedule_bh(&chan->dma_chan);
 
 	return ret;
 }
@@ -1272,7 +1271,7 @@ static int nbpf_chan_probe(struct nbpf_device *nbpf, int n)
 
 	snprintf(chan->name, sizeof(chan->name), "nbpf %d", n);
 
-	tasklet_setup(&chan->tasklet, nbpf_chan_tasklet);
+	dmaengine_init_bh(&chan->dma_chan, nbpf_chan_tasklet);
 	ret = devm_request_irq(dma_dev->dev, chan->irq,
 			nbpf_chan_irq, IRQF_SHARED,
 			chan->name, chan);
@@ -1478,7 +1477,7 @@ static void nbpf_remove(struct platform_device *pdev)
 
 		devm_free_irq(&pdev->dev, chan->irq, chan);
 
-		tasklet_kill(&chan->tasklet);
+		dmaengine_kill_bh(&chan->dma_chan);
 	}
 
 	of_dma_controller_free(pdev->dev.of_node);
-- 
2.43.0

