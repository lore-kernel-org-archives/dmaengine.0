Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733564;
	b=vxk0zK4EdZ5O5jf8ALPV/mC4+4SzhCiW7bOnK+DHPJ98KpdnYlzbtmaY5Hdi+aD31JRY
	 z8MeWIheVTeoKfCOvkgyRpwSipJtErZSCSwIr3tLxR2esUZAwiP0npwp0a+Bn4K2PNnmA
	 5muS0yEMKHQ3j4Sy1rhwxZMoah5Yu+Oy5zLifk+8T3BEEWt+tYwVK/AVTCTE5Jr66Ls+g
	 +9DadXFoqIHpw/gfZLHu+g2G+7fbogFLud/YM+jYIsm9J7Ce3y36rhPYbtckvNAccfZW1
	 UKH/gjyw1iFXzvGu9Hab5e4iKHAqkdsS9DW/dwtxOhEergAqoeith6XI3P1uWwz+4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
	b=lzPh9SZKz1GlqeW3lbl0AvXMQGzBaD5DqglYqBtnhP7BjAoVicbnqFIQSIxRGgzLawmP
	 ERVt9MiqnFvcO3ICRZTDvFcOtQbEtwD7wYQDKgeODCVK1vPMeXw4CTU/hpJkrdVg42Fwv
	 xTXg+Wz7nAj5z8wOGUoY080vH9BeT8lAFnQCxOtIPonhhUasapRkFeKIjP3fN4sLsStpr
	 /2TSElgIROJqokdcHaw2oTLL1pDJT8pc3U4iNSO4SjIlzeSlAIMSYOhSNNs8Fnjmqo756
	 wud/cyL/hkygPxlsfDfWpTvDM4Zh13SqIqx+0hcRNDoMGi6GDe0pluUr+JwObxkVzxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAgBGYIs;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D40606A6AA
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 16:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D40606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAgBGYIs
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8688eee9e57so335082a34.3
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 08:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733563; x=1799338363; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=zAgBGYIsruWCjSu0Vn+w2TKf5LDYwXaEl4RydsznDjRv7w/qs02wHwW9H1M2Szqn2/
         5K2PRXEXZYWOs0/73jm0mn3jo7A+tfgbR5uVUJ+xFilN+mLgAWjqLAd977X//D00PNlI
         JmIF39sMgxSbzLdATUU/33tTSIfdeygY77yYhyySJji7IbHN52vZu+TtJvaas96cIChR
         tEBBb1zD+aYWRVve/L4KIkjFxj6j9DpMwy5C2fe8t0x+WyP8irT7YDsjovt6K1hAmjhK
         dUnAa0ofbfLyGv1wSYM3wYN2kTd7OKZjXbDJeP0kYOuEin54XZp/aTPrxFCtuHHU+Krc
         7BEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733563; x=1799338363;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=IsIo2PmzWn9y2oCzHxnwqIr3546IiBUQmPpGPtaE3YJSQxkzwCmhDye7oqvKkBK7nj
         86AFM7P9QWZDewNfNUdNEvq8MFlfYkW7CheAHJxkDptPVZPIq1CilEKVZTwXMKSKVGI4
         IEd4zAV8BsiNleR4Mpce8uYCHMMj/H5fjpXP7y8bFqI1U/vFigcAcVpNuHRRKnGqOsdL
         DATKgU8cEftdvLkOZjTVJvECkS04katMKzcJJdI20PXhHsCWwxh39J8PWI4dvc8d5DlF
         sI9mirVEG7PFD5eDyDU5a+hqSSpGmdY4yF5GcebiIW6+cuLzewGmVZnv2MogDsaklCaU
         Y/oA==
X-Gm-Message-State: AB4q+uHehqv7EyB/31p72AhBWRcI3XvBKOxIGysVnErcvsT7CfRUMWiI
	SQXP4iP22r40L+0awJ14k8IYunHX68HIQq53aiYc6MkYZ4Bs4ONnsDiE
X-Gm-Gg: AZFdTZfd26WiiUt1HvQZf5QwIg+SJM0P/VGevSQpo2ej8SK1aqF7NivdxNjjBEQ7p95
	A6F4lzUGBdD6NqDGgepS45RprtghBstJObz6OyA4YsRpuPSVYmFYy8BPql0yej6MOBRUInWSYwN
	q8sSW8e46PfCOGxMSAtBKEiQLHXtofUmrBA0fqPozuJSw+HaQbs0x5iuKVWPFCuEm+B5G8MAB2T
	HgS2soUZ46Eta89LWDhwpVje7bu36DV0aaflyuHSC2XZIVM7v/DyC5pCdT/sHvV1e1YR+Y/xV+1
	ujz0RX+gmiPklT3EC+szkzLVz/BLiyjn2Jxba03F1gbnz6ljvytNIaituxVCmC703GDHE23VY8U
	vU3vC7qDVJELel0+dFJ9iUnQ5CU2PgYytRgIRitO602IjsmqPPCzYi/ICgR3UdQLCPwH6FTrPtv
	DOIxgC4JA/Oe6qxbzbwX/epR5XNQvi8hxaPp2IPrEsSXsKOGtr3rp4jh+KKWQONo/FTQm6Re2aY
	tzmw17/E37jI66RTpcCnsNzlkr9ZuUj4h2Yhr/dzMmOIKY7cdpsPcBrm9y0Q5sq2xUD0C1nMifF
	ExdI90Dy0sNM6d2ovo7Ec+zY51ADma3Zp46kreJDym/+9U5Z4Uj5I+2Gpv0DgxIqkFF7UbWhT1v
	QAXqyaEUFKdMFrICFzG6G0sRMBvU47O4108QF9J4Bxkzw+Xd/GMJTGpg0Nrbe6X6wjottXaJlCv
	Jwbd5ZDu+vZETTT67T2iLzvMRk1ir8rBdn6cj6Z8hcz2F6W6pu6mJqbx7GKuYyZdSGGbncjHA88
	BQkNXKglaheM6nR61kgtkWq1Z0=
X-Received: by 2002:a05:6830:2706:b0:862:c089:d895 with SMTP id 46e09a7af769-86683d73d24mr26787951a34.0.1798733562890;
        Thu, 31 Dec 2026 08:12:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:33 -0700
Subject: [PATCH v7 4/8] dmaengine: sun4i: cache cyclic residue outside the
 channel lock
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-4-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When an audio client queries the position of a cyclic transfer,
tx_status() walks the remaining promises under the virtual channel
lock. The end-transfer interrupt handler needs the same lock to
program the next transfer, so a longer list can delay the restart.
The next patch extends this locking to half-transfer interrupts.

Cache the number of bytes from the start of each promise to the end
of the buffer when preparing the cyclic descriptor. In tx_status(),
use the first remaining promise's cached count, substituting the
hardware byte count for its full length only if it is active. This
avoids the list walk and accounts for a short final promise.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 94f17ad15ba6..390d9943434c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -206,6 +206,8 @@ struct sun4i_dma_promise {
 	dma_addr_t			src;
 	dma_addr_t			dst;
 	size_t				len;
+	/* Bytes from the start of this promise to the end of the buffer. */
+	size_t				cyclic_residue;
 	struct list_head		list;
 };
 
@@ -860,6 +862,7 @@ sun4i_dma_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t buf, size_t len,
 			return NULL;
 		}
 		promise->cfg |= endpoints;
+		promise->cyclic_residue = len - offset;
 
 		/* Then add it to the contract */
 		list_add_tail(&promise->list, &contract->demands);
@@ -1049,7 +1052,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
 	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
-	struct sun4i_dma_promise *promise;
+	struct sun4i_dma_promise *first, *promise;
 	struct virt_dma_desc *vd;
 	unsigned long flags;
 	enum dma_status ret;
@@ -1065,19 +1068,22 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 		goto exit;
 	contract = to_sun4i_dma_contract(vd);
 
-	list_for_each_entry(promise, &contract->demands, list)
-		bytes += promise->len;
+	first = list_first_entry_or_null(&contract->demands,
+					 struct sun4i_dma_promise, list);
+	if (!first)
+		goto exit;
 
-	/*
-	 * The hardware is configured to return the remaining byte
-	 * quantity. If possible, replace the first listed element's
-	 * full size with the actual remaining amount
-	 */
-	promise = list_first_entry_or_null(&contract->demands,
-					   struct sun4i_dma_promise, list);
+	if (contract->is_cyclic) {
+		bytes = first->cyclic_residue;
+	} else {
+		list_for_each_entry(promise, &contract->demands, list)
+			bytes += promise->len;
+	}
+
+	/* The hardware byte count belongs only to the active promise. */
 	pchan = vchan->pchan;
-	if (promise && pchan && promise == vchan->processing) {
-		bytes -= promise->len;
+	if (pchan && first == vchan->processing) {
+		bytes -= first->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);
 		else

-- 
2.53.0

