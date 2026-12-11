Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797020268;
	b=Y3TY1rrkgkGd0kAISBbmFlsZ31na6YYLuEZSEpyfOW3kqLsL8/Xq3rQxni+Jbc6Kr2ol
	 Osrj2iDFTenSBqn20XlEv37PNisnTfrCigVt+S8js7MGBOobRd1F2cXv22FHjK+0mdl2N
	 o8nhwlXZ8TXV6ISxb1WTL8PdjL2sezgEQBBHJrzLSwePjxeOzsMoWH590OeVED5Qv7r38
	 17jA4jOLNVV65jJk20SZG78MdzomHU/oGk14AKrUIaP2KGGw3enX3jq5IpejULP1IAiGP
	 1onTxj/+qNhFD8IZLeX2NeD7m3fKGR9luovQ6Rf9rcQ64EddSluczt4Q+SgbdVr2FcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020268;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=n+iCbFi2Q3tU0pvwM0OqKO29m5Kv17fGuO3vJdkJ89s=;
	b=PD1yuUL2bmTDEta/Sp+JAVmK6YbyQKAZIrpUegCaUkerRUpqUdxc7TMedh8IQNZabVG+
	 /+zdKNgKFZgfkKbeiF2/n26yuYzEOppGgaVE4ZjIFlmTgyNSxPFSd7Oqzcfdcm5ogv6O1
	 jceSe6L1wHSOQW09Eil4W5ejMxbPmnulpdxsyeuuNPo7ks8a83ExdCgaJxXo4dXz5j+w5
	 TvAqBlEOylQcxO0KgmMyrZaZ09ePYSXBvw2tj9+DqpxVcG/gtfYb0scgvN3aE2uEQKhM+
	 h/iMHSPpd+sxZIjT+b5SPOmXMq6MevM16AQ1fHdwGSuUyQD2n42ZjEEvAnhSmJ8XU3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3f92la1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51559606A31D;
	Fri, 11 Dec 2026 20:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3f92la1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797020267;
	b=NrtunLd3xHYb2UIJcZQV+we7akA8pAuq8sJ01Z1K+cu+42KMznN92SpjhQd28yAAE9OI
	 1MzKUTQKKRLn5ai76dU7emR8S5k4hSntsyKtHIE7jErrhJrwVly3LZuSjqsVASrSvKwv9
	 bT8aDM8bs+O8jYzB0SaPPGHGoozEzi0+IF1q17/M6HENRzcCcvey2MvwI+1P+fgfmxbeb
	 RrLMx5MWbqe7bB3kiF1yHx6Cu8mqI2euk1Fgjv3q9HDPTIIiJOGdJeI9lPbe8c/PoGNlG
	 cm7msEJjZc3mQJjI2FInZaUzaDHlBgQnFcA6dR296UaQhtYHupXZOCGR5j6pS/mdyCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797020267;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=n+iCbFi2Q3tU0pvwM0OqKO29m5Kv17fGuO3vJdkJ89s=;
	b=R7gqGOzYPy+ferhJCTes6KERppFISq+lalCSu4xkDI6n5tDvvJWZQSvZYltGHa786DeS
	 2/M4urEeyS5mLtTEaf7i+gx41KQopwxVVsvHkfxQeCLmqIAHhB7eCeOLb2znWtQBgT1lW
	 37/HWXSIleLdMnPd2DgQ53xQ9+HOemOjY+6rLz/mwdG5XN+urVvhN21k5rqc15K9ytlWB
	 xyhSHF6UQ7ygAuJPs/awYUPfR+Tk9nkpkkHHvmB9L4plw3atfZ42pWII12e0zApQnmc4F
	 lOda5OasVKVtsA8b7GFuj/elD2eji+UYLADo4LpV4wMva3/J3CFptSY1KRSobmbSsrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 538D51F01563;
	Fri, 11 Dec 2026 20:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020267;
	bh=n+iCbFi2Q3tU0pvwM0OqKO29m5Kv17fGuO3vJdkJ89s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l3f92la1/Hls0cjoFB56ApQPsmlZBmOfTqDdxNTcYPo/rPJfZ8qHqD2P62Zh+xA5F
	 JsGHnsUXWCb4P1UjdOOFzuzb4Cthe//l/xrPBHXzklVyOJfXeZnhZwghdD8pLnP0CU
	 gALJOcWJzzXkYTVkwqGdGmxYA8t2hdUlUd3NHKhskDXRz2Cx3F3J4dPTdmAZzKPKCO
	 Yl3OTfLXwlqm0zXzeJuwbPcxGZmTpO4nZrrJUS5Ve04GWA6LiiJjaaM834ac3xWTcs
	 ZjysTuKXoK336U5ma3ryFD3h4Vrs7U9FFF/L/ZsibE75/wW32qMQo8S/YC4Kyy7B3A
	 2nwu5mydMBeAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D47B4529E7;
	Fri, 11 Dec 2026 20:17:46 +0000 (UTC)
From: Sai Sree Kartheek Adivi via B4 Relay <devnull+s-adivi.ti.com@kernel.org>
Date: Sat, 12 Dec 2026 01:47:34 +0530
Subject: [PATCH v14 01/20] dmaengine: ti: k3-udma: Fix sporadic crash on
 AM62x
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
Message-Id: <20261212-dma-upstream-v13-v14-1-016c68ce1fba@ti.com>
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
 Sai Sree Kartheek Adivi <s-adivi@ti.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797020263; l=2302;
 i=s-adivi@ti.com; s=20261124; h=from:subject:message-id;
 bh=WGaogrZ4Tqqhdmy0LWjcAOnAwUof+8RpD/H58vT1aTk=;
 b=jOT1qQwdXh/4RJt48eorSGAvPW1yr0Dhezz2vz+TtuAH8Lnzcl06vvEE5H8JxdwkWRfSHgFO0
 qKGFuC+k2FIDTGOr6iPvSqSn2rM3nL0JP8p7ebdLH/MESH/dwO0uXr8
X-Developer-Key: i=s-adivi@ti.com; a=ed25519;
 pk=EtOwVxmXDuYMgw3DqFtPDBpf8ZvbO89w1fJm4w5yPI8=
X-Endpoint-Received: by B4 Relay for s-adivi@ti.com/20261124 with
 auth_id=1627
X-Original-From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
Reply-To: s-adivi@ti.com

From: Vignesh Raghavendra <vigneshr@ti.com>

ring_init_data is declared on stack and left uninitialized, so any
field not explicitly assigned afterwards carries garbage. Every field
that exists on struct k3_ringacc_init_data today (tisci, tisci_dev_id,
num_rings) is set immediately below, so this is currently a no-op, but
a later patch in this series adds a base_rt field to the same struct
that is not set by this call site. Without this fix, that field would
carry stack garbage here, and k3_ringacc_dmarings_init() could use a
junk address for the ringrt base, causing a crash during ring pop:

[    1.998239] cadence-qspi fc40000.spi: couldn't determine phase-detect-selector
[    2.532106] Unable to handle kernel paging request at virtual address ffff800081a84b98
[    2.540051] Mem abort info:
[...]
[    2.629987] Workqueue: events_unbound deferred_probe_work_func
[    2.635832] pstate: 800000c5 (Nzcv daIF -PAN -UAO -TCO -DIT -SSBS BTYPE=--)
[    2.642787] pc : k3_ringacc_ring_pop+0x48/0x94
[    2.647234] lr : udma_pop_from_ring+0x7c/0xb4
[...]
[    2.726250] Call trace:
[    2.728691]  k3_ringacc_ring_pop+0x48/0x94
[    2.732786]  udma_ring_irq_handler+0x34/0x218
[    2.737141]  __handle_irq_event_percpu+0x60/0x14c
[    2.741846]  handle_irq_event+0x4c/0xa8

Fix this proactively by explicitly initializing the variable to 0,
before the base_rt field is introduced.

Fixes: 017794739702 ("dmaengine: ti: k3-udma: Initial support for K3 BCDMA")
Signed-off-by: Vignesh Raghavendra <vigneshr@ti.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
---
 drivers/dma/ti/k3-udma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
index 75bd1977fb423..6f3f0467fd5e0 100644
--- a/drivers/dma/ti/k3-udma.c
+++ b/drivers/dma/ti/k3-udma.c
@@ -5467,7 +5467,7 @@ static int udma_probe(struct platform_device *pdev)
 	if (ud->match_data->type == DMA_TYPE_UDMA) {
 		ud->ringacc = of_k3_ringacc_get_by_phandle(dev->of_node, "ti,ringacc");
 	} else {
-		struct k3_ringacc_init_data ring_init_data;
+		struct k3_ringacc_init_data ring_init_data = { 0 };
 
 		ring_init_data.tisci = ud->tisci_rm.tisci;
 		ring_init_data.tisci_dev_id = ud->tisci_rm.tisci_dev_id;

-- 
2.56.1


