Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797020279;
	b=WsHCuJLUQ0Law1L0Mzad0e1IcYFDjmHcM7ULFKJCLj0/i1tBdRO0KzbTDChTv9IYF2zf
	 m/8JOXUrdhmXemWkasveW4Ow4xWftyLq1kPQnurCv/0/g0pj+ymXOlO4IlklGRvvqMpoe
	 YBmgYaq8qoRlzg1MSf7i11IcpFHP+zo+VWc+3Od1xpLwBmB3jtsUKhtEmIUf/LKLDPCjM
	 CApTXTLuiWfG1BhNSRum6vzs3N7QkqvkodHlEuVWniW3AbaKp+J5LpyGI7KYLAcN9zMTW
	 H3So+1iuOLLLMjumstyS5rm+kQKfvt6jpdmfs7zeChA91kxIDBKrSsHhLO0H1LC8fIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020279;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lY7YkRjwk+IbhSHlpUqKpGTfgk190zmuS3YscOzdm2s=;
	b=0iOU9FV6tVvAPe2SkNKyUF2wFp4Zv59Vu01GJLx1EurRNSSgag+BtAmqH1O04DlrbeIo
	 Wdnz0N84f3vGBcOgxa8DAnl7q911sVGvdw8vitfU5lH2+jlyS0vbjz9tsTSm3hd11yEDO
	 g9uI4GW+SxXhBJIQNVyIuG6xw66Ahrpi3rdPX+6E3zlVyDAM3E+wSP88OgF+K06bEioh5
	 bhg0wnsiyQG/rAMvP41RPJ0320EsaypvbcXyQV2Hq8LCM3/w+GRwhdSFONInWd3smRq66
	 z/LqsHInZShATNG8mBcqFC2S7yhYqaX1wQHq/OTyrr3c4yEGkwgA3o+VMA2w1rqwDKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ei3xaJ4B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96474606A6A6;
	Fri, 11 Dec 2026 20:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ei3xaJ4B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797020279;
	b=rsrxJhOQt04x1B8GQL/JPUtmw+SOcAwPSs+Tg8fO8zTRTluE+g+MeFaABO8sKGqsguGz
	 Yl95OEWU8fWQ8qC/xcjRY61d+axE6drNYoJAoxjOh9Sf6UHrFXkR+Y8uDMvsbJEqBmbbQ
	 mU4PFdMZEXkrrO414apLTAnGXom2OVcC3YaEgo8qNrQls0MZDScoTEkJXSfKtMLQMGIL3
	 cCqiUQJkxMDCeq6tsDOcQTmWQ05ooSwcFthp+TICCm2OZA8zL5pk6VjiuSbCEokK7Bu+K
	 44gp2Bg6mEloRg9GzAwvEospVAAYYGjX2mkB10Gpn6SiwPuifEjSl0J7slPc9Ah6XbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797020279;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lY7YkRjwk+IbhSHlpUqKpGTfgk190zmuS3YscOzdm2s=;
	b=xRmOrm6+NYcaoH4XWXm59hOTlh2q+NCqiN1UhopgrtvRloPJzhQT7ILTkqb1PdyutvdL
	 m2nkgl1+R0z+A13vwR5JL2Iq76Ce6Et3lYq2iPCRToxc+KCMppXMfbB7WCotyclsSE2ec
	 chGJmp/K8PmdEER7urNgD1W5kz0bG/afOWsiU010XVLcIdlN5p+UN5jmw4Zcyj6M0XNg7
	 JGgGH7fijcNReBClohiEYY3Oolum03BqQlJlQwJgy+OH6w20m+9ESBjc+QqIWwMDvpe06
	 TXFYl486+j5dvyO8/iMjDEWMSJfTeo3Tla6p/mwXsBbVtlfAx1BP67esHo2qykiPu2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C746B1F01D65;
	Fri, 11 Dec 2026 20:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020279;
	bh=lY7YkRjwk+IbhSHlpUqKpGTfgk190zmuS3YscOzdm2s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ei3xaJ4BufblIMV4GswVh0S0yrg1g7LAs3VL6lGR3Lb04/J291Y2W56Zpyv0oCLSo
	 xCiVUgbwBQJEHulU9KgjdlOE8BkavmDel5cQp5FX7wxGOkbazYELtxW7clOwXOG7cQ
	 bL/3P9QqiBRPLWsjDUs5/tlonIlMpq6CGKbSuje+O26I3Ey2f3iAyU/PHkBexH+blf
	 kWpN40femv4tiup43WEaG8Y5TxYlCme1pGUfY4gMSyC2JbE/qvJRexLe/fw4uY/j/i
	 OZmXZV+RIkXV23pFLKWIeiDDYrpUQQ+XhMBY48eXwYLINfBPc5W12JjMsVdaAtpE4L
	 q5yXuLBZakn2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9878A52A3A;
	Fri, 11 Dec 2026 20:17:50 +0000 (UTC)
From: Sai Sree Kartheek Adivi via B4 Relay <devnull+s-adivi.ti.com@kernel.org>
Date: Sat, 12 Dec 2026 01:47:53 +0530
Subject: [PATCH v14 20/20] dmaengine: ti: k3-udma: Validate resource ID and
 fix logging in reservation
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
Message-Id: <20261212-dma-upstream-v13-v14-20-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
In-Reply-To: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sebin Francis <sebin.francis@ti.com>, 
 Sai Sree Kartheek Adivi <s-adivi@ti.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797020263; l=1811;
 i=s-adivi@ti.com; s=20261124; h=from:subject:message-id;
 bh=2ClZcg+oeww4L9k+0psk3p8Dhx0SCYx/V6BaTQ4DR1s=;
 b=yW3sSIk9TiAsrm9Ixn69UMhAnSQY6wJYs0XwxdNS7/IystcngLQ3nLY/3drM8RqzFbAcohLAy
 85Ow4xhz8qkAeHOa4DsDf0U1ryfDInFvdnLWdeuUUfiKk+N50q0F+7B
X-Developer-Key: i=s-adivi@ti.com; a=ed25519;
 pk=EtOwVxmXDuYMgw3DqFtPDBpf8ZvbO89w1fJm4w5yPI8=
X-Endpoint-Received: by B4 Relay for s-adivi@ti.com/20261124 with
 auth_id=1627
X-Original-From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
Reply-To: s-adivi@ti.com
Content-Transfer-Encoding: 7bit

From: Sai Sree Kartheek Adivi <s-adivi@ti.com>

The `__udma_reserve_##res` macro currently lacks a bounds check for
the provided `id`. If a caller passes an ID exceeding the resource
count (`ud->res##_cnt`), `test_bit()` performs an out-of-bounds
memory access on the bitmap.

Additionally, the macro returns `-ENOENT` when a resource is already
in use, which is semantically incorrect. The logging logic is also
broken, printing the literal "res##<id>" instead of the resource
name.

Update the macro to:
1. Validate `id` against `ud->res##_cnt` and return `-EINVAL` if out
   of bounds.
2. Return `-EBUSY` instead of `-ENOENT` when a resource is already
   reserved, correctly reflecting the resource state.
3. Use the stringification operator `#res` to correctly print the
   resource name (e.g., "tchan") in error messages.

Reviewed-by: Vignesh Raghavendra <vigneshr@ti.com>
Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
---
 drivers/dma/ti/k3-udma-common.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-common.c
index eaedb32072776..884f60517a099 100644
--- a/drivers/dma/ti/k3-udma-common.c
+++ b/drivers/dma/ti/k3-udma-common.c
@@ -2047,9 +2047,14 @@ struct udma_##res *__udma_reserve_##res(struct udma_dev *ud,	\
 					       int id)			\
 {									\
 	if (id >= 0) {							\
+		if (id >= ud->res##_cnt) {				\
+			dev_err(ud->dev,				\
+				#res " id %d is out of bounds.\n", id);	\
+			return ERR_PTR(-EINVAL);			\
+		}							\
 		if (test_bit(id, ud->res##_map)) {			\
-			dev_err(ud->dev, "res##%d is in use\n", id);	\
-			return ERR_PTR(-ENOENT);			\
+			dev_err(ud->dev, #res "%d is in use\n", id);	\
+			return ERR_PTR(-EBUSY);			\
 		}							\
 	} else {							\
 		int start;						\

-- 
2.56.1


