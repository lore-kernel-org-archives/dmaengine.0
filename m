Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322023;
	b=es7g7CpKUJi/YLEpolRXqj/o1DWrTS1Pkq166xQeR8cVLKCaNS43oGXUfPbfJ4IpFOZN
	 TS3lMbn5g5p1WSvqkT+DMyw4nkZ7vPiVATSgWIh+ByMuSFRXTlYoeeY+aOYyHAeXy9LXi
	 LQOaBfPY49PChBmGEthpt/HzBJ6cgjjDZ0D05CU/3TtAhR5UAUPKvFZFQz8WcwpIF+85H
	 iyaZyTWThTxPOZj2B4D99tDzN9gbQSYj3SKi1lu/c43ZrhrFDkXW6HbyR4CJS/2QkHkB5
	 jfWW2WiWsvMCXMwwCIEcHl/RBZLQnOsLCMa64zX2B2ueH79shZBa78s4oMCOxbjejRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322023;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=/UYeoKPSlDhoiXGY2GsHBU052owQi5uLgcj59l3RcYU=;
	b=FK9Rufc6ngJB+CHt2aetUtJ0GfMw0TnF13mXWY64nGxoS4xlut3vs4FYGf7AWaJjhTI6
	 6ikCNPpPXwIDU+qd532mCHNHr7Z4xbyMrZS5TcEIguvQDNP1tTgV71ttPKzqyihq6hDEP
	 a7Yte11HxWSBhMfPbwkCHEIR1sW9In3LdOrrljpZIZyDwsHugXIYTqLVUSjEF71ZzvxdX
	 f//OgoaMZ3w8yZz8N/Mpjq9v36feVHUC8SuCjaeWHOmYZL7Ciiv5unq6vU/+lbfTccg2L
	 kwpTtKYGjR2DxGfrwHU8s+DrR98XjQSFjZjl5uBzocfO8KvotzNjeI0abCRJxv9IgWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ligS5iNK;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86287606A32E
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 08:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86287606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ligS5iNK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/U
	YeoKPSlDhoiXGY2GsHBU052owQi5uLgcj59l3RcYU=; b=ligS5iNKHDnJ2+JRfs
	p24EZmJR8uBU/Yz1deupPcAC6FxEFzyrqOPUJ+zIyZcTtQVh6L5spWWgg70cWTlJ
	Yw8wtTzEei3MPP3QL9gJkkAYTjCZo/1s774nlPcTo2FL2C+ZqCSHUaqsDeQ+yCYs
	4qNhCRltgwlT3cmBx378a4wdM=
Received: from thomas-vm (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCn2J_89CBrVouYLw--.54253S3;
	Tue, 15 Dec 2026 16:06:40 +0800 (CST)
From: Thomas Zhang <zht_304@163.com>
To: vigneshr@ti.com,
	vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	tony@atomide.com,
	dmaengine@vger.kernel.org,
	Thomas Zhang <zht_304@163.com>
Subject: [PATCH v2 1/2] dmaengine: ti: omap-dma: factor out residue calculation
Date: Tue, 15 Dec 2026 16:05:57 +0800
Message-ID: <20261215080558.479620-2-zht_304@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215080558.479620-1-zht_304@163.com>
References: <20261214053147.372439-1-zht_304@163.com>
 <20261215080558.479620-1-zht_304@163.com>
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
X-CM-TRANSID:QCgvCgCn2J_89CBrVouYLw--.54253S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar17Gr1ktw1DCw1xXrW8WFg_yoW8ur47pa
	9rKay3CrWjqr43Xay8Jw4jqwn8urn3tFWIgrWxG3sY9F1DAr17X3ZxJa4jyFWDJa4UZrWF
	qa1Dtw1rCw4UKrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pNLvtUUUUUU=
X-CM-SenderInfo: 52kwsjiqu6il2tof0z/xtbC6RFkKGsg9RGfXgAA3a

The number of bytes left in the currently running descriptor is
computed inline in omap_dma_tx_status(). Pull that logic out into a
omap_dma_get_residue() helper so it can be reused to report the
residue of a transfer that terminated with an error, in addition to
tx_status().

No functional change

Signed-off-by: Thomas Zhang <zht_304@163.com>
---
 drivers/dma/ti/omap-dma.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
index 93b6a4682085..26103bde6a21 100644
--- a/drivers/dma/ti/omap-dma.c
+++ b/drivers/dma/ti/omap-dma.c
@@ -230,6 +230,8 @@ static struct of_dma_filter_info omap_dma_info = {
 	.filter_fn = omap_dma_filter_fn,
 };
 
+static u32 omap_dma_get_residue(struct omap_chan *c, struct omap_desc *d);
+
 static inline struct omap_dmadev *to_omap_dma_dev(struct dma_device *d)
 {
 	return container_of(d, struct omap_dmadev, ddev);
@@ -884,6 +886,20 @@ static dma_addr_t omap_dma_get_dst_pos(struct omap_chan *c)
 	return addr;
 }
 
+static u32 omap_dma_get_residue(struct omap_chan *c, struct omap_desc *d)
+{
+	dma_addr_t pos;
+
+	if (d->dir == DMA_MEM_TO_DEV)
+		pos = omap_dma_get_src_pos(c);
+	else if (d->dir == DMA_DEV_TO_MEM  || d->dir == DMA_MEM_TO_MEM)
+		pos = omap_dma_get_dst_pos(c);
+	else
+		pos = 0;
+
+	return omap_dma_desc_size_pos(d, pos);
+}
+
 static enum dma_status omap_dma_tx_status(struct dma_chan *chan,
 	dma_cookie_t cookie, struct dma_tx_state *txstate)
 {
@@ -904,16 +920,7 @@ static enum dma_status omap_dma_tx_status(struct dma_chan *chan,
 		goto out;
 
 	if (d) {
-		dma_addr_t pos;
-
-		if (d->dir == DMA_MEM_TO_DEV)
-			pos = omap_dma_get_src_pos(c);
-		else if (d->dir == DMA_DEV_TO_MEM  || d->dir == DMA_MEM_TO_MEM)
-			pos = omap_dma_get_dst_pos(c);
-		else
-			pos = 0;
-
-		txstate->residue = omap_dma_desc_size_pos(d, pos);
+		txstate->residue = omap_dma_get_residue(c, d);
 	} else {
 		struct virt_dma_desc *vd = vchan_find_desc(&c->vc, cookie);
 
-- 
2.53.0

