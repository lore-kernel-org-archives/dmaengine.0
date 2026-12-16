Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379416;
	b=jaPf+8hDIXr8aqP2EIXudB2my0cHy8FGoq94BXqX49LAsT1CZ6dh8C6JTJwtqS0ow0PS
	 jrFLobgqokJar1254sqj5WLQVdixzNapGo93EJuPiAb3/iW79m3lIOSWVZNoNJWBFcKiX
	 jU6sQJpw8TszKk8ByPaNo5avkWd8snes32gaoTT9RT3M4TsBH+IL68dYhO3RcI14zBHhs
	 EwvyEp3HzxsktY8i5tQMrjLi75+kV3TzCqkiOmjdqyQv0EC4288HoAZJw7gn4M0oiWWnr
	 b+1h8gnFQbg+7UujIWyIj2XtNWDBrDan6id9qsdYQHFzYqIT94btLVWJTuBTTiqUl6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qfhMi+suH1f633UbmL6BwlNYDp9ysOIqbWGZlp0om5A=;
	b=NG0QFSYR5QFZsP2I01kq0sWBEcvGOnnxOwZi8+L1QB9REXA0s4tiX2/t7erVYilNy/ds
	 btIDiYIXGHFzIw+x0QM1bo0vJa81/7YKZOTu1FiDPYS/iH9aW7fWWlippmVijhI64MjBQ
	 d6CMyvcndsI3nMhlKik6UU7+rn71WuWSkQm/I8itGOvBxWYX6+qYfyst8iBiIjCOAzTiU
	 omtFTRJiIFY9LgOoTeQ/2hxixnP5P8eN9DrBh8mzf5YfgVssBMVliZXl5Wzlj+gxmHMv2
	 2pviPToooCmdSTxxB40yj//Gm95VU7mK/e9iypc1IgKfaDUbZThR4ovBTaBTyADAjEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alnkaawW;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119E2606A31F
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 119E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alnkaawW
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-48e9476e26aso569984fac.3
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379415; x=1797984215; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qfhMi+suH1f633UbmL6BwlNYDp9ysOIqbWGZlp0om5A=;
        b=alnkaawWgnapJxixJOOYK/cS6fDqysDhSgwT7uAh8h/9x0JEheOE9m6nayBZd7XIoY
         ZAfiRmXgUCBLXVDiFm0G33wvous8XGX2GfyZsiDtnt32k1UhCbb9R9UP+Vi4qF8q65gA
         3FEu24NjqTKRAGSdEbcwuwc9+fU8f5sMS/jQNbePenzwDiIVoklW4EoKH/IhQocLBhU5
         MQZ175zcL7RBBTcDKt2AVU4sG47XT1XzuCvC6ydO5Akb2wUX4r74uMXHxWkLx3H4VELw
         jY5CKfgC0zBR+ut/9MXBQclnPXe62bXPwXa9TAxI37vJHEsrFy0smBX4vUBp6fFJN/x/
         wh1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379415; x=1797984215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qfhMi+suH1f633UbmL6BwlNYDp9ysOIqbWGZlp0om5A=;
        b=kqNb2HZhw3PoU5dwiKuTlKXSpgSp0Oen8aLf19S83QVVR3hJ9qvvmEGdJvtyIj3rzt
         YUFMSSqCeS0ieUxaIAqQO80KVe4LDFjWuKFwXZB1UNCOMgHddpTpQ1xv2Tt1QBaX9EbK
         C9k6oXDUWs1f9Y7qy0w7OVH4eZOoirVEARsRoG9b0c6Cq4HCcU6vG4fmMJF/hg10vtLZ
         fUvN4PsY8EEuSGo4911bhim4Qe5gAS3G2sr20yBKDuCQGh428nGeyrkqMq1h547zjNhw
         HG2llPeFFKCbhfFb2SrYVdyjSNC/r25igtQ6/68+NAaJl1ghEcMfiuc9EHBXvw82pBxg
         /Viw==
X-Forwarded-Encrypted: i=1; AL+hErGddHX41c7mtVhpxKQp9GzhxlQ9EjUCtv18b50GM32niQ0Z+43MiAcGFJ+bKsAzGxm46TK7NzpHhO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3uBmoK0Xm4I5g2bPeWkK5YcBjZpuYRYS2Vp+dIS78/ZD8rFOY
	//oM69RgWKK4RMJLOkWR46wql56iB3UafEMnOhPNHvQaPLvknFrYzqhp
X-Gm-Gg: AZFdTZfJ0GFfx/pEV1tHypRyR2A3rVCqonwEUANUt8KqKIvx5pXDHdy06yQm8a0r47k
	hidk6710NW907lPJaVL3XkYAK6L056yvCgrZMhXOqTm1xuxlPOT+gwGuWv4cfSUl19irkw53h1e
	TRydsUqdKYP8iMpWwgsfHuxvJt4ZLQFVIDcEMQUmXrKT3Ftia7qb0QIWjOU94RXHFgEr65DjUCq
	69R8/5SvYTPqQdOUQ5vgV0gxwzlg5eB5lfJw/UJjAmPDFGwXUaDYgUOWjBz4XU/zG8+as7tVsTG
	0FFgFi82VIY4EQ4G5qOF2RTVoBGTlx7vtsGZVlnMv7iBZaQ9/EwXcQjUmClBFCiRvdOyoiLjOZ3
	GG836f6O0ndY3PR4sPmoSlPERfpPvnV56BxBKRsPG/d9KPGu6FNcSQde6UrOlZuqIeXz+JI8mJn
	lTG3jMYYcih4s3D1+wZ7osf3EEfzDog/GMCrxKhbqLoRLBkKyuHPd+9qtBRxO6jDaxmvyLigVYt
	alhmZ5m3bxHxKnVXYw7CL8Xale3P+UqW6nIQWbenaV0MtpPaO3ISWLc5Lf0BEReyYou+UKDKSJf
	33cbLfrj9kJo0nUd3aeAHgvbY3kGdh70SaYxUoeKlX115QdezmLMV108eZK8ynGUVZ0uC59HVeL
	jlYkLri8fT2h90l3nXjCsj43qxbJ7tehxoVZLWMMUiB2lSz0pNeU3Bk3bhUEjJt1E9b1Ky76SbW
	aBSv7VlPmGV02PSybzPDL0RUG0TZTuhDb1HVi1o7l8XM472ETJdBeMr/ZZI37+hTCOVwgkl/N8I
	cc=
X-Received: by 2002:a05:6820:907:b0:71b:8696:f9ac with SMTP id 006d021491bc7-71f586cc336mr843733eaf.1.1797379414661;
        Tue, 15 Dec 2026 16:03:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:03 -0700
Subject: [PATCH v5 04/16] dmaengine: sun6i: handle the last partial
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-4-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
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

Round up the number of banks to visit, and stop processing the last bank
at num_pchans so unused status bits cannot index past the physical-channel
array. Use the controller's configured bank size for both limits and
the physical-channel index.

Fixes: f008db8c00c1 ("dmaengine: sun6i: Add support for Allwinner H3 (sun8i) variant")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260706065650.34B131F00A3A@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 885cb237b2b9..9533f3bdb949 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -589,12 +589,13 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 {
 	struct sun6i_dma_dev *sdev = dev_id;
+	u32 channels_per_reg = sdev->cfg->num_channels_per_reg;
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
-	for (i = 0; i < sdev->num_pchans / sdev->cfg->num_channels_per_reg; i++) {
+	for (i = 0; i < DIV_ROUND_UP(sdev->num_pchans, channels_per_reg); i++) {
 		status = sun6i_read_irq_stat(sdev, i);
 		if (!status)
 			continue;
@@ -604,8 +605,9 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 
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

