Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322038;
	b=SNpJsDOLHIAw75ddXjW8Okjq8otCgrpkIOIZj74M1dNf71k2wyoMPLiK9qn0gd/gjSPQ
	 jnQowl7Vm1M0d3C2tO69MzvmayayJYwZ9Ua1Jv8YjR8KdSf+FppEknW/QNVpf7BMujiDM
	 e2G0563KcSmCe2pSO4/xTPO3uzzEUPcJzj3+ch9kG+UOcGe0Wp3dARSmQtglTcg+QgJxh
	 z5gmXCyqZ2ogsNylw3r+gjZd7i/bCqNXhgYXEynnydaqLjGWipjjgM0vFWrBUnKdoLEfx
	 qAnRnPT4xZmhalnQG5rSm9wiVClaAbijV997IHQSBMXlAs1Yvij4N/Uh0c9Gg6sMtjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322038;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=Z7YeFUzG/6SlT6NDx809HtfHG4KU75lJArY5Bd/gtQ8=;
	b=lcKrE5sjcgE56S5OYj2OQZY6/RLBJUvwo0/8UB1Nqm42RhW8qlneTOz2PYNnE322WJMI
	 wF9kqzsbtOC7Ggz4pE2U5TQ5fUtem/9enKTJlaciXwajeKO415jA7UQeX8F2flDq2Fif5
	 rMI3uBJh5E0/D1sD277WT+vmfVB67laVYJxiWjLaxed//Z5i4owIGfWab6aKtoXIhTvxI
	 ipu6YNcSf2O9DBpTh0pvmFWBp8EtG4tnBUYX8hSFKitptaG9vyJwFsrjOXEnVvf9oKTp7
	 la29w5DylORexOHAzp3UncL3kpluF7saAGda6Rtzx7BPsvC+UAxjOULrjIcpbORfmvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fJDqY1+y;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622F7606A31D
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 08:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fJDqY1+y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Z7
	YeFUzG/6SlT6NDx809HtfHG4KU75lJArY5Bd/gtQ8=; b=fJDqY1+yy/wHDsbCn5
	IwUXwYhzJHLm3k4skhijf7Jk+6zJhhNJcJ0ZEmWV2+flCunFzwSXgIoq89sD+4mB
	4G5ym/C4FIF1VrZsgVAaU5ZC9SMa+Q6haPM9Z6v4vKpP+x3tzDVUEHrHdgi/MdrY
	ygIiQgmXaWcUeNgToj2tNzyx8=
Received: from thomas-vm (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCn2J_89CBrVouYLw--.54253S4;
	Tue, 15 Dec 2026 16:06:52 +0800 (CST)
From: Thomas Zhang <zht_304@163.com>
To: vigneshr@ti.com,
	vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	tony@atomide.com,
	dmaengine@vger.kernel.org,
	Thomas Zhang <zht_304@163.com>
Subject: [PATCH v2 2/2] dmaengine: ti: omap-dma: Bring back errata i378 workaround
Date: Tue, 15 Dec 2026 16:05:58 +0800
Message-ID: <20261215080558.479620-3-zht_304@163.com>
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
X-CM-TRANSID:QCgvCgCn2J_89CBrVouYLw--.54253S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF13tryrAF18Ww13XF1xGrg_yoW5Gw1xpF
	ZrK3y3C34jq3W3Xa97tw1jqF1Ykw4SqFy7Kr4xJw43Xry5ZrnrXa4rKa429r4DJas7Zry2
	vFs0ya4xCF40krJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRbo7tUUUUU=
X-CM-SenderInfo: 52kwsjiqu6il2tof0z/xtbC6hxnK2sg9RyyGgAA3w

Errata i378 requires software to explicitly disable the channel
after a transaction error. That workaround was lost when the IRQ
handling moved into the dmaengine driver; DMA_ERRATA_i378 is still set
up in arch/arm/mach-omap2/dma.c but has no consumer left.
So bring it back.

Fixes: 6ddeb6d84459 ("dmaengine: omap-dma: move IRQ handling to omap-dma")

Signed-off-by: Thomas Zhang <zht_304@163.com>
---
 drivers/dma/ti/omap-dma.c | 54 +++++++++++++++++++++++++++++++++------
 1 file changed, 46 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
index 26103bde6a21..9a24c8ef97f3 100644
--- a/drivers/dma/ti/omap-dma.c
+++ b/drivers/dma/ti/omap-dma.c
@@ -538,6 +538,18 @@ static int omap_dma_stop(struct omap_chan *c)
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
@@ -614,19 +626,45 @@ static void omap_dma_callback(int ch, u16 status, void *data)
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
-			omap_dma_start_desc(c);
-			vchan_cookie_complete(&d->vd);
-		} else {
-			omap_dma_start_sg(c, d);
+
+	if (!d)
+		goto out;
+
+	if (unlikely(status & OMAP2_DMA_TRANS_ERR_IRQ)) {
+		dev_warn_ratelimited(c->vc.chan.device->dev,
+			     "DMA error (csr 0x%04x) on channel %d\n",
+			     status, ch);
+		/*
+		 * Errata i378: the channel is not disabled by the hardware after a
+		 * transaction error, so make sure it is stopped before a new transfer
+		 * gets programmed.
+		 */
+		if (od->plat->errata & DMA_ERRATA_i378) {
+			omap_dma_abort(c);
+			/* don't complete the cyclic descriptor */
+			if (!c->cyclic) {
+				d->vd.tx_result.result = DMA_TRANS_ABORTED;
+				d->vd.tx_result.residue = omap_dma_get_residue(c, d);
+				omap_dma_start_desc(c);
+				vchan_cookie_complete(&d->vd);
+			}
+			goto out;
 		}
 	}
+
+	if (c->cyclic) {
+		vchan_cyclic_callback(&d->vd);
+	} else if (d->using_ll || c->sgidx == d->sglen) {
+		omap_dma_start_desc(c);
+		vchan_cookie_complete(&d->vd);
+	} else {
+		omap_dma_start_sg(c, d);
+	}
+out:
 	spin_unlock_irqrestore(&c->vc.lock, flags);
 }
 
-- 
2.53.0

