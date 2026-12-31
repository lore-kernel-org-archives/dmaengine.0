Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733563;
	b=XDaP6XqpdbHELTj1oIkhy35wdVw3Cy0v9vFp7+6kPm3llq2phdMPu7ujItH/YWAJZ37T
	 tDpmI4A4yUf/KAncWV2Xk1TU0WBl3qG9r2+V2EbHu7270ucFOHclpAu+y/9PWGCUCY3FE
	 4kSrEVG1ZlVd4gt0OP4G57XlXEz3scYYXhFMBY7PfC+lPXIWuLHGaKeRqC6jve3ciCXUZ
	 ABD87Ynhl1YvNH5TWDHupPsLb6k6rd1PXMhxx0+zHcpgGPz9ElfcUDdn4z8CqsylGU7im
	 PKa8SC9zejiXKrC8Aa/9wf4wW1YMUV/UyGQzSIGyslPGG6ZZqLOr6y/f6ZGZRtSSUNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=tVeq8MlGrwXOKWMNIV/XqUTLH/EjDvvvoOuptcPoaU/+o0n/XGGZRJaWbbkblk+P2XfR
	 3wBxlRpWeA24BA7dwPkx36boXKyJFV2iELd8pXyGY604IWeIg0+HaXc+fjRSHh62PegLI
	 famF1mCZeEKpyzY4OR9fuqp5YGxozrY3tLo+nJjE1sziwYrXqIwZ7zApMM/l29PDtegPB
	 yZTBU/cSoVbQfBN9LyKi3yL47mj9Zeq9eat/lSz3ZJewgxifcQX93HK1vkRkvEYLdewWK
	 Nx/dniSXZVQlp8yBIgl7ax6jku5o4km4glJ48eHyunTD3gt40OQAPkNiC3OhHB1RuuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W66369yJ;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196DD606A692
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 16:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196DD606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W66369yJ
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8685a472b9bso2596508a34.1
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 08:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733562; x=1799338362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=W66369yJGuuGE/zpSIzsTDyzkV2pOcKDTFMyRtovcyZMbc7g9qjwuo69C7f21lszHE
         06OyAkTuVY5uaSXu5YTayB9tqDdW4AXpiuRldx6oQXOquvwZb1pZUDIlXwPHorfEQMcj
         zdhFmU6mckJZ6ywP2Xjss28+F5sHO7QxT/XByCfSAJFaQEpA7mlm1R2GzB3WJPz/YWN0
         CaYB7MnpyHlCsPJoBWy904pxlepxNA7DnxjEdwLqKd3dELT9LcbnOM5hWzNItWcsi4Zq
         dONy9937OYuruMSP5zqXWCt4XJFvu0xCyg1tCgNCpKhwz4K7wklqkXE90aQcsSWECx9C
         uWrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733562; x=1799338362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=ft1L0n+h7gfiSkvBynnbYtHYjPcRGkaPAqvZqyUjWr7xTZe++AMQkyCrOH+wA5qfxH
         OLxK8s2Xb6nE6Vo/c0zoPsFa/8SdZJnt395oYXWZaJabn2trierCB2tLpGJSKVZU849T
         fMhTg810RMnB4tGyICtWBHIMbo5p7TjotQveAxmanoeOHh7dq5/2eljcbg7en7rLG/ki
         GOU9KUPPjK12NS56FgAdQFa1AsYLxBqNAJ7J7NUtsdgOR5Y8w72Pka8XqocHp4Igfmbo
         YOv8AMXpaIq8OdCow/nAKcFxNzJk4A3NUvDFNqUEUN6U6V6j1ANmHKt2n3RATp74gfgn
         iz6w==
X-Gm-Message-State: AB4q+uEkazoDRK2d8RzrSI2ZJyr9q1R/OlWFxKcD9KFwFFj6eJzapIpk
	yi3uxhlZcMTZE8aGiGJXnZS0P/Yf4YqG9EkZruhNPQ6OltipluQGvJ3x
X-Gm-Gg: AZFdTZddrH02XmmErXkEFd0kb7mFiWu9WiprmDwBXG3jY9ZbksnhTY8r7gEzvNULHbZ
	mb0WR7pJ/UUnd2nCmQpraZLzFMHYr51xIDdZBo5PF9PUhtN0u7T/pgxWNGE3icQdg/EA59xOWjP
	nHXODeh/2sDXqOHinqbD6NWt/NjXSGzwYbH2lN2UTBbOYO/0uoact1Ed0QEDn93Dki4VnQ/msSN
	LJE6VcUTwKlHhysforQ0sW2Q3zu/y8r0yW0BPnuRl4R4uOyWmIcC+OsIMjnrWl5KwgnnaUOQRGP
	+887HVDsmuhr2ZSc1WD1o0h1k0jxylab8amCaJyC5qlgB5pbhkqTGp/7G1LSJDBdfl3zWWz1Xsy
	k52eZXu8wLzy/zj038d1ZWH6IIUvCbZWWA/3EoFrroTLVqeVCbwukNsYOrIW5zvYWSD0AwglzWo
	NgbiEreIyanOY5RKdeWgNKnT76bJ76AnWAlqg1DVSzMm4RMltRYaxL6kI5DVr+ILyXTNlIT5/2b
	7YpaA7o+FkctgPw8nSJWuYCvNeT44N7pow8RktKUurxqC1ugOjZio2SXQxag/f2P1oMI+j555oC
	12hI8OdG7FL83/r40fvCfKHCOxMlLG6jiVERlpyPw3CffVzC7N0jjlQn/XseRPH78Y9fI23TlmY
	AugMNciNGeJO3zAW5SFUYIQPDTkjs9QLzVEfj4QrrgF4cXqc4E72eO6swpc+dA+3yZLuw5s/JXy
	PxihwhWqcAPX8eXIkTOjaJQXlY7g0hPrskMkncGtrLazeAhUcA4tkL+q009eDz/wb1Fvsv56NMw
	U9g
X-Received: by 2002:a05:6830:25c4:b0:864:4b5d:8a79 with SMTP id 46e09a7af769-86684021a89mr25429146a34.18.1798733562103;
        Thu, 31 Dec 2026 08:12:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:32 -0700
Subject: [PATCH v7 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-3-3f2a538ef0fa@gmail.com>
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

When a second transfer is queued on a virtual channel, querying its
residue can include the remaining byte count of the transfer already
running on the physical channel. That hardware count does not belong to
the queued cookie, so the reported residue can be wrong. The physical
channel pointer is also sampled before taking the virtual channel lock,
racing with completion and termination.

Read the physical channel pointer under the virtual channel lock and
use its byte count only when the queried descriptor's first promise is
the promise currently running. A queued descriptor then reports its
full remaining length.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 776b3951ea1c..94f17ad15ba6 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -1047,7 +1047,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	struct virt_dma_desc *vd;
@@ -1075,7 +1075,8 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	 */
 	promise = list_first_entry_or_null(&contract->demands,
 					   struct sun4i_dma_promise, list);
-	if (promise && pchan) {
+	pchan = vchan->pchan;
+	if (promise && pchan && promise == vchan->processing) {
 		bytes -= promise->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);

-- 
2.53.0

