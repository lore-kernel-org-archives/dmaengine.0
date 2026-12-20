Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730034;
	b=mNKMd2zvXTKSqtrfMYtso37myacsZXHAZtrRdE7rKKWs2VV6HpN0vyIeGLMsQ0VoLne1
	 MQdP0seF9MV+ozJchAJmjLbBj15F1cYWrw+lO38k2kdzTi2kI/mgdyYA0FoU8muKYflIG
	 ktNOc40odP0qaIQVbNx3QgTwbSi4Am0hzYM5zcbUHphTv9PEjWUWfMs6w6rct8rsFcFqq
	 DivDrnLgEYlHXXYsUtuc9eNl+PMbHUzggqA5/rDDyiolz7wBQs7rkEK8gUeLHO0DtmJD1
	 NtqtfD4Vbv2rsWS1MSrMIGkiMBBz6gKtYz4IIGeFFm48TA6fi4kU19WVZ5EUvyBOv9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5PzmtGzoVanb81iJon3UFZnh56F7RiugbnQO5Nux8gc=;
	b=3K8At7uFmmrZxwJmajM1rsbU5EH79INlZXtbgzDwWW/WZ9GRfm8jdLSG1kklzhEJ58ae
	 3LlYY6azXuH/VV8uk26mJXaltdri9QdHuHpvoOCwQA3HzKL6hZUf40IwIIUCrOoUsQbI4
	 q/pWZSwSYTBQW52yF8avjIZyv2umMWFJu9CeoGwPhUvUxU72s3vHTgbzi9QxmHAd0Iw5G
	 vz07LRi0sg4P1Nb+Fb+2q7Litx7glkZArdyUj1djYR7shWBAFI3S436A47nfqVDO5YsjS
	 0RHNFhdQeIgwRLTDIUiH7esA2DxszbHo2CsVGwAJegMldbi+PWAAzrmajp1oSf6zUQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBPKV7r1;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2340660A2621
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2340660A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBPKV7r1
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-7324cbf4783so61507eaf.2
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730033; x=1798334833; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PzmtGzoVanb81iJon3UFZnh56F7RiugbnQO5Nux8gc=;
        b=TBPKV7r1GWp1v1/QUOzcA6QR8L7dT/VbzGE+5OxbnKM6KAz6nNWnR+2+PbvOIivICo
         mcnppA06vvuht6qI6Bd3uBZrwUa8LNuou35MWqd3pl0knIVTQ0SDxMwfBf4zorcPEgsz
         z/eJ32lumefl2gntfoGGw7/8JVj7Ko2lm36lMTus9DHn91X6bNT4w5yYjAZ5qXZQD/Ca
         fvpo1g4+2Wg2bPwV54E6Znf7i/zpRTksSJ/hp2okrbtaGqVkleIobUzXYQ9l6mT3ikv7
         syl4bTS7RoUU5hJjAE3bl9fT+tJLHSsjPxB3uH+hCNrC8WMlWDiB63rjcgtXMHXef9w7
         L8Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730033; x=1798334833;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5PzmtGzoVanb81iJon3UFZnh56F7RiugbnQO5Nux8gc=;
        b=IVfoqi1aDtTmE4l7Pv8tHhBwAkZ5lOw+Pi+fihnHxaYMpbygV4Ai7C7SHsjgwsHdH4
         1wheWsh6HYbPg221e/8yfIUbRulosfDWBa62oOUjuMD7umZfLbmEgEKxwZzd9E+0ok7Q
         elI9v+nwlVg6OKN/HruFsat0fuP7/SVcG+dJBm5vLEi3Slvl8EP8wARwUexEJJ4qObey
         BUHbLcWMuHNd0Yq40kQoNt/KseW5mPRne29TZLx86gTgUBgLvaXjhiBguQLr4l0DeMvJ
         Q/FaS56XsJgksbvNaxmo9jThkDsT4CTNiYTQYtWE7q2B33vy8jsXGF3+VUkCtilrZ9J6
         f1Vg==
X-Forwarded-Encrypted: i=1; AL+hErEYjhBmPtswK0sULJGeR3u8zCk57+jUqhu30dotSkC20YcfTkoFtnvnwBjYputenJJQygek1UZAR1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGW6vfDDCDK5DMLHa35X+pxAy7IA2nBrVKpmRotmrlqxJmFztef
	po6QYad8GQnXVhaLLzxWbxIT6PzW9CO2+qf/APHmOlo/bm4dL6nrEwOr
X-Gm-Gg: AZFdTZcGlFDhYnPD5XlX6aTXyDW5mOYEDwMZ2j9HPgphwCmw7a1AqyeST/BtJoCrXjZ
	TK/V3Szwzj8ihGPuZ3tg415Nr5C3IAJ/cdnb6D1UGS8llmPpIH4paHo4P7ZqFd0qpuz8MF5sc/O
	tPGyhzAQjP5JpY2+r79THf1BE/Dkxo6dXIIbeKCEIRi15an672TX6H0l0dqUjktfTeKpXFRvDwy
	RTE2d8R029beqB50zB2doG+L50F8ueVjpbbiNHpoEmmPgepNagpur46uNB7T05Yov7+3seJD1YZ
	Nb/xGQZ8eEpCoq0va7s7Jq4M0wECwvevW/+eWNl/hnVPCK8pfMz8U0FRAYNz+jCZyQ2FV+afWan
	fGaxtjR2orbrgCN1MxPlT8ao3WTLJyejO4rYnN6ZwzVTcMSLvY14MN0MjQ6Q+1MSy0KiO1JcFCJ
	1dWTnNHak5YyqYZFvhgWrCnfVVom43n5w/dzKbawIRiWa8eEde+Nr/2PoWUpA9pLzQDQctcxLuC
	iIk/f/OcMGIOP4PCscWwBhNcuaYpbVXfwTNxTWzX+cI+cptZSwkyuHz8dkV9bK2/nwhqVXog0yd
	6Qr55h24PfFxmvGkUiCP4fzeX2KmoOyPzKjdisPWBo3hb6e+QfJ+TJHFhmitgLDaRixu7HHFNhw
	JSqybBfo6RsMH4OO6A/YhNStGxisy8mYzuFT6DpT7pIYGGOz/tak8kzGCl+5YvOoBZtLy9mHpcf
	Tkyso1YRhJ0J8P/4IZtmpSISvGMkOnxfyTsaO5YW5N8FR2xzfEluJRJLavQ8FdtFSx4YciXP3+n
	lyV
X-Received: by 2002:a05:6820:1899:b0:71a:fec1:da41 with SMTP id 006d021491bc7-72ecad222e9mr1850713eaf.37.1797730032971;
        Sat, 19 Dec 2026 17:27:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:25 -0700
Subject: [PATCH v6 16/16] dmaengine: sun6i: keep transfer status queries
 local to the channel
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-16-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Polling a long scatterlist can delay interrupt handling and starts
on unrelated physical channels while the driver retries the register
snapshot or walks the link chain under the controller lock.

Assignment, completion and termination already take both the device
and virtual channel locks. Take the virtual channel lock when pausing
as well, in the same order as resume. Holding that lock alone then
keeps the physical channel and descriptor stable throughout a status
query and serializes the query with pause and resume.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 71761f549de2..9ca4d32db6f2 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -219,7 +219,9 @@ struct sun6i_dma_dev {
 	struct clk		*clk_mbus;
 	int			irq;
 	/*
-	 * Physical channels, pending list and registers; nests outside vc.lock.
+	 * Physical channel assignment, pending list and shared registers.
+	 * Nest outside vc.lock when changing ownership or pause state so
+	 * tx_status can sample its own channel under vc.lock alone.
 	 * virt-dma also takes vc.lock independently for its lists and cookies.
 	 */
 	spinlock_t		lock;
@@ -973,6 +975,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
@@ -983,6 +986,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	} else {
 		list_del_init(&vchan->node);
 	}
+	spin_unlock(&vchan->vc.lock);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
@@ -1094,15 +1098,13 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
 {
-	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
 	enum dma_status ret;
 	unsigned long flags;
 	size_t bytes;
 
-	spin_lock_irqsave(&sdev->lock, flags);
-	spin_lock(&vchan->vc.lock);
+	spin_lock_irqsave(&vchan->vc.lock, flags);
 	ret = dma_cookie_status(chan, cookie, state);
 	if (ret == DMA_IN_PROGRESS && vchan->paused)
 		ret = DMA_PAUSED;
@@ -1117,8 +1119,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 
 	dma_set_residue(state, bytes);
 out:
-	spin_unlock(&vchan->vc.lock);
-	spin_unlock_irqrestore(&sdev->lock, flags);
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	return ret;
 }

-- 
2.53.0

