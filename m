Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078664;
	b=1CC+bvN3q0CNEnnpMKFF5SGGK8EOXOGoXSpEJbCvgScqIbz/ZhVQgk5QVVQ/eTvBVU81
	 T9FBAO66TIGPscq6jESrFrawfEQ7jhTTsxbFMkbenZCt0QppmcZ9LOzlVWnUp7ZG3s8jR
	 3fYaXCFTO/x32YpvDub+eSn5jldixThyM1bSm7edcq7PwXY39kgdOa/DUETU74bRFM0nc
	 PvL4VYx9I8/Qk88VHFADkPpv0UBjM7vIZjgCrBMKa5tgA+OD1bZ0qCGWbDQLDqD1xakkn
	 tr5swnPnvud7wwh4K4atF0WpXxSx0q+LxuHhBohev0aEKocKqlOHA/j1u9RdGuKKCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078664;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=T9ht9SA24d3h9t3D7aZDo58sYZWlSNjZHFXdyPWVck4=;
	b=MBL2A18N0UqM9PLjScsPgbUxOGBgQvIXGq2UeRsq7oHpOBpZYDOFGK+N5phTLSMfg/g2
	 U+etjwLG+0J1XCsxtiyprZeNkNFmB7sTmahzTtydNOQ7mnV1cgB3BKcgQ7WpdxaKSqNT3
	 cdlDh3V4DRrQjUr4ZaKnzgENdXDSzB5pGFY+17f9xgyfWdSPzAA7IvXBtYHV/mS7IM2aR
	 HME3vQaHjWwW6wr4KUUZbfSZlP5LJDRiakfIRGQ0GuDA6UFkpbnWcDe5EPhl81+0t5QFY
	 iStCIlyXCpdRnp8ldY9EqIY79d67iLmNdXf8tZlUI0j2c5l+74XkNaN+c15hnkuahsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=l4peKU99;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9993B606A31A
	for <dmaengine@vger.kernel.org>; Thu, 24 Dec 2026 02:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9993B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=l4peKU99
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=T9
	ht9SA24d3h9t3D7aZDo58sYZWlSNjZHFXdyPWVck4=; b=l4peKU99ENeTru4I4O
	Ba3DaMkhLxGVkVwYqU3KyiMUxj0ijAJRpkwdF/dhS0hhwQzF/gXSYBZdaii+U+UR
	KI1OuPvVNbSbq9cNe7CZmiVv0XphSPv82P08WQModG4IreMIHj2/Go4rJVpCG36z
	/z73Mwnpf4NjyVPIsteOE2kGk=
Received: from thomas-vm (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXXyGggCxr7phEMw--.52480S2;
	Thu, 24 Dec 2026 10:17:12 +0800 (CST)
From: Thomas Zhang <zht_304@163.com>
To: vigneshr@ti.com,
	vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	tony@atomide.com,
	dmaengine@vger.kernel.org,
	Thomas Zhang <zht_304@163.com>
Subject: [PATCH v3] dmaengine: ti: omap-dma: Restore errata i378 workaround
Date: Thu, 24 Dec 2026 10:16:42 +0800
Message-ID: <20261224021642.101863-1-zht_304@163.com>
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
X-CM-TRANSID:PSgvCgDXXyGggCxr7phEMw--.52480S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar1DAF4fAryktw43CFyrXrb_yoW8WFWxpF
	Wqgay5C34jqFWaga1DGw1jqay5Cws5tFyjkr47Jw1DZr45AasFqa48Ka4j9r4jgFyfZFW2
	vFs8t34xur1YyrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRJCzXUUUUU=
X-CM-SenderInfo: 52kwsjiqu6il2tof0z/xtbC6Qow82ssgKrvJQAA3H

Errata i378 requires software to explicitly disable the channel
after a transaction error. That workaround was lost when the IRQ
handling moved into the dmaengine driver; DMA_ERRATA_i378 is still set
up in arch/arm/mach-omap2/dma.c but has no consumer left.
So bring it back.

Clear CCR.ENABLE and the software running flag under the channel
lock before advancing the transfer. Leave descriptor completion
and error reporting unchanged.

Link: https://www.ti.com/lit/er/swpz009q/swpz009q.pdf#page=27
Fixes: 6ddeb6d84459 ("dmaengine: omap-dma: move IRQ handling to omap-dma")

Signed-off-by: Thomas Zhang <zht_304@163.com>
---
 drivers/dma/ti/omap-dma.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
index 93b6a4682085..153ebcfd771f 100644
--- a/drivers/dma/ti/omap-dma.c
+++ b/drivers/dma/ti/omap-dma.c
@@ -610,10 +610,21 @@ static void omap_dma_start_desc(struct omap_chan *c)
 static void omap_dma_callback(int ch, u16 status, void *data)
 {
 	struct omap_chan *c = data;
+	struct omap_dmadev *od = to_omap_dma_dev(c->vc.chan.device);
 	struct omap_desc *d;
 	unsigned long flags;
 
 	spin_lock_irqsave(&c->vc.lock, flags);
+
+	/* Erratum i378: disable the channel after a transaction error. */
+	if (unlikely(status & OMAP2_DMA_TRANS_ERR_IRQ) &&
+	    (od->plat->errata & DMA_ERRATA_i378)) {
+		u32 ccr = omap_dma_chan_read(c, CCR);
+
+		omap_dma_chan_write(c, CCR, ccr & ~CCR_ENABLE);
+		c->running = false;
+	}
+
 	d = c->desc;
 	if (d) {
 		if (c->cyclic) {

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.53.0

