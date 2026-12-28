Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491690;
	b=uAW3s5PNslsdukDSdfhFgbVHBqYicJ9YSBXGstjZift6awykRP87GlJrrugWDuT3fFPO
	 waTDWGDapgAOQN3OW1ndbHmC+K9fTwX3trRYQ97pw0kxVv+Yv5OmcmJP2ak8EniHxHiYQ
	 G34PyRbcR99vx2vD6KtswbA3xesxPLRpT5vQVfI7uqcEHcRjr5NN8oLD7h8sdukGvG15j
	 RJdGhpF7wDe/WuDJLflbUhxXxbRmVf0XPQulGTZYs11ujyLBKpgxv0zRe3+MzARhg8E9c
	 +R05+KdtPGYnLiwplab4JB56oyKNiDt62Im7WjicfxAL2mIriC5PgP0Bx5gO66oZRkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=Ab8UOzDdXG/sSE2GsrfA0efxHqU6oen8plDlvN7/9r7yWAKNa+5lSTdGoNclW3J3B0J8
	 FDJ8xRG/fFdCvfemitqLZIvl9z3Fge1eTF3qw/X0GowlmEGKlYAM47z9mH79ZcRMcsCrX
	 kq8IujND0iLQ9Evde81guNX5zia/3M8+cncZ4YopPzaTWuyuqjAv0Aq8p+Xs0EERqny2T
	 y3v1iFrvU+76DHBH5X7u84Pw/wCYaTqHiNftXEYkSA+NHLe6ar9i/k34PepcnGWSHpkQO
	 0aRwK2dDMTKlzB44ezo8Mtw8FsjoSeIjw21Xc81eXYp1i1cav18hgUhYE0CiZ5V6nbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLzSWUPz;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25793606A693
	for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 21:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25793606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLzSWUPz
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6e560e00a86so3308556eaf.1
        for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 13:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491689; x=1799096489; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=qLzSWUPznqOl4+aFMN7Uafty80izzXgvRMapSJ7tmRFOBI2eiccKKyqxMizpMVlu+m
         NfF3drGd+Bo4U5aw0TBZ0MFxhAMVjS+XdZfqU0VedrAL5dfO8umNFP99oeetni4ZlvmU
         Lc7MRoecP32H1nbGqYO0i5fwKjfr3FCdyBrNrKYaSTH8MgoTa45LTNLG6YwePcMgHPuZ
         SyoWYKWd8DhaEUyEmr7ELmihQIUUKFOmVORufJZjIp3zoHu4tfVPT2qW2m3SZO3mMTkg
         gYi5Ig/dEeRns40rk4rVYZOgVCNWC4JYcT+wh76dZ9Gg6tgY0XUf8QHYkk+gBxhxYtRs
         04pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491689; x=1799096489;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=rMi9UClLJ0zwcTr/Ybj6uL0Szritz3IrCTVgGsAjtIWu3JS9OKQaMVct2VitVINInF
         4hpUyRnLGNI/fqOtvL33Rv4oHj6g6zAeOH4CZamlN4g3dm51HHMQ96H2ahAYy5aMvS6W
         WJ3yqkRO9RGw5DJPH+qQfp54lnajOvXdy1cCyM/7T3YqgtMjz8S4T14x0a7QQdqu2Vey
         uI7YxjqYUjHrE6vxjsodS0Ez4h2VfCERJ40OuWKXjIVzKyQurbd8oPtozgexdxc6SjgQ
         ZtHZH0CTxXKu9ntuW6eNbksALL16rBb7uQKSBuE1O07J87cvqzDB7sxnClw5PO222l1K
         B0Lw==
X-Gm-Message-State: AB4q+uGPa0Dw1ize0v/zMeb5dhFTCJUWMdPojD55NIQi/SZpkm8pPF8R
	/mNcbl+ouK2jgDTFUdPYnV8f7Cj5Hbv6ALQ37FfOMmhT0SWq1b21cGXMgpRZEg==
X-Gm-Gg: AZFdTZfLBu1l6vS2SLOyHbM3na0ULy1D5rSTghW6Bys6DZHLrvGlEm0/21DS1P1caLo
	7rc9xT3j8lyt8HMhOfo80RnEsJzbOAc3Wt7KxOcHLNOINIb8xhD/8pD4H7U6dAn8BNlA31NlTC0
	Q01SpN8/q9kl3IA9fhVYaD1y/iHJEFAWXxry4VRdAEil0Cb+2RsT1MBQIiVKTFGTtTAoNMXXmp0
	jYO4Ue4RCY5BzYxMWJJtbPnkamYDClUBj1BXvX/Qo5lwVFccE6diFqsVV7FIc3G/Ro6UOY1zmWK
	T+1WADO3FVWGbNITCvQDbQhY385NPYtaKeJ/zcF104tUa1Y1qEeSL/fc673jkuxrHrDRyWVIPkx
	hgPKZLw63vI0hXPPs3CaRx61AotppAkSLc7jMUiXJsPNhd6vvguOguQzF5zAZgfYGHg7hCA1rst
	7Wp7faxiaaD/2ajd6PKpluIf6W2gVSM0NAn1rHifOvYoicCv9eMNy/f7hajr4zwjpXxmTZmji3j
	ucL3UacEWJ3LUBSXPJ234TBPCUxHLcSG+6iuL5p28B2AkKz6EUHZLdEijwKVZB/fpXFe7yBAZ+z
	imS0YrSSs+jhb//AE8zBNgs6WScClXtk9lvmkvkwWovTwRI+GaGhIySNgdPf+BsZkRQ1OUdM2ej
	jdeKpJUYpyPcAdjQ51zCwAKdV/cfBcW1BBmQ5jr9Wu0xqGwlU53GSRAyXTkgAgf8ZnCcpV5HdXH
	5Ds/20GAZeDvUxv6fxOrVGD17M5/Ygz7LLLXULOcMeGDq5dDyyfMXgRLSKg9iV3tYr8oIjwjOUq
	ewA0a4IkNRD8VrivZtyB4S/oA==
X-Received: by 2002:a05:6820:4b88:b0:726:ee7:7f33 with SMTP id 006d021491bc7-73ac5af184bmr14083002eaf.43.1798491689315;
        Mon, 28 Dec 2026 13:01:29 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:00:59 -0700
Subject: [PATCH v6 3/8] dmaengine: sun4i: keep active byte count out of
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-3-1d58e487b30a@gmail.com>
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

