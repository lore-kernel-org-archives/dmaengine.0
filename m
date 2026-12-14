Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226397;
	b=PGfmiHa+E05fxtPhJ9iM3xkDuHyUt7VtwTNvy4An+bdSeLZno0alj/EHNGPJQkpf58ft
	 N/eSfUovIVJIPzqzzx3p684y3F383KZI0Fr9hjRN/own9cu+wgCS5IsYmDz8/k1Jz7e9K
	 UwRZLg8h+ifxhBPrw/nCAITPM5YRNBzy+nUzP2tqvNqZqebP5ve/o2kTyl/p105b4fDMQ
	 lV6Dqzc2mwrAd4Q7+R5Wvpnz6rhLpgb+k180o7USOwTtP7CZ7rId6aVt3YW+9idNwQgdU
	 zB3ty3SxK3ob9C8CpxU0yGrPT539QswyiX3PS93Up+L/PcS9Nj6a1NfJwI10QJlZ69w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226397;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=6X5XBg12RKLEfVoSjIlaaL3sSyXXeJtE+pq0YTVEh+Q=;
	b=GceqqVbrejyBlLCNk8OGnOr6qh4EcAaxVJiZxWX85jn8KdHLX75efju0bt49VFRBxLH8
	 DrfKcw1cWnmSqOdMsOqzIUmgAzPOBnjMVcoKtS4Z4jdMdhrjvFKY0eRw3ovKrGylopKuE
	 BJU6krpEWPODAGuzM2+OzDIfEhFtL9MNqkCdK8vE3oIQ42IK1HPHS5U0jlL2uWFrv1k8T
	 ryJl/G3shmk1D4S5g/TKLHTZ12ZSiyl/X7WeFEmUtXBfSGPVHXt2NSU+3AvbHsSgag/R5
	 1SZXxiYRElYZngub7ly0kDKS4E7uWY/kHK8A1FEQu5jxTExUF41Zv5xQ6PKMiQzoJSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RYf5OEvq;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDCC606A31D
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 05:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CDCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RYf5OEvq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=6X
	5XBg12RKLEfVoSjIlaaL3sSyXXeJtE+pq0YTVEh+Q=; b=RYf5OEvqCa9+aKhfjU
	PKE8c8TMT6uEuzVFCVerAm56IXWZO4d7SmJyfz401dUXmWJseqJYyhRfVqPg3Nqu
	zhAAhrWoXQhZbOAWgZEP7KBn+VZUy8r7/EmTUBkr9VM4S/Z9Yvu8os4cYNE15biQ
	/5WPS10kvjdJxqXFt0ux7RNQw=
Received: from thomas-vm (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBXU3dwfx9rsDP6KQ--.64354S2;
	Mon, 14 Dec 2026 13:32:38 +0800 (CST)
From: Thomas Zhang <zht_304@163.com>
To: vigneshr@ti.com,
	vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	tony@atomide.com,
	rmk+kernel@arm.linux.org.uk,
	dmaengine@vger.kernel.org,
	Thomas Zhang <zht_304@163.com>
Subject: [PATCH] dmaengine: ti: omap-dma: Bring back errata i378 workaround
Date: Mon, 14 Dec 2026 13:31:47 +0800
Message-ID: <20261214053147.372439-1-zht_304@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:PCgvCgBXU3dwfx9rsDP6KQ--.64354S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar1DAF1Dtw43Aw4fAw1kKrg_yoW5JF17pF
	Zrt3y3G3yjqa1aqa93Jw4jq3WYkw4SqFy7KrWxJw43Zry5ZrnrWa4rKa4j9r4UGa4fury2
	vFs0ya4xCF4jk3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_zVbrUUUUU=
X-CM-SenderInfo: 52kwsjiqu6il2tof0z/xtbC6RafY2sff3bz8wAA3+

Errata i378 requires software to explicitly disable the channel
after a transaction error. That workaround was lost when the IRQ
handling moved into the dmaengine driver; DMA_ERRATA_i378 is still set
up in arch/arm/mach-omap2/dma.c but has no consumer left.
So bring it back.

Fixes: 6ddeb6d84459 ("dmaengine: omap-dma: move IRQ handling to omap-dma")

Signed-off-by: Thomas Zhang <zht_304@163.com>
---
 drivers/dma/ti/omap-dma.c | 43 +++++++++++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
index 93b6a4682085..bfec6997d811 100644
--- a/drivers/dma/ti/omap-dma.c
+++ b/drivers/dma/ti/omap-dma.c
@@ -536,6 +536,18 @@ static int omap_dma_stop(struct omap_chan *c)
 	return 0;
 }
 
+static void omap_dma_abort(struct omap_chan *c)
+{
+	uint32_t val;
+
+	val = omap_dma_chan_read(c, CCR);
+	val &= ~CCR_ENABLE;
+	omap_dma_chan_write(c, CCR, val);
+
+	omap_dma_chan_write(c, CICR, 0);
+	c->running = false;
+}
+
 static void omap_dma_start_sg(struct omap_chan *c, struct omap_desc *d)
 {
 	struct omap_sg *sg = d->sg + c->sgidx;
@@ -612,19 +624,42 @@ static void omap_dma_callback(int ch, u16 status, void *data)
 	struct omap_chan *c = data;
 	struct omap_desc *d;
 	unsigned long flags;
+	struct omap_dmadev *od = to_omap_dma_dev(c->vc.chan.device);
 
 	spin_lock_irqsave(&c->vc.lock, flags);
 	d = c->desc;
-	if (d) {
-		if (c->cyclic) {
-			vchan_cyclic_callback(&d->vd);
-		} else if (d->using_ll || c->sgidx == d->sglen) {
+
+	if (!d)
+		goto out;
+
+	if (c->cyclic) {
+		vchan_cyclic_callback(&d->vd);
+	} else {
+		if (unlikely(status & OMAP2_DMA_TRANS_ERR_IRQ)) {
+			dev_warn_ratelimited(c->vc.chan.device->dev,
+				     "DMA error (csr 0x%04x) on channel %d\n",
+				     status, ch);
+			/*
+			 * Errata i378: the channel is not disabled by the hardware after a
+			 * transaction error, so make sure it is stopped before a new transfer
+			 * gets programmed.
+			 */
+			if (od->plat->errata & DMA_ERRATA_i378) {
+				omap_dma_abort(c);
+				d->vd.tx_result.result = DMA_TRANS_ABORTED;
+				omap_dma_start_desc(c);
+				vchan_cookie_complete(&d->vd);
+				goto out;
+			}
+		}
+		if (d->using_ll || c->sgidx == d->sglen) {
 			omap_dma_start_desc(c);
 			vchan_cookie_complete(&d->vd);
 		} else {
 			omap_dma_start_sg(c, d);
 		}
 	}
+out:
 	spin_unlock_irqrestore(&c->vc.lock, flags);
 }
 

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.53.0

