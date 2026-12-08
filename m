Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743332;
	b=BnNu6uGCabMLwjHazhzOf9YFdt9tT2k1DSXRdV9V9Vsy4I6/rG0LF+Dqi7gsiqA91vb+
	 UBeYu/JFkzXpTi8tqy9g+/rMqo+hDKFZa0fJBHT9ZBFlcF60QOemrJ6vJFm4JwexCTsUA
	 1CXNUDP41Yc0TB9+MX6WTih2FgrZdUJd8WxeN3W31K5GEzeW1LbhqyHzFzSEI5JSGmANC
	 WO1PJdeTSSbqXjGe2wrxtCCJV7p7KSv+tm7WaN9mhMREhOxGQ+38XSeUHWr9cauifVh2p
	 o8O2PxtxhosytAyWrK8cQAa3JLzIUglQceblmCG5AOEcEHOXYKSWKpvVHhxx9ftLTww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q1hXwrC7e55JXVm5yPLy1YzDefe44lsz37k9l1MW6c8=;
	b=qINoODJPM00AvjgjLXCsD1nt2yYMB+07W/00HluGscag+HpnSEyxiRdC2Bm3ovddqHzm
	 XgJn8JhS4ml86CXGYipQP098uO6cXM7kyYDZSieLckNG1xsfcWJigIP9Pycsxv7Hnz2LK
	 ZTg77eBbaGUg2+wtJGC9uRcwlDpm/jvmybSFo0WJ6RViT2/4VUA/zMNJdUGsQpMoYLhfh
	 kPWDHr40IpV7TB62TxVNxplpL4uJ+wjh2xOn1BpBmZ0UYx+LpKVqdPtyRbYdc8MV4oLcd
	 QcjvW3RDB7GeIQ8PZvnHYwjMhuKFiHw5PBiO9fva3LRPLw1JWhW/wLubFnMDXBLmZsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yfNyXa2/";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2A8606A68A
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B2A8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfNyXa2/
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso1518567b3a.3
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743331; x=1797348131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1hXwrC7e55JXVm5yPLy1YzDefe44lsz37k9l1MW6c8=;
        b=yfNyXa2/dilCvYe45PLzMLnfVY5vsHGu4Nyzt7U+Gj1qGN98SFjU1rMJ6F9YSIZEdR
         +3rQz0je9WqD0Jw0/MY5wnxYgEeTuZhYXLwOEYva5eRnNsGKSX2rN5W9viou/JFPkGFl
         7E5tiWZ7kHalHdV69IqAAG7TLE+vAqdnEQiwv6ZTxfpdIOVbu/ewtHzN8S+dZpKUJEn/
         /XHZSQCSGK1X97kNR+wWkMRye5x+T4o21v2nDXtrWnb7CZQCb/1bXJFb7UyayL3BGXOX
         LptuQFkfKWcOzxwWTLisYfTBfytf0uJqnJCNOOqYZ0vM8dApFfn0m4Wv2rdTcauMT3c4
         Xl5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743331; x=1797348131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1hXwrC7e55JXVm5yPLy1YzDefe44lsz37k9l1MW6c8=;
        b=PeKJhglvHt5T/rDYvB0Rn+/PyTLWIX9WV37S4IjPWx7xE01DsniByqaicShJ9ibDty
         Y8GBZr+851Wgt863hJeEamUSB6zuPmjZqLvVGdPg2V7IPfjuk1/xWqW/sFXTz4QKsE7A
         WBU1jJm5vv7LdzycB84vf+Zigd2ToUrTFUD1zP3fbMfdsPCaBE8CYYGNbvLa9AO2GXBN
         lxfmRwtEo9BhV8S7vzmDbTm0/UmiCGZZyIEiR+1AVXsN6gWA52GG2nGpGNt3+8GW+EYw
         oBzsPHiE/sg8LV88jiHZpvPAd6/kj4adN+FOgeelPKW8AZDNkAdSPrBme6PJs+h9MK9c
         3p7A==
X-Forwarded-Encrypted: i=1; AL+hErEija5IO2upRmmZBsFd1l9Igq+hVA8Lpcr6m/YJtyvoUPJSBBV1sLa/gcOcXPM9N0GUku1/zbl5a5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFpB9GGFrCgzK4ajnVb7KtQZhQ1srRTnk7WSYkUqhOC6g8lWjL
	2gTN2J/WQCTtGcYm9JzDaXlZ71ufJSmSvBkijXsaJPICYvLQpoQlfGdo
X-Gm-Gg: AZFdTZdEMOnChyFM3kR3vwq3CZhIyhjxaSeaTC1Vk/Af/9DOY3EHwL4qz8Bh0YQOWox
	7A/2PngCn/Yg7gPEZVlmjj5qUO5EfYILR7ajtyC+KZWj++IcHKBW0V8vxG49d6UB3gbpedZZ5O3
	RKPBYLnRzTRHgDnvoAML6oR9nDwC89F0mXe5nOSvrmrMe8k0kDTTP+RQngxUZH4FvKT18YIB2Ch
	u2+dSG2jFyr5Tl69qQmh7qY3ATGU1FDTz6f3Env8MYsYzBO/LN3R/dteoTdg10i0I27ryT1weU3
	Mvf4ynLyjqiHk7H1lySM+ekq6rUq3G0z6SI/4r2uoOH8htInxOpBe3AwiYSOQiezBc5SNXbiyJE
	PRh/s/l6/hkvJj1zatMsdlO4NMvOw+p3qUM9UK9ptth3oG8xEQpLTbE6IR6xkjnB70sx2T4iijL
	MkUeBkdQTDp1tA7jc4f4HtIvaDCwOdSOPh5Qi3I808d44xTbfCV0qPrhHOEh5A6phhSd3cDrTka
	qCoMpz1I8ymlJUT6fUHbcCJfvCU+NwE9FybC+5gNrs5pSV99rXzwU4boxY3BkJoxWaPYw+Y8b9H
	Np1/EfE7fHwKdUAQkjnfMxhX04BGwjI=
X-Received: by 2002:a17:90b:3ccf:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b5e0697bf8mr12771382a91.40.1796743331407;
        Tue, 08 Dec 2026 07:22:11 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:11 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 15/30] dmaengine: nbpfaxi: switch callbacks to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:32 -0800
Message-ID: <13fd5d30eac01d1877091a413623b78abf5875e2.1796741956.git.allen.lkml@gmail.com>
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

