Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730019;
	b=ZSaRRUUzaAE0NNyq3fycousFr1RwV+xEA3mq6Vza8X1QHJi1GPJbS63UxU56t/VOk4aw
	 aCFz7kNHYjKc/zAMyrzOmrCX4FTBc4OXR224SicDbCMOiGRyP+S+sD6wGyGSzpB0iWfn8
	 9DX6oCE9MxswfHvrPEQ82Ps3Ex2RMqFFUS5ELh9jEAkTZIdF24yY/ikMLlGx/XdxOmoFk
	 YhJYDfwBQvZ0meWEJm3uLYJwn+jv6+8x5NZ+jNEYOt1+GduCTuZHtSZ2F13j/nn1i77ih
	 tARCIJPPaMblvWhpTErYLlZZmr6jqJWKNUuBJ/lTbe8ns74aNGbqxjjR53rLqTBx5FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mL8jIi2fLCtzKqs9D0WHfRqg0rvankiwDuZ/AboC+zM=;
	b=HhVyV3kaM7zLE72L4bU0MPOD2FZflsdlHz52CrKDlG4Rz4KedCTF+Sfno3ml8KynorpQ
	 h6VCf1Gxk3lH94HkDIMccFO9vfkqlNdqorczGpvHAlqoRX1z2YdpAmhcgaCrmQVoy4rMI
	 uZcKB9nKcETWpJt78CFa4QKxCYGfipYauntdTWGVPTROgPUcAd4RnuYYr6Q+DnccJ/vdF
	 sJjje/6qbGbM572JU3WvL68E06+TbOna96qJ8kbCsyRrxdC0EdcunWoGCStaMm+OVDwTw
	 SUVVemM3okugcDN+AerjFBCvdJqCrTvhM5xmhIsZsatByqPrBNjzmsNGWz6T/PJ/jWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfvDcfnF;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB64F606A33C
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB64F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfvDcfnF
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-6e560e00a86so1768987eaf.1
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730018; x=1798334818; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mL8jIi2fLCtzKqs9D0WHfRqg0rvankiwDuZ/AboC+zM=;
        b=LfvDcfnFP3jn68WeMrlVSMR0MkLBYz1MuIZOJHmWPqDwwgg4NlVQyBuNV51C5OoeC2
         kP1Rkn81Q9IZrbDlUtdJ1C26Nf2g2kpVesK+TrGliYn9iAbJKy/nvFVVvDTJ84YFFXTL
         LlOMAC1yj/Z+5rXBM9OQFNUV0ZTNgta7DD473fZY2xfhXePnH4UfK4dcqVt2pWaFQXRl
         mjXK+zg4v/x84k2IfeldFqUKfEOnvcKFKMklKQiehGEwxB8/bZOLAALit3BQz2Uz3GPf
         OmSrBfFIR8ylKuLtFAXEwv2ZySgAJh/st7EqsvtGq5jALBJtIuTShWGCjDQE9TvwSjSG
         zOKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730018; x=1798334818;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mL8jIi2fLCtzKqs9D0WHfRqg0rvankiwDuZ/AboC+zM=;
        b=YLNiLLUAsKICer9pCWnEjzWZB3oLJyk83Uc/C9OH0aR4Hv1vLTeORcXTOjAFhd4MgD
         1Qpqw0/3LT4G3KPdt4gkwWa/V8hfZr6UWOLBkrIN3OxHw0TKZLWcHk27aX5PGacOJTvn
         BSVtphawuqzMHwfr6ZgZwZazZupOUHalpyue3NDPTJ8PqkgawynPU7aQtJf79YbDriHR
         ipP7Vnf84SGdTnhI2SJH4N7OwIsRaMWQVDTnrMdPNlQ3xHoeOrCir+9uiGIzTzJw5Rum
         EH1BpQKeOdFiPk9M38luyVx9+iqorToL7YgZyzvZugAxx/RKYfDzpT2nUSawiVLw0O0d
         2zvw==
X-Forwarded-Encrypted: i=1; AL+hErHJN8+9O9D3+fRCvZeFINJ+vit+qh+p64uZjbFo6ZtBAlUAOnuOEERyod75+f23bIGH7C5acvHzhdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uElT+GBLWrrzK4U2tZ0O79Tam8zcfjP/YeKcloCPdsmPv1AJt5a
	YrFwKlMFonrxLfWJGOLh6BO0MwUTHVmlxZLTF0Hia7/m4zDjn+qO9Q6q
X-Gm-Gg: AZFdTZdVIm3mGZr/EG5OlPXxCkbJmTR07z1ikCBfs+RCCn7mL9CXYeXdkbxRTEmzc+n
	TzCgjhZv7OLiMI9RGS47VhOTNvhSLRN9MNeuYfycLIF8xy8NtTsP4hRvc06XwRn1vbyrZJcLj+y
	nn9qhjJyJs2eYVnSEH/BVHBkE4xJfsGxGlsfh9Ta49vl9Jmp1oU6/OBTgAH19soCZuuR2IN9Z3+
	nIfEaR07/xyiRBQIVvIKDTawjzz9NI7gUfVFuHYDH3lB8VdJSINXQuscg8RBDdPGtnoPbBKS8ln
	VH+2m1tl5CWs/+vfaE48iQXm5eUqgXIVB6Hb6hRMIwqVkNafRkWwYKn5qBomt5kHT0XDd+rNoh3
	y8M44QaPm4YNQpXKyIUliQwym5B9eRAym0qAzR0GDhzi1IBkt3ttRecpOczoIDgcmn/h9bz2xpR
	RN9r292P+Hr+Z0pNW18Kba9E2qJ7eQFDCFCug1H7rOr4cw0KUI762SmADqV16w4exeWfCUjWZAS
	B3fHz3PWN2VOF7V89fWWJGBhGpjMnEd1q76D0/NU2wS8cSOoKtgmZzUFaJNyjjUxaMKidzN04Ug
	1cJy1Ws1lZwu+AyuSqw+W6MDRoRYvnDmb6kXt6sY1/lhhiDY6J+ECkiGIhB53ehwr8xhXz2g3Rp
	zdetR3nQ2+x+2wmwnK8/f/oo7d/liIomS0fTKGbZJZ8oUS+34xjZ0y6GezivP91kleF2l37P+jF
	Zj8bWcA+BHxNLvBt1VifhZL1YbzSuEq7Uso121eTl+Tbzil2t0yZ6JEDhRVrsRuhk1yhru0Aw6R
	Yk6
X-Received: by 2002:a05:6820:1898:b0:729:2561:d6e8 with SMTP id 006d021491bc7-72ecb2e8ae9mr1853300eaf.88.1797730017737;
        Sat, 19 Dec 2026 17:26:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:12 -0700
Subject: [PATCH v6 03/16] dmaengine: sun6i: handle the last partial
 interrupt bank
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-3-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The number of physical channels need not be a multiple of the number
covered by an interrupt-status register. H3 has twelve channels and
eight channels per bank. Rounding down the number of banks leaves its
channels 8 through 11 without completion handling.

Share the register dump's rounded-up bank count with the interrupt
handler. Stop processing the last bank at num_pchans so unused status
bits cannot index past the physical channel array. Use the configured
bank size for both limits and the physical channel index.

Fixes: f008db8c00c1 ("dmaengine: sun6i: Add support for Allwinner H3 (sun8i) variant")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260706065650.34B131F00A3A@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 6fc3a587d622..14daf3662aab 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -247,6 +247,11 @@ to_sun6i_desc(struct dma_async_tx_descriptor *tx)
 	return container_of(tx, struct sun6i_desc, vd.tx);
 }
 
+static u32 sun6i_dma_irq_banks(const struct sun6i_dma_dev *sdev)
+{
+	return DIV_ROUND_UP(sdev->num_pchans, sdev->cfg->num_channels_per_reg);
+}
+
 static u32 sun6i_read_irq_en(struct sun6i_dma_dev *sdev, u32 irq_reg)
 {
 	return readl(sdev->base + irq_reg * sdev->cfg->irq_stride + sdev->cfg->irq_en_offset);
@@ -269,9 +274,10 @@ static void sun6i_write_irq_stat(struct sun6i_dma_dev *sdev, u32 irq_reg, u32 st
 
 static inline void sun6i_dma_dump_com_regs(struct sun6i_dma_dev *sdev)
 {
+	u32 banks = sun6i_dma_irq_banks(sdev);
 	int i;
 
-	for (i = 0; i < DIV_ROUND_UP(sdev->num_pchans, sdev->cfg->num_channels_per_reg); i++) {
+	for (i = 0; i < banks; i++) {
 		dev_dbg(sdev->slave.dev, "Common register:\n"
 			"chan num %d\n"
 			"\tmask(%04x): 0x%08x\n"
@@ -589,12 +595,14 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 {
 	struct sun6i_dma_dev *sdev = dev_id;
+	u32 channels_per_reg = sdev->cfg->num_channels_per_reg;
+	u32 banks = sun6i_dma_irq_banks(sdev);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
-	for (i = 0; i < sdev->num_pchans / sdev->cfg->num_channels_per_reg; i++) {
+	for (i = 0; i < banks; i++) {
 		status = sun6i_read_irq_stat(sdev, i);
 		if (!status)
 			continue;
@@ -604,8 +612,9 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 
 		sun6i_write_irq_stat(sdev, i, status);
 
-		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
+		for (j = 0; status && j < channels_per_reg &&
+		     i * channels_per_reg + j < sdev->num_pchans; j++) {
+			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0

