Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665004;
	b=ffIkOMWAE1kxHKSobvaANsoOHu2a7ntSHEqkOZFAt9zmjAJPP+hUsyyOaF+77MI+Cieg
	 uZG79RuR9LjQztRhc47AaEb83pmRuJEPp1V713DaItZr8ZmU2QgGOIm8QVELNQjRK9G1v
	 msXH9lgBJVx6enj42ziIG14ZlsCS/M/LAUcZIOwmM6TlHefCV6V2RlCcEq9Tbj2VlMV/L
	 d9FbVT/jWRSTsbErgmxqLMlbFdv2oZeDC6BIkiqzRB7qA6BU8VfKTuumx0TfNXrSKnwSl
	 JimJOt6bygSjR64OsHH/4CHF/tiCuwrE6FNvE2txPtcL4oyuH8308LwEak6Am9c6ewA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
	b=wxXnxllFtwgeT05UtpqdQxmZ8NvHQW4FNskhT2lGiA8u1F0bO7Z519c+dTtctKnoU5Gt
	 2o3k0rcc3j8Scb+YS6dF5Qq+xE2n62ZM8p3zvBD5ORDbAZLer1oJCA7LtZzLmMf0umRi3
	 WmchMDsYeNsv90mmtLC5mr+Yo/IHdDOwn/0a4F/8VuA/EMTWWuUtuHQ9GFVBNCsObAHWY
	 zQyzPHQ1XPQ1uWDlrJyuJ+hoohvp2HsWmSbwB8UeQizZ6lYsFnBox3AfRtf0VNl4AE7Qn
	 3ljJc7vkF2f2FpAoVlHdHCYpdNj/i5xszEqZFkJ7F16Z2mMO7duKe3sN/48XyxeuCSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ja3i9fhE;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7DE606A686
	for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 07:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7DE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ja3i9fhE
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86579a5c818so1636034a34.2
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 23:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665001; x=1798269801; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=ja3i9fhEi73hNx2pmHWWh1MoLlxWzeNF2CET0fkCacHIiIY6+cdYuPgX/67JvmwefM
         JvD8Sz5H9SjTDlxz56bj/CwrGfDb/48wz7U8TLmipaJ0+BnB1v4IdsST8/FvxbC9Zn4Y
         4t6lW0MGAMoEGSh844Dz/RsIaEhQXNpXRSQo7hgkzZ5aB2FPYvBf0NSFVZKChTnU8Lig
         M1LYLxCHJ9xFkv6FPUEFQVJkVxMk3XXBkKPL0f8z4ty36ReH2+ZBGgDF0eHM/y8sKbR5
         XejHqSrA1dZjEFUzI/YFVDukQ7XkVMQXrJQQWPCMQt0wW+XSf5sq+jb/oN9zzHT4ajmo
         QsDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665001; x=1798269801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=tOWPqYc24bDLZbYUwXL+KiceYCUJI0IK7abWJYWeuxO0cQPu4Vqms2Cm2h9amaqOuq
         gBhMO8Go5QAEjGvskH9FlyUrPtRVynu1RFrVm6R4dnWvnZJMJS8fmpkTZFpWIRiBP2u4
         U5QuVGuvxkiiENAIHNEv7uIel1aZTG9/jiT1oEY5fSMYsgJNS2ZcrGwAk6BkZ7QbVRD5
         J3XLL4Kps3iwEl7DW6ZNZQBwqVvemms4HxDRveT4+WU5xM0kCEg8LAZ2l1y3+IQB0Qrg
         oYdUtoihd9mg5INmkbr4dRCFwwDxOStsa4PCTcy928AMVfoeNDnFfAlCQqvHJjnFBXbN
         YUvA==
X-Gm-Message-State: AB4q+uE/2rfSZ+8LnzOIwXYVvaPsBKulV07E0iqW/yWgjDpQbTCRz79C
	276XtiDInX8Sw/+JU7bLukczDJ2Dq1xuzC/DEEPiKGAiA0O6s8d8LWfE
X-Gm-Gg: AZFdTZdrbIcOT4cDfHzcdlkyAllPMNFBZhTJX7B0WWTRk5Z+ZHzR7LEC7WVmWcx9x6I
	yJCwa+13ANn1RwuQJWOEflGDPDRg1PbZJYyPKaLxjO1/BDkq0wvzwC6w2imTRv9DDRY3Py4DQCU
	S2ehK4bf8SLSJJwJIhsY2ti2O8POIDPCOc1Vk2r2H103rJU7BFuaSxrfgfJIqWJ9i+gVSC2zIn4
	1d2mStBMgXmHBdR27Ei40NBvTBPQzouV0H6Bq6vg4/XnlAZOtps/QESitVcpqPiU4N4guYDJvw9
	Me2IG4H6qtCjQQ3NmxoUKl6DbgaLDDCI2ypRUwLofg6HJfH/FDlQS7eVE3GPix4VNV/grqbHXqe
	hJG0/hnfV64HCCnDLC7jjzmG3qeZU+oLzjIMkps8LYSI6eMGfI7DcHhwa5KhsuJkRxgQDTo7MkX
	Lf0L7TTVsPU3L4Bm0lbhvfD/8KTYVwLDh3Rxm+kjb81+R0z6Vi7FfihKV6D7LD1sun99E0ff/ia
	Bjz3dOhG6Ukquf0/fo4A55h/6fuv16chkhserr5yaAHLhUb7eEDEi7/P0M9fZPIhVL+7OFVbmeq
	MAT8y01XNlHbKMlcukvVjFIJnbQoMGEsZza1EllN8b6QJD2O6KoP3v4AXJDqiLOZaDIUeScSbYJ
	5eh234Ff1vQqcwBC1PBLisMDLwqqBGapHVfnjmTJMBFWKcTP8TFBXjs1a1dORKnnDV43ruB2GGX
	PbdGEmY+xewOJ/GeNl3wTCVEnpg+1qYJZtufq0zhSP25ebfewEkMzz8EWKlVtg5r4Kjgu1bBHdP
	+g=
X-Received: by 2002:a05:6830:43a6:b0:864:acf6:4aa9 with SMTP id 46e09a7af769-8664e5c0030mr367913a34.5.1797665001597;
        Fri, 18 Dec 2026 23:23:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:09 -0700
Subject: [PATCH v5 4/8] dmaengine: sun4i: cache cyclic residue outside the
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-4-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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

