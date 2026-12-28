Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491691;
	b=YW8rnl8wnmfAu75To1dcsb6SLsxJ/h68MFzLVoFojSc+neFL9qyu4pIDgCFAebBgvhdp
	 Csc+5O6SgJPfLmBiQzO12r58aFgtgzIpX44qAIhjVcyg+QEI0rklRyHF5qbafQk/xPfjT
	 g1GEA/sqi7Caq/DiMX6wyMGav+1Mk1sWiUk4Rz5/Y3bdg2xKm9qTrLT1Jgw/M8Tt7lSE8
	 b/DMl5dzhEZ3W63k1qumgYF1+RR1nmX/Zdv5JQ+kq613gJdr36eF6zUb+H5gggOmyyrp+
	 hh8DfHu1DkilAFpyoQiKeJH8iuT52qOJCmheiUdFy3VpItSWYekuL/SNBWf4mPdwVqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
	b=Hpcrm8mehgkc/+i+dPj+JHY10PSSADgWVcH2YA8+2s+Gu4KdheUQAIB5Tgun/iwQNguD
	 nXda+W0JQcqFm/fjV28feku0ASllzcdOI9OGC7Tc6PUukYTn20JduTwjrVlPwHiNu6mJb
	 b8Ey8CSE0l8qgzpTqtOuEP0bMbMH5ytvEcLViTAOR/7j/IP/wI55eFy84dMyMjx4JHyGP
	 fReiY+3N71eoIYquGupVyh5UM+sykjxrz0N19quxvrAnXVgv/XgpXzYLlxBT0kKqHQKz+
	 DNWIzs4+n5Ceyj/d5Ed+u6W67GrrVjD4zRD0Ee7YWUl9yN8CmeKegHZCwJL25JOaT+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BKd27V//";
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA6A606A68F
	for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 21:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA6A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKd27V//
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71d6627acb3so3329417eaf.0
        for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 13:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491690; x=1799096490; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=BKd27V//7PqEGKt0MewJ+GjUM9J2lKR5JGa/H4rgvDoRgLa/1koKilYANxv+Yw52/1
         2XQrhR1GZrh6hSoi5gABFVfusEKp9I68e4xEQRPl70v+ir6eAZ3OG5Jp3QFopcDfTzQY
         5q/2z3HrB07gtbt7jpLPGNCXbE7+kMcKsm+bKs3z1VlhkNoUvVAd99/G+HngQN2IG7T2
         WCDUqEnS92uq8pvRwCw4e0+GBAWzT1OpFWXvvlVYqxJdWACWQYTy7vdEIlS67fJewDNy
         Dou3KG2ymseG2dHcXEVhaHIpexqXvMxSPI5Y6nEKMpdzQL4myxU3kkeBVN6YYGr9HE0Z
         dI3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491690; x=1799096490;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=A2LVwnsIRmnOdTRrhSAKySfYiJVG9K4VRjVAQQdXana4HRedpgwb319RVcPuZEAv2g
         Td+xgg+Ish8/F5nFE3y+KboIKxPAO9X71m4WtvG5o67afgQ1CPnZ2Bar5ePFIUvpU3z/
         As+74RG4ZUWdacgjVtPgv0utlLOLTd6T234DF52+2xcSAMkdKykaIC/3OA25oLNMEq7r
         u2bMI/3X0hXF+3cAldgkMZ/uZhhIL5AclAm4hWApQpE/333gthEJB0PFlgIWl1f3qCsX
         mTNH/9eJ5vNGpCBpblw6dSVLDsC/iwBTkitfceLt3pYTvfpVrQ+oTyW6Zrkv81imJ38x
         QxGQ==
X-Gm-Message-State: AB4q+uFRcGeSAmfvq8jyn+8ppRayhviZ1RaFyNeabInM15C7qOHSlbuJ
	PnvnUFvGrnLFolZzH8PGlXHfe15ME/ldIuuZIDGlAOoYmFrzR2+EP+vB
X-Gm-Gg: AZFdTZfYyACwidYkANM7ZIXXZ3s94lFN2cUKO5R0yPPkMzeHI5Vrn4eqUbZ9CNfKLGO
	fNXGCTKHQ99cAMyZkqraPJ2+nQoGVYpxBnE6sIok4fLtHq+K/cNMlo6DwqHI/D+MvPOL47bns5q
	qylVZ7kIERIo3lJW5zqXo/9acz0gLzr4QKFERQdLQmsw3FAaSBwm2PSNuJYTLx38N9C7ko8EsDq
	Eacn1dk+sKPqfLxo020QUrjNMkldMYdYJSs5rl09QflWkxVpsh0w5Lk48vuK4sbpWCBiokm+XQQ
	EyKmxy/EwVZB8Q7z9E2kRsBdUfkVI7JK3a504JNjQ2RSKDpxp5/MK37dQERZmDm0J55iOciGp0u
	ffhF5BVNAhFsqmj4xLUhQLYbt7D3EMmqnMqV9P/whuhWIu7QvswHChRaby+4FgSzelPHCLZBqoJ
	UMjwnp/ZMibL8G8HX2+XYDo6CwJABsCEsLzbZlKG7fxkp3R2xSALT/uhW0dkIpoAjk6l0ui8jMZ
	PLkkOplasmdKqR8haTpa/+1nMsqPcHDyj5Ylzg+DTbOPImG0BqUCE1E7Hu5YbtDSt4Hf1grWcuv
	NcEx6fToKuk7zRJ7S0QHtHL9dMhKmjFO9XwU/pSbhPF2pJfu8ZzNJ+aIk4cLYeZDtWJ6DmmAtbW
	K6Ab1PdDr3GIBnVBeZIcqiZEGS/tK+5RY2r7aTOOXF68nEJ4hdshX6L/4bxIuBfH/uVMJiCiUFl
	20ZuNOF/fdTRDq44ZYMEv664cDv6DFM38aPT0fFGJy1OqDYT4X9UQrqk3eVyNws/YxZYH0jfEya
	2dS
X-Received: by 2002:a05:6820:f04:b0:71a:e389:925d with SMTP id 006d021491bc7-73ac7e903dcmr15722003eaf.74.1798491690157;
        Mon, 28 Dec 2026 13:01:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:00 -0700
Subject: [PATCH v6 4/8] dmaengine: sun4i: cache cyclic residue outside the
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-4-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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

