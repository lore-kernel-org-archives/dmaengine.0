Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164830;
	b=YgI4VG6aWz8ruGEFY+p7dErcifglqn5SOdgTqeiCWm5D6Uxgkwofqf4nDTTOCJnMNdR/
	 BM7W2IZc6Pll7v4H9F34bYaDbdNrb1khU8qlL33WNXuDhFLH4wtXeHRV1WPieyrOetLnc
	 iXmqjf5ORuW/HwnrugUnS8Tmw2OGV3GJpQoGjykIeF0j1SllUJ51D7P/hgj8zcpvMxYXO
	 rxQpclB9OEOHz8qgQuKB/rgOD5L9B75bnB/pDR88jA5rA3UmcR6MSe7BydhvYc1KQMFiv
	 52WHe2RWBxjnJ06ovOZW7DKoWiLCWAOFpWsdETzVnB1vL7jR7ZeNUS23vz9uHPpNEGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164830;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Hu9eckpThBQ7vgatagPbgXWWffRjlT9aqxjaeTOpG+E=;
	b=J3tBGa5JxSrVk0v5WQYeDQWLqlDIW600XSzzgLuuflE3W84BdGB5qjx7SbjlTqWWP1iq
	 yuFYD6rJCz0KJRPRybqJlMh/82cfi4bXh7IUFTrP7V8OGkvfpqK79P8bLFEI/bP/y+cv/
	 LV3Fyc35K4mh9pJzoInIio0zYgmTewirgfJw3O5bCjfbGEpZxa1jvu4l0oRHbOPYbUOX9
	 aiyv5ZsR3t3Y4fA2o3X3MtxB3tm33TZ7ytmer0L+aoBFjVBNeW5i8gTi1ctsOx3Yrcmvb
	 kQOKfDicofjFQEK8bY5YjNhXY+ca2G8lDGtZtHE1uqmnT7XldMVoMM0oXjgUyPO5tSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=iu+fD4Rn;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BA5606A693;
	Tue,  1 Dec 2026 22:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BA5606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=iu+fD4Rn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164819;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hu9eckpThBQ7vgatagPbgXWWffRjlT9aqxjaeTOpG+E=;
	b=iu+fD4Rnol61q+srmyOFsGIh6qukf74E0ZDT8nd2aaEM7xwH8/NF04O4913H12DV7VDRuE
	x4djVNwQmiug3phHvKHn/TfxDctnyJJMtM2tidVd+drbSKQs0XIN2jCY11+8dDkkPYiDsO
	tZNALHrAN206wZSEXA+lVXcoEYL4JYI=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 0d8420a5 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:19 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:19 +0100
Subject: [PATCH 08/10] dmaengine: mcf-edma: fix wrong BIT() usage on u64
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-8-99748ff19937@kernel-space.org>
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
In-Reply-To: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@sysam.it>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, 
 Angelo Dureghello <angelo@kernel-space.org>, 
 Sashiko AI Review <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2

Fix wrong BIT() macro usage on u64.

Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/mcf-edma-main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index 4e46110a2a98..281919f59612 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -29,7 +29,7 @@ static irqreturn_t mcf_edma_tx_handler(int irq, void *dev_id)
 		return IRQ_NONE;
 
 	for (ch = 0; ch < mcf_edma->n_chans; ch++) {
-		if (intmap & BIT(ch)) {
+		if (intmap & BIT_U64(ch)) {
 			iowrite8(EDMA_MASK_CH(ch), regs->cint);
 			fsl_edma_tx_chan_handler(&mcf_edma->chans[ch]);
 		}

-- 
2.56.1

