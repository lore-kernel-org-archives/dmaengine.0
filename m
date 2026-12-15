Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375356;
	b=Rq0DCOphA74S3T6qgvMJj7b2EH628rxPd2vFYVsFgcl64jOs4oIC/mHDv9C/36+AFtfA
	 cFHZF3B5p99sCXP3XhLshIPQtthhYhWaHY9/VpfSl/M2C8YBhFGAhJNaRLrrNwfpwtD2N
	 HSCAXyxDV3wk1CSG8+8c/Ekm+4Ka3Ly2LeuQU8w049rboMMQaNbWgBbuwtuKoysl+F1Zi
	 ZIXLLB9CFyYu/pixY83a+lIdDCUVz2fgz1JMmUj8Ymk4mxcAI8+iyvXzS1ZdEHl44Rgga
	 0cLp8ETuaQkIlI6D0Amh7rEg1BYJC13YwuVbXt/ggDE72DqD3Lmgq2TzOXjAnpTNAbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
	b=jW8vcpZuuQVISArFpuqMJHKjlMSEFi3ryeA77u9onDJ41zMI1zmw5zm2zOD088+CfmdG
	 MfHdCAUhwCsylFAc5Rt1NHKNWF2RvRccpxXeSgxfhlpJnCqvWLjf115Yj904g5wlCeDE6
	 KUkFGqR0X5JcJGZeLgb5/KbMEpxKakYHAr7i7ys/3+n/WwkN0zk/ig9Wvv4w+myzhHY3m
	 sDGH1sliH0RtHAohXnO4pa02gDNz2im+H0TkKwHnsUfk8WchSQBy1k0O8hCAn7b95Ic14
	 HtTOITZ2ag626wm7owCxFyj2yGOtoRQy/DgX7OqW4K0aPbdJyR/D6P3tt+SKo6Ly7Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIlfUQV7;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4CA606A68F
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 22:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD4CA606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIlfUQV7
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so860849b6e.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 14:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375355; x=1797980155; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=QIlfUQV7lNbMNDPBep6FsbrHrj+nQ29apFZx4rVwWn1YpxtWLDtjvbUasueihRcRs+
         TJraI7C9pF2Fu66HcwjDcd2sQRXGtHuvE8Mzaaohe0WyDOnQSYkE6zSX51sA7FA4QBHq
         ICRk+DySG37GCvVJf8iHtZNEV5xG5Y7h6yaLjWkA3q/nQnGRji/L6IYA/nmF0fNMjLjP
         vrocr308NDDC2C3ZKt5S83EbBhJ7xyFegdYR7AKvltbYzuKHALUfVItwoOCXW802LCfY
         N40+zKhj9l6YG0EHRzY1gdZvu7cYia7BxKd5FucCRAt/cSDf78BBQyEhi5absehFihBt
         D0zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375355; x=1797980155;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=JFav7nYWJfFkw0kee4N5siDRWZZWYzE3miuAre/frFKjWRt56vousyph8Kbpm+XWuK
         86mb+ZqusqzKqxiX7BEo+vHUmAOD3Q+iJ+GEIUiQlXUn0VEzsPjfz5Xi26U4uhWMd2Pk
         xhjM+IX/uWIv/lvFVUgFC6lPHFRN7pOl4oAlUI1NFiwAfcvKe1miypXgAsK9D4bHLiSq
         fCyg2F38RC1l2TxLWQphIi5PhFe0T4s9VJX93q8jIUWZAjeNx1c/p/0LNH/B0OrwwnO3
         vXlzlZSv7wgEnITihO6otLR53/MRKT31GW6PeBkluqy0YVXdZgTEi4VWpHIoB8oq8aa5
         MGgQ==
X-Gm-Message-State: AB4q+uFrYCVXN++JYFDvpqdrRMvgMJT7Wc/Od06toKMe65X7f4BYB1Zh
	UqOmjMeUaA9d7fHhBz5NXdomsbLn+VCPgStzZD6kb5OYGdVLmTyVuAil
X-Gm-Gg: AZFdTZesT/Qy2ntu32+viYf/sURxPuMwATsTfA9B2X5ti0XIOHySrBwFpA4e4HbKldR
	V8zL4K/dZCnQOsqktgTpmQqx7F5M3291IDHsZY0qgHmdMlhQT/NUKdoi+grEO78UxjGRkyhZgS2
	LUj0tufz2jk+ar5vrKRPOxdtktuSQzeyKfFqkbKSkVhc8ItiNaHek20yFR6SNSkkckpuZxcJroE
	hHwYXqRWTsDVp0HErcJ1BbJny873mLfBp/4gTRhZ0Ii6olkSHLiTEDcPLi+RC+Swzvi3lc8dT2N
	BSH8c7T6Blg9muRRZBOXENtf7R1yKz3a9f38L91BGXr8/0j4yzhWweh3HGScCro+gUmhUFTf1C9
	S+V7wmYMX0Po/buf+jzBMmxjh8lHerC6IIPucYYLP8BuUsS9IQ7uwvyVDncbL6aJMjwHo8DQ/oo
	sj5aHOHKTAHXCBdfylHAu3Tz6UADk4+qC3wLdRo/rJucD4NIfur+cMzHrDCDJ88+AUO8c19nsJS
	+ztFiIKDe2hW72Kl94vVqWRxfkMhjHV0/HqxqUToKAMB1MTRM74KI/F+YxTs4Tc5H34+0z19Zx+
	h1XiejyB99WNUfEyN8eu9GN/DdPDlyTxbMZPMVTpW3OFlQL9lvRd2h24OTx2W/qf1CMRnuFLh4b
	yB4CGRb0HhAfPuxcsMAag0dZty24ak9iRfbs3dUW6sKj1lF2iAGC8Euo51YROKTmPniW9cvz2cS
	ECMoMY2glDtiGDvYm/UVSPQhFCO1ayLvfrEoC/3fBlMfEdxX/+0W1bHj/2Oksnxd7jgNxMVQnOj
	u9nlw==
X-Received: by 2002:a05:6808:1984:b0:571:dd6a:378f with SMTP id 5614622812f47-581f22887eemr1110881b6e.62.1797375354643;
        Tue, 15 Dec 2026 14:55:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:43 -0700
Subject: [PATCH v4 4/8] dmaengine: sun4i: cache cyclic residue outside the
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-4-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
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

