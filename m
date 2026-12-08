Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762129;
	b=23iGNVK7sJPst8KXD/PcXKrI4Oo1L/vmgK0hMqmp27LXVxAaHr6Ey/QCIuZ2WxYzEGHu
	 Zafwk6rU4FeZHmDMkN7Hedz5PJOtNWFdOoVuXQe1DAwRi2aZjsqYG26MCEAASMe7s+YMB
	 sl7AWPHuQuZR3ywFC4KpuJzE3JTC6FE6eArDloe3z982kO0ZsqgAQF77nFtGozsH0FwY6
	 8/AOfImcINDm8+NHBIEUP61DNkvNZwLtss41KIZjc27tKXi8V5C7sVkh177GLCo3wYmm0
	 qAIW9SON0Lj/kZz/zXq7PTXXPTlaAaIU4VE45zFTpWV6fdUURj9Jts1vNI9g4zAs7Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762129;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=reMvw8/DNzlrutA4LjLOxIeAGLB7F6CogKs1bz26UFw=;
	b=aTIU1w8FTN+ecctTm3ExIAKBcaebQ37bK0my4ZoQLZcMlnBuyxqQ20lamSYUqaA/z0QT
	 Vdg28WKEBDulmxTNxk5IOM7U9w22tcU7/1xgO0E82VOURgKfiMQ4+gc9jzO7mIgbaGIM2
	 GpZW9awqGYm6XerdsU9/fVVYcvVfIjOpopUhbzfK7nTJWPT9ef1Sl/C7kuH8aaQ6puGRw
	 JkiPJvaT8OoYxYNns7N1RL6yoO+IcIaf/AJSQ7LWvcZ66bONykshqIkwVM1smW/VIjI+X
	 MXrGSn1E2VxjDgfOWF5m1fFqL9/31Ezen9jEO3NYBEcXJButKvOE9ubYv/kLQG4l45g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=jpz5kdy4;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D6B60A2605;
	Tue,  8 Dec 2026 20:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D6B60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=jpz5kdy4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762117;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=reMvw8/DNzlrutA4LjLOxIeAGLB7F6CogKs1bz26UFw=;
	b=jpz5kdy4ZceBCN9IMGRs6Rxl89QEIbU1Vylb0XlMg6S2g2S7eTgxzktFBVtY8SZryxwV7f
	0Jn/SbiqzFIGwHRuZPRs3uB93eIFowU58LOTKHvfmaMMZjnOyIQk+Cih7qz+DeCFOExBhE
	SPDH2Zd19+qqcD8gTUg3pU/GojFwuBw=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 5540cd69 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:17 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:13 +0100
Subject: [PATCH v2 09/11] dmaengine: mcf-edma: fix wrong BIT() usage on u64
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-9-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, 
 Sashiko AI Review <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2

Fix wrong BIT() macro usage on u64.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/mcf-edma-main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index cf2048bd77bb..82fadfe4552b 100644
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

