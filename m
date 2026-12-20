Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730033;
	b=XJ/HALuKhww6Ik63oc8MbE2pEWffdLBE0Or8GCQtk/Vu+m1DRo5xXYWyCXaCUwkSO0FN
	 sFMot+ai0qmw99YXbJYRW8JaFaHntntssFBQ/EVtQGT9+LGaQMyaf3HmZkM71oNll3iAz
	 JvHYaC6gwffk06BdI76ay/ovDZJdZ+5VRGQd3qGVtuamOMm8WMG6FZiU+2/X/DgNkA6xm
	 uU5GLPTYgCf1OwuWutJK9/YAOB1Up2N6pOIeT7ZpKmum1MT2YPszaz5IUMW6RyLxoQn+j
	 h71UeEk9h3TtDKQiwsNcumCvXHx0VVSTOtCa4XmKWw/l+sLtkp1TwcXXcj77KuA16vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=h54rcNttePJQnd7xvHSwA1ga++PIMF5FQSCqjOL3/rA=;
	b=oDuiW8dpXAnt53aM2TnYxdBCofxFyLXrwZNhaYiObiaXoTVLpepWjc0hxgOCyrNeMMpd
	 fiP2B258HCyTbKPC7I/E6s0mf2hssBedFZB0G4wYA5vyrFYcUUC90Ba6hnkZTDIW0XnuE
	 y0hWNOABsARzZlCDIshntloPfeIT5bl7wCfESHrCg93ZFZy0oChUhXahDpPgMleTvyqQL
	 Lf/gdPzMx9VZIb4dML2ci61ZwTLsveAkikYYGPWRxN+OkVp1bdpbYMGYajF0O5KWKoqfS
	 Gns5Pr97FfMW1yZoqe1O69PzoVdiqWmlNKX59EU9IkFya3sxlDsXjdrT8fBdcBKbSlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Bdb/eydX";
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4E560A2601
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC4E560A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bdb/eydX
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71dfc4c7511so1619604eaf.0
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730031; x=1798334831; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h54rcNttePJQnd7xvHSwA1ga++PIMF5FQSCqjOL3/rA=;
        b=Bdb/eydXFLuc7cELAtITWENIJvFu4bNZ5IJlexH4uakNsSUvVTMThS4725QvmK2WM1
         P20AIGh9iIXEEV0J0pK18CN0fn1s4NMljRyKoZQGEk8DBBfvCOoWrjBbNE198ydUkl8/
         p0jdohusqCGyjf4CESJhaQQHbkSFZ3h2F4ZOJE6V+KSPjjrVvCwPfBrDU2mujZ0xCRBw
         y3+3bWK0n+JtIa/5A6A0CyOOkaw+VyV4f2MewpNqLUTNkKqPOu/R6kZnlINt7IOMzB3J
         P8y1F4QYXZxaZtC6kOjReYvfHIXME0wdqCr55gcsxXFN2ypn0m4pV4esiEGvFOZ0BV2v
         j85A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730031; x=1798334831;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h54rcNttePJQnd7xvHSwA1ga++PIMF5FQSCqjOL3/rA=;
        b=fpLsHLOyQH7mg8Sv4eWCL/CVYFHFvgZiaRE5BWuEaqs/s4baXgbCEX9crpndANAC6N
         lXyBlukYYTJy8YHDZn98hd0Z6vIXJxhvFDlcbo2lu5jLUFxZ4q6iZ3lotvAbEXjuqeTb
         MioOu/qyv0C/PurkxElSJkDKvD2ZFSz8yDHman2CF+1zV9GqrsnlL6x4Ib6gTJf7I2ZH
         TlwjJLz3yKwzRX9m1CGkSdy/PBvCZxqxj6IaN4iw8bGTb3e6Du0qtdSGjV6kX10FW4Ak
         0pcK75iXUrVdjsj9VKpe1VQR5Y5QJcpHB/J8IjgrhgzZDxiba7s6DBRXGfc/WUnstOnh
         0d0A==
X-Forwarded-Encrypted: i=1; AL+hErGCOvgSX5dLsP/y8/3j3QnC6FKubL6k4t1VtQXQAx1OvOiKQp95iUz0SKAjCWo9GO8EvAU9c10qrcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+NDNjNTfQMS00F6bXtJiPArVcGgeDy51yY5dPDh2cVf+T9fT6
	ySOhgYkkZ8L0gjbgwU6GVh/zibozE/HCzbLed6+DsVKh/rvRa+OtPEtP
X-Gm-Gg: AZFdTZdnx/194oIHy1nBgAt5RFNmK6vBDxW/SFgOI8hj7yKnsCc9yHjj7o6InWiKWmQ
	h8GjFmaf3aemDbHR8et/bjBzVcuKIZuCv03AsJru3Lyshq0y7SXwtbyHHG9jhuflK7wHjJ1OR8/
	C2w9aaVe9l2GOxNGoNCfzsiL9W56ziOvSDY/53R78qKNMKoo9d64fd+Furf3/T+K28mUG3rMhEZ
	v91JBSlOpzHcaYo446y/8DECjWjmngYyPysLlLg9xhxr2N6uA4KLqvgXX98NaVFmosPGrDXORt0
	HehCHZlK/on1n6HkmBVkqHCSiUmEq5PbjQ1mvuhKCqp8rdOOCGQ9aefz8G8BEkwlaCMd/4VraX6
	Ijnkec2nqfAUa7P/ECFS9roXEEiv0v8M7vfKDYLLZEtaFRlKSwrIRdHOCdah0dqVdEwQ2qyqRef
	HeuC1vr4Htj7oVtGxXNI53X9aaAixTAwKTq9Vq5hsLW/eA+IvsnK0EqTXYznRd5RmDo45RxSkiQ
	oy9d5fl27jVyMpgb0ReFkDZmhx7j43AKzFslGN18UQcxk8RPsVzO6lfV8v5FYyeIlRx9+S9TdRS
	BOv5KYWmKNR5Nu7p/UKotpeasT7vJmv7gPG6yJ/Qx6jDHJxGNpWbwTDaAQahLmM+eYWARifWijp
	FqyO0l7UJU6mtlw7p7Pi0bz/qZArlBmQHRw2tzyOE0qKa6FSvVKVJTSOxtNTZD5KxUWtxpU2T5X
	YYDrkH+gyXfqLw3I+0hjrHX+U4RS16DU9QgUABM/bPH/EQ9exAVCKyRVL0UZAPpmvWAYiHmxE0m
	IoSBtMDAyFOQu62SOYPsGioV/o=
X-Received: by 2002:a05:6820:a06:b0:731:b8e7:7d12 with SMTP id 006d021491bc7-731b8e77f4dmr538866eaf.27.1797730031596;
        Sat, 19 Dec 2026 17:27:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:24 -0700
Subject: [PATCH v6 15/16] dmaengine: sun6i: report paused transfers and fix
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-15-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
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
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 44 +++++++++++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 19b0a4f5632b..71761f549de2 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -191,6 +191,7 @@ struct sun6i_desc {
 	struct virt_dma_desc	vd;
 	dma_addr_t		p_lli;
 	struct sun6i_dma_lli	*v_lli;
+	size_t			len;
 	bool			cyclic;
 };
 
@@ -406,6 +407,10 @@ static size_t sun6i_get_chan_size(struct sun6i_pchan *pchan)
 		bytes = readl(pchan->base + DMA_CHAN_CUR_CNT);
 	} while (pos != readl(pchan->base + DMA_CHAN_LLI_ADDR));
 
+	/* Only a cyclic chain can point back to the first LLI after fetch. */
+	if (!txd->cyclic && pos == txd->p_lli)
+		return txd->len;
+
 	if (pos == LLI_LAST_ITEM)
 		return bytes;
 
@@ -425,9 +430,10 @@ static void *sun6i_dma_lli_add(struct sun6i_dma_lli *prev,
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
@@ -1069,6 +1075,21 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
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
@@ -1076,30 +1097,23 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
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

