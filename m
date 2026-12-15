Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375355;
	b=BqpQu1YDg+aCL7YLroPdk9yL9Emh4Eby0QkMi0c8Js9KoN9bLL0hTR9fNnDXHk7+0BTt
	 XZzpY/9p7vZoXLi+Glk8F75G/hMfV19Y1Gx4yJZKCkhf2U5yrVBibP0egC8Sed1zgOBHv
	 mqvRmO8UUoneyghVeRRt/u1O2p4hquywmx2pnanlKJDAX1lqzpCa8rfX5Jez0qP3z6kvn
	 EDbJ1BSO+LHDgui8JvpRETc7unqZFlvgEoEKekv+RKPB5S+l+j8I4wZ8B4WMfABICxsa6
	 3lzbIu9r+uD6SzyOFS9PQaD7qeqWwYBKoU9sN1wd0WgIQBxpTfnic74T8Jf6NvW6+ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=hqAjYv+hMicGTbXEfdQBYJmBpepqh+w1K30hmYj8irwZk9j5p/excvFAPG5vlkZqyc8F
	 mOQ3irgD1s2FKPmL+dn9pPxpMILd8euI8M0uJ6vBrE0LgLtTr8P2dKp1Rupsymnz8sa7b
	 UKgvdlq8OONwwquWcyGnX/O67VQ6ZdEVfhzgGASDXncRTxqRUX+sfU/kp/9dA/B9cUEu+
	 lQnfK6R6bP5K+5OjRHrOjLPvpx/06CCzC7X7d3qb96n6o0wkQXgto1P0528rRop2MwJkj
	 gAa1ENvs7zS5U9uKdYnN8/bnSBxxtEq3hL0eglIPQHnP7I9QatiWx6hxXMx/qQjmYWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E23CJ7vu;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8016606A31D
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 22:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8016606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E23CJ7vu
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57297329b3eso790870b6e.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 14:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375353; x=1797980153; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=E23CJ7vu8OeMm585/BWJqSMbGm5xBLhWcZs5HJT7l02rR8YEZQdcUYU2acrPjSSN8h
         YjDsJuYZ291NQSkeo+vnJEsJ+0gP8BsneooEAhegdX+Id57Iu9vWOQIQQI49CmRz10JC
         qXi5AkXW39X8NpV5mmqX06ojI6VhVLAMxC+baeomNr9pq7ijcw75IALzYoPLfzB8KqSr
         Z4BrnvigVhg3aM58pEBTObAGsMwJRo2NnhCvTtbnqEwiCPC2qDwHqrGNMwRoVF1npEpD
         PBghS8XUyOhRVI9P/Iw544afV3JoDxoSVQgVaalGUud3/TCa6Kol3U6R99fXB7My9Wha
         sLgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375353; x=1797980153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=Ek2KLNi4z68BCW2gfKVHs3PSa2ZSezB9gfHP7FmgFaVCVXKB7kRGAs/+JiA+fiGP8N
         aSLomBikv4YkG+AYVNnI1po9yWg7DLTbM64V6eKAg6cL6APfrLV8l8F38Wi10a3tqcnY
         THQBFVX1sxPSubvSRhYFQefV1UDAXA5aw1u3bDO7WT5YqNPxKNdmLbCakC4nqULSScxq
         GFqeN83kGz2pBQxihzZZos0dI81A8IUWEXMiMZaGNwjo7YmJ3xY7i3/R+6PTCJX8eU18
         uXIBM8B5hxaoVLfXZTnbrIFf7p1KuKMQZ9W7OA6qcz44R3F+a2xFFiMcZxaDcodX42pb
         D2hg==
X-Gm-Message-State: AB4q+uFTyphd22aQNiUROTl1QWKJO5lPeei5Xc/zMYntHeM8Jr+t0xrG
	1lvnlG6XWMWMmyK7h2SZpQGpDCd2Io6oo9RX0qIppyKnFT6jWJsRqRZx
X-Gm-Gg: AZFdTZcSfKVGx3YK68Mxn4NOjCh298Q4JP6RxlGDONhGAy4BsVtDlJgZ4B4pCZTQ8sX
	M72PCcMRodBGim45zOLa4pk/yoyMdxtGK3c6+e1D/IU/j/bcH7yZhZaTziP9RRNTKgmPU05ccwe
	qEEWGMoH4PIq9MtvGCO1nyZRP7SaEAl8bLXwVWe6zqQQ0yfo3oq0W2X1TynCGMycjBARn+Qy1wv
	AshmtMoy7KNxW8bMldRvb31FUe/5EefX3jEYnMtCETIvFuyKhN529z0017Vcfl/P5TcsVvfPT68
	Ga0GiKfeTOImZnbpLn7lVYeMyXA79JJUE21jT3LE1l0vjupQl49djpHHaxLqG0Fn6zmSKQCFcU9
	AZKVcZqHVtQZJuHlHUYxr+8zlRp735etifjFkUrMLmN0apI9W7EXM4+OcdW5M/Gc0iH6oSPStjw
	NLCrTREsAB4wzGqybKs4Cks1F77Jt6lBSSfbvLsbC1MHXErWwVohpb8o7Wnly2o5KBWXMG5rsh/
	ktWfwuhXw7rjj5RwO6296efxX3Wk0ilWEpljDSA2Zq1/HSEg0u2Ndv5obeFWtHNE7pFyExnRctV
	2fmepJx/NLmU044yNOzkGT3USQA583RSAO4UL6jNW9Ie7JXj88pPOjwewcjQKVkW1kBh+hnRkoa
	SRCX3hPq7eIvNL9GZC7fbMh5qHheAPmeMN2j/mCsd3V99jyeKZgFgqllIWCCTkSyKFcm+TT5WzI
	gt7ViTEPwbz7/Gs8z64NH7l8qiOdCH5+SKst8nRS/Cd6PK4/xCKNlYtmUYf/mYl6wbra1QZy/5P
	Sjf
X-Received: by 2002:a05:6808:13d6:b0:4e9:3412:14ac with SMTP id 5614622812f47-582425eae3fmr290055b6e.33.1797375353372;
        Tue, 15 Dec 2026 14:55:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:42 -0700
Subject: [PATCH v4 3/8] dmaengine: sun4i: keep active byte count out of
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-3-e71a5e5a8994@gmail.com>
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

