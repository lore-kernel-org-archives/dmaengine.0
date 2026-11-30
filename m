Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034826;
	b=m0ssYNifmuWb31KFNt4nqva8klEwbPKZiZ+dTvzcvN/eVNQXxLGlBmjg5inuO4nF2SwH
	 rD3YbctaE3Oq6cCcqmyaEEDIBpkEYkPjbng9G9oIvsrSCWfx5VupNSng7RLzK4nn/Tk0E
	 XzsJJ6EBNkZFZAOlOj+muWevAXe/ZvPdsHSaLoXBH//SvO8sD1eMzCnmum5FQLaUyu4hY
	 m0+H/OVVNvPJVCcttfXEyouaulMUd4kQQ6v3hGo5b0uO9E6MOqEraEWHqLRxXifUHHdPm
	 tvzIZfAkwFcIno0n9NiI1gSaN9RgSv3Cwblc8xULdCKx8OkcebAa33xXDsZq65bj2kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034826;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XT6t0fSLeYiSUTE7XAM5tpYLLUZwbCT+kHpS/t9tDMY=;
	b=zilsRqOgBFErocrbJS7OGMnKbok1hNLX8/O4NFsgr5LzwGIKOdpXDyxZPzvSQy18dTcp
	 7huHwkFBWRgDyq/WFRkW5C8WYKYqNFjGR+v5KissHcdtz50pA9LpSE7cicLWaMFgyU9GI
	 I+TDDTsCos3r2pIri1SFX5/p7Vbae6342eIHhu9CeQB3wboiXSbArYqcky4rv/lQ5Ve6I
	 /z9sZk7Abx5w5XTDZBxoQS4Kzl/PMgQ3hc0bCzkLloLGMf4mMf3YL4vrf6mCBtDf3r01l
	 LoFeSaEpd2ceWiE53DQ5GheWn7wGP9qA53QBOlA5WodVVXO43mdeEOUtbwNn/eudRxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="W8/EqCt2";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F56606A32E;
	Mon, 30 Nov 2026 10:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F56606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W8/EqCt2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=XT
	6t0fSLeYiSUTE7XAM5tpYLLUZwbCT+kHpS/t9tDMY=; b=W8/EqCt2LUdIiXC7Eh
	prkjv5Xpua21sgAKBC950xYJPsX3K2IULc1ZXUtCuq2JAPMCmUdw/7YluFc2CAZl
	n/Wr6opKzfMktTsYzztfiGG8XSqd0w43ep412/ii+TEFEbUsMixktEdg2KIGFd0K
	+SY2mVwFNcHiX/ampMc/BeoUk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wBnRyTtUA1r8+58LQ--.43174S2;
	Mon, 30 Nov 2026 18:33:18 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	dmaengine@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dmaengine: mediatek: mtk-cqdma: fix list entry type and locking in tx_status
Date: Mon, 30 Nov 2026 18:33:17 +0800
Message-ID: <20261130103317.1383850-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wBnRyTtUA1r8+58LQ--.43174S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw48Wr4xtFykWFykJr1rCrg_yoW5Jr15p3
	y5K3y5CrWUtF4xWF4DKF1jqr4rA3Z5KFZ093y7u3ZxCr45Arn0qr17Ca4Y9Fy3Jr92kF97
	JF47tasxua1jy3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jMsjbUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q5tvWsNUO6ApQAA3O

mtk_cqdma_issue_vchan_pending() links active descriptors onto pc->queue via
struct mtk_cqdma_vdesc::node, but mtk_cqdma_find_active_desc() walks
pc->queue using struct virt_dma_desc::node. This shifts each recovered
descriptor pointer so vd->tx.cookie reads the wrong field; if it matches
cookie, to_cqdma_vdesc(vd)->residue reads past the end of the allocation,
and otherwise active transfers falsely report zero residue.

mtk_cqdma_tx_status() also reads cvd->residue after dropping vc.lock and
pc->lock, racing with tasklet completion and descriptor free.

Walk pc->queue as struct mtk_cqdma_vdesc and read cvd->residue under lock.

Found by LLM-assisted static analysis and runtime-tested in QEMU+KASAN
(slab-out-of-bounds before the fix; 0 KASAN findings after).

Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/dma/mediatek/mtk-cqdma.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-cqdma.c b/drivers/dma/mediatek/mtk-cqdma.c
index a7000608d..61fd98a92 100644
--- a/drivers/dma/mediatek/mtk-cqdma.c
+++ b/drivers/dma/mediatek/mtk-cqdma.c
@@ -419,12 +419,12 @@ static struct virt_dma_desc *mtk_cqdma_find_active_desc(struct dma_chan *c,
 							dma_cookie_t cookie)
 {
 	struct mtk_cqdma_vchan *cvc = to_cqdma_vchan(c);
+	struct mtk_cqdma_vdesc *cvd;
 	struct virt_dma_desc *vd;
 
-	list_for_each_entry(vd, &cvc->pc->queue, node)
-		if (vd->tx.cookie == cookie) {
-			return vd;
-		}
+	list_for_each_entry(cvd, &cvc->pc->queue, node)
+		if (cvd->vd.tx.cookie == cookie)
+			return &cvd->vd;
 
 	list_for_each_entry(vd, &cvc->vc.desc_issued, node)
 		if (vd->tx.cookie == cookie)
@@ -451,13 +451,12 @@ static enum dma_status mtk_cqdma_tx_status(struct dma_chan *c,
 	spin_lock_irqsave(&cvc->pc->lock, flags);
 	spin_lock(&cvc->vc.lock);
 	vd = mtk_cqdma_find_active_desc(c, cookie);
-	spin_unlock(&cvc->vc.lock);
-	spin_unlock_irqrestore(&cvc->pc->lock, flags);
-
 	if (vd) {
 		cvd = to_cqdma_vdesc(vd);
 		bytes = cvd->residue;
 	}
+	spin_unlock(&cvc->vc.lock);
+	spin_unlock_irqrestore(&cvc->pc->lock, flags);
 
 	dma_set_residue(txstate, bytes);
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

