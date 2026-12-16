Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379431;
	b=LLNTHdcHUOvOSyLb3nabGDUUtkWdk9u7x4qMkFVYCTkIlUQfvuNHU3osynihJPPulXQB
	 L893gEWotHalCrYk/LoJ7Qbmu5lOK+xdCCKPGfRAkayFg6lKHOwvA34VewFomuZlBShSm
	 spSQu/GT8I4vMmKjjsOqEGIhIJ+ES1LWPChweTW0kBcYs6CByvWXEEljfBjNU3QqDgKlM
	 Ae0asiHpYI8cPxB2X4dmL0oXGs9m+sj9zTqwiydd7tWI4bB3PYc55L4hpbwIJ1V8B4hBx
	 2oZGF3PcFdsNz7w53wVoizQs13ujfAm3dGvU7GnvkIWoxQSb00YPGnZc4yJ70SVdp+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=79/jw4Qk0KWP3WoMrfgh4OEztL4XSp3FICFP48GnQLc=;
	b=QS8AhX3HFtP6UUjUk5+OiHl3utYTmo4qjZs02HyAytxAwilWFvdwisLn2I5pzygdBCKY
	 8fivOAebFvQE7LQSvJHnw5xk7Z03Qm+YE5rdSnViZsG52G+UyVcvGrcA4UVbbchF1ehi0
	 Ommub+bmkpVwXcGsYdblnh/SUwAeT3rovlYCt/c9T6r1SUDlu8VIymwqwIR76IL+10THa
	 Rkn47eUeDlW6SjylvMkIgFN7LBg4zoDmB0mJmvgVX4e82GYaQ+OqAOq9bAylaRgqxjjn4
	 2oy5mTU8fiYFIH7hG8YlqCts4zKket+eLBMXnxBQML537/pvv960Sfa89PPnylos5PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLuok2NB;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AF060A3831
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73AF060A3831
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLuok2NB
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8633b750a12so791135a34.2
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379430; x=1797984230; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=79/jw4Qk0KWP3WoMrfgh4OEztL4XSp3FICFP48GnQLc=;
        b=KLuok2NBPwZc8TNtUmfYWyknA7gbKV9286Tco1bXk3iyejfc4jFnBS+Bxj2XVxoaId
         yPNoVxFb7aMHylEEtj48oGYZk2MXdgq35ltAzPkAZoKuMjOuujMdzvV0kWQA15F6+yAr
         HhFMXpreIFkxfeWVQL6sJN5DDyeuy8GGFMy40zIXJ43ZlRv651XL+nWVYsH6QCrj8jRM
         bevUY5jzrp/yVCObGtSfE3ENz9FWefOFD8WwlvQkDkRGyOJmftoXZrT3PnmyshVU8ktP
         U957m4bzoR6xCGwp1ktSPzwkR8p6ulRMxxtLjDuFXJiJvQ0QoLRTuWkhzRz6jptuNaSN
         CEUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379430; x=1797984230;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=79/jw4Qk0KWP3WoMrfgh4OEztL4XSp3FICFP48GnQLc=;
        b=Gcb7qdR0bM/WPzpcU/zi10nPNvkuvzPAMLLc+xaxinvyrkwemH3hiJD9QCZtgaOeVl
         1d0f6m4AENSJ8ilgN8bMl+2GSFvB2LWz5kf8F3E64JSLUMZCYKtC/Lrd7BI9yVrkOOV9
         C6dhstXpcfQgnlCV/kNgBSLV8UG+Vh5bgaRYmgBtSer1bHsCN5AFD6CAuhJw5BE82PsI
         P6QFVBjvUtWozdU96794nAptwg2pkoupY12bzOUCK8HlbhhPkzbenrmHaqBz7lbmk4B9
         nlZhhmz952mssGHCDNfWDpfJ/budGnYvMb2Nh7lFpCkA49AKfrgVV0w20wJGFkfHFpKS
         UlMA==
X-Forwarded-Encrypted: i=1; AL+hErENtTz48UQ/k9YKcy0McWM5VoNaKdlqAYT5YGL+cMAVbwfhfJ1Z/YragPC8x7VC8dDvsE9/s0Q1GSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF21YgVhRv/5396XH6vAMrQqOyhFm/a1MUfzi4t7mjMOPS3YI/M
	l74E0KLVxmLWzLF7EvuTnIKF5uidfNhDPiBtuayxY9U1ZYWbGPiocqDm
X-Gm-Gg: AZFdTZdsvyQu4QigPW3qh8xSI9rnOugrc1vOhcoYOAKRy/lllglqiHjNziEBBGagTW1
	P8IAyUtfHpezwYBxYbW1MrtYg4w9w/q1EQPv28uPIMpfM2VuiE5A+qwmnTJKV5hR/H/S4M+uFNQ
	PxMFLDnVlaLhG8nFeS0cHAwnASeqI7gwtap+yb2XDa/SIKk3h4+5J7PSYNTjsgeYnEC33RYUlD5
	d+VLxUzIVzxLm8ngfnaWnFNlu69yreVETSAygx6D1qIpEYuGzbsJbCRY26ZeBCgnHR1LaBE32s+
	TnCfAC0TTJzx1TGoZ2zHz+J1zFLzH29CX6iDQ6UFX1QBViNNyPyqkc/j3IBjWvJ16zx5GpMCO7H
	78ZDxWFzEfF4W08NegiqO/+dEG2NV6g3VlC5EF5mcK0Wybcbi6+7nvxJzA1OsNqZ5BixSf3r7Be
	3fm/oZi3AH2Qposk/a8EN5/qgGgPWNT6JVEA4wFmHy4YtAnkl1EaCBQO6tgYs6MdaDvzK62xYZS
	Ra9s5m2g3zbUwR3J52lDlQ4vA71n+d5/kS2pJwuJMedVGcNIYbqJi7Tf5E/xSEggOLpDx1NBcDd
	GTtUKtXYVSXAFDY8nV6GYqhO/b/mYZlY+5SIwGGT5RM2CCP6Dm5pxhY4cg6NoC4sdWqzaaAghFU
	5o6DTV+H1skKE8X36vFtX6UPYZYcJPfnK5h1P2xcLv6TnzwV72L6cYfmyhvB5oKiJdQn8OwtQSH
	0VpUy9vEb91kw5PD+gnt/S3UsY0PF7316BChgsY9Ud6icTrdjMoAVV/wY9njPFolr4JhJK8p7bG
	gk=
X-Received: by 2002:a05:6830:230d:b0:823:38f9:ea5d with SMTP id 46e09a7af769-866196b9fdamr1106910a34.11.1797379430212;
        Tue, 15 Dec 2026 16:03:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:14 -0700
Subject: [PATCH v5 15/16] dmaengine: sun6i: report paused transfers and fix
 initial residue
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-15-71b695390a7b@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When the 8250 driver flushes RX DMA, it pauses the channel and checks
the transfer status before terminating it. Reporting DMA_IN_PROGRESS
causes the completion helper to ignore the partial buffer and leave
rx_running set, preventing the next receive from being submitted.

Report DMA_PAUSED for incomplete cookies on a paused virtual channel,
even if the caller does not request residue. Keep returning DMA_COMPLETE
for completed cookies.

The same helper subtracts the residue from the buffer length to decide
how many bytes to pass to the tty layer. Reporting DMA_PAUSED with zero
residue before the first link is fetched would therefore make an empty
buffer look full.

The current byte counter belongs to the fetched link. On an H616
channel enabled while paused, the link address still pointed to the
first link and the counter read zero. Use the full transfer length
while the first fetch is outstanding. A cyclic chain also points back
to its first link during the last period, so keep using the counter
there.

A submitted cookie can also be waiting for issue_pending(). In that
case vchan_find_desc() misses it because it only scans issued work.
Only read the hardware for the active cookie and check both queues
for the others. Accumulate the length when building the chain so
neither case needs a walk over all its links under the lock.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 44 +++++++++++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 97697f9e613d..0f71bba0cc4a 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -191,6 +191,7 @@ struct sun6i_desc {
 	struct virt_dma_desc	vd;
 	dma_addr_t		p_lli;
 	struct sun6i_dma_lli	*v_lli;
+	size_t			len;
 	bool			cyclic;
 };
 
@@ -400,6 +401,10 @@ static size_t sun6i_get_chan_size(struct sun6i_pchan *pchan)
 		bytes = readl(pchan->base + DMA_CHAN_CUR_CNT);
 	} while (pos != readl(pchan->base + DMA_CHAN_LLI_ADDR));
 
+	/* Only a cyclic chain can point back to the first LLI after fetch. */
+	if (!txd->cyclic && pos == txd->p_lli)
+		return txd->len;
+
 	if (pos == LLI_LAST_ITEM)
 		return bytes;
 
@@ -419,9 +424,10 @@ static void *sun6i_dma_lli_add(struct sun6i_dma_lli *prev,
 			       dma_addr_t next_phy,
 			       struct sun6i_desc *txd)
 {
-	if ((!prev && !txd) || !next)
+	if (!txd || !next)
 		return NULL;
 
+	txd->len += next->len;
 	if (!prev) {
 		txd->p_lli = next_phy;
 		txd->v_lli = next;
@@ -1053,6 +1059,21 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
+static size_t sun6i_dma_queued_bytes(struct virt_dma_chan *vc, dma_cookie_t cookie)
+{
+	struct virt_dma_desc *vd;
+
+	vd = vchan_find_desc(vc, cookie);
+	if (vd)
+		return to_sun6i_desc(&vd->tx)->len;
+
+	list_for_each_entry(vd, &vc->desc_submitted, node)
+		if (vd->tx.cookie == cookie)
+			return to_sun6i_desc(&vd->tx)->len;
+
+	return 0;
+}
+
 static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
@@ -1060,30 +1081,23 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
-	struct sun6i_dma_lli *lli;
-	struct virt_dma_desc *vd;
 	enum dma_status ret;
 	unsigned long flags;
-	size_t bytes = 0;
+	size_t bytes;
 
 	spin_lock_irqsave(&sdev->lock, flags);
 	spin_lock(&vchan->vc.lock);
 	ret = dma_cookie_status(chan, cookie, state);
+	if (ret == DMA_IN_PROGRESS && vchan->paused)
+		ret = DMA_PAUSED;
 	if (ret == DMA_COMPLETE || !state)
 		goto out;
-	pchan = vchan->phy;
 
-	vd = vchan_find_desc(&vchan->vc, cookie);
-
-	if (vd) {
-		struct sun6i_desc *txd = to_sun6i_desc(&vd->tx);
-		for (lli = txd->v_lli; lli != NULL; lli = lli->v_lli_next)
-			bytes += lli->len;
-	} else if (!pchan || !pchan->desc) {
-		bytes = 0;
-	} else {
+	pchan = vchan->phy;
+	if (pchan && pchan->desc && pchan->desc->vd.tx.cookie == cookie)
 		bytes = sun6i_get_chan_size(pchan);
-	}
+	else
+		bytes = sun6i_dma_queued_bytes(&vchan->vc, cookie);
 
 	dma_set_residue(state, bytes);
 out:

-- 
2.53.0

