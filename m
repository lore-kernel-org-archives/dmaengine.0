Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797619055;
	b=mpOzgAJirPwxh9PCyW4bBAx9vltCKSF0qeIfuMvu5QKAK79BqgPiLoSLKGmCxINoRsoD
	 pcyD1whNtj6kkxcOU6MgBXsHzIvTT517WyPRHwoNLVoI6yiJVi+83Ob+tAW9cmCjMFsmb
	 LSPH5m46bdKtt0TRTfPBZzNwc5+roM1nKqa8KZLh73OWxiMcP1yowSm590q4DlOaiVcfi
	 Lx/s5g26M2rZGMvaHMUArJ/yHGEHzU+aXcUoE/pi0535g08AIEas7k8sGfjS+62wssb6b
	 BcYw6s5NwdylhyDDckxgwyGFS2goHn5CYFMBVJ7XqNaa//Ms4QmEGehUr+1tldkIG6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619055;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XVPNkQN0KIxrtaT1pez7L4HYk7ojaLHCrnP0dmovWsM=;
	b=L8kSlQtUGrRdEjN7J60G/8/BcBhrUR42mGU3klRaIPKjKp9a46NBXNPfUkqMC5w8a0RR
	 vGuevM9c+YnS5D8AONzzwGMoOQ6zC29SsZh4xv6zRk4qESpdaym8LoYT92YkXqJXztwkC
	 iyl/8DAlUw8fJTEFxMFLQBhJ8bsYKPVkCl5GPH9Qp8CV74JvJU2BU4B+XCXhtbwnUTw0h
	 x4AU8V7dzbBWsUP/GZds/umDxGqyMQEGpZgs4OkoXfb1bBb2IDqaUQnoM3nbdrF3nFmFb
	 Z9IhJ3NTONNdJQuBm7r17W74Jfeal72oQpQZ/Yjgss72mtp8flUYLJbAPXoI8uYwrAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gg1dx0v4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CC5606A681;
	Fri, 18 Dec 2026 18:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gg1dx0v4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797619055;
	b=0JFlqsvCmzt+xgrwOgmvp8JvOlHbAtS9wOQQat8fyKaTXGGRN1phRxz1Ml9zgoXNawF7
	 kn/BZ6OkKWThXv6B3pMNM92uBbQMpF8RttyzVgSJgcftvat360kB3XaJ08MQHhsfsEV+C
	 8AphqFOtK6iRuOYpZEWnl8T8VPGBy+YFcdG9awpaiFmHz2JqDppJ4r3NgX1FCHguSDurZ
	 49Fj7TyujW6qPZDber0XAdP7VoHL3JzN3oawiahMugPgtn2w+iMA5fjkELlHiT6n2loum
	 nQVxYWo9VgzLuy8DXS0EOtpxrZCe1yZCmQ5HCzHSo6bJnc5zsb7rp+nPYC1kv0JLmcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797619055;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XVPNkQN0KIxrtaT1pez7L4HYk7ojaLHCrnP0dmovWsM=;
	b=hEXut1FvsAD58luf6dDN0eGz5fiVZpzE3Ni23cn2026yl7c6BwXUEchQDmWHmPj6fa1P
	 BGrKyIgMgeN+okDXmLXOzr+h+mv7lNgcBAN4d+V5JwElJdDiJzXSGrH8u/rfKxLiZZKvp
	 sVfWb6PekYclut6mVLbj7/M/QhpEBbm+2neeTZbnXSCdJk0dU1P1OLH1G4RbTTnaSEK8U
	 4t2nNHVoHRAyPuCq0kJqiW74eJIX1zQPcMs0JfcUXhT6d7c9lSxkZdDhqqF4NvDaa9G2A
	 WLA38YasHjuKkBjMoUa4OJ0nCFIPPqwgS98rJBY2jhjyz/C2PmIscwzMaIVTa/65qag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C17B01F000DD;
	Fri, 18 Dec 2026 18:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619055;
	bh=XVPNkQN0KIxrtaT1pez7L4HYk7ojaLHCrnP0dmovWsM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gg1dx0v4q9MZCezs5vZ2leacvbVan7wqLbnkagEoHAHNBOeEP74O6H1XC/Zqe3lns
	 IQ1kvNkbsm4VPHVV05v+F1CvAODLY44qQQIPHOq7enXKbh6g4kW8RXlzZqRjXiF9QE
	 IfhqLoLLU1j5q5G085nhdE3tv3cXtxXdsEBMf0hYNdZgMZ//Rz9Zb3kDZ7fwbgXBS7
	 IHM+/fcaUMOOYdlqSvIx5lmnWV1AYuFfP8JV9m4IfgPf6QFlKzfolrPilTRB1C9L4s
	 WlPuopNLjjcGRINvfC4xqY01DlDdpq5RY8m/GIvWhEtVNuGyinCDa7eZUmdySx94vC
	 ZOtYJGWRQsbNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D7D05546C;
	Fri, 18 Dec 2026 18:37:34 +0000 (UTC)
From: Roland Dreier via B4 Relay <devnull+rolanddreier.rivian.com@kernel.org>
Date: Fri, 18 Dec 2026 18:37:20 +0000
Subject: [PATCH v3 3/3] dmaengine: dw-axi-dmac: Decode errors in the
 transfer failure log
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
Message-Id: <20261218-dw-axi-fixes-v3-3-0ef4bc58e0d7@rivian.com>
References: <20261218-dw-axi-fixes-v3-0-0ef4bc58e0d7@rivian.com>
In-Reply-To: <20261218-dw-axi-fixes-v3-0-0ef4bc58e0d7@rivian.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Roland Dreier <rolanddreier@rivian.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797619052; l=3909;
 i=rolanddreier@rivian.com; s=20260814; h=from:subject:message-id;
 bh=5YhgdDR1Plr1FQ0qvFnpKTnpdAJdvJeKVsglWmxk8E4=;
 b=d9nHKRYVjSNd/D0EfTUWSyuEKjTALlFMQQR2Fvwzw4g9EF61foG924ndpGVJI71bg3Y956NXe
 io/iiGX9qGvAMGZDwjbAhHSgPgMJZBjLSzoD7fT7F7ljnG6G3+AO2zB
X-Developer-Key: i=rolanddreier@rivian.com; a=ed25519;
 pk=C7SBXsDIlarq7BpINqyDL67XV/AGNqNt09NCCpFcExk=
X-Endpoint-Received: by B4 Relay for rolanddreier@rivian.com/20260814 with
 auth_id=952
X-Original-From: Roland Dreier <rolanddreier@rivian.com>
Reply-To: rolanddreier@rivian.com
Content-Transfer-Encoding: 7bit

From: Roland Dreier <rolanddreier@rivian.com>

axi_chan_handle_err() reports every error with "Bad descriptor
submitted" and dumps the transfer's LLIs. Common errors are source and
destination decode or slave errors, from an undecoded address or a
target returning an error response. These errors don't necessarily
indicate a malformed descriptor, so the message is misleading. The
dump also has one line per LLI without any indication where the
transfer failed.

Report the first matching error name and the raw interrupt status so
additional error bits remain visible. Include SAR, DAR and LLP to
provide hardware progress and linked-list context without dumping
every LLI. (It's a diagnostic snapshot, not necessarily the exact
addresses of the failing transactions if the engine progresses before
software reacts)

Dump the LLIs only when a descriptor or programming error is present.
Leave the transfer result and recovery path unchanged.

Signed-off-by: Roland Dreier <rolanddreier@rivian.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 46 +++++++++++++++++++++++---
 1 file changed, 42 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index d59bebd36dae..4d1e5a9f37b0 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1058,6 +1058,36 @@ static void axi_chan_list_dump_lli(struct axi_dma_chan *chan,
 		axi_chan_dump_lli(chan, &desc_head->hw_desc[i]);
 }
 
+#define AXI_DMA_DATA_ERR	(DWAXIDMAC_IRQ_SRC_DEC_ERR | \
+			 DWAXIDMAC_IRQ_SRC_SLV_ERR | \
+			 DWAXIDMAC_IRQ_DST_DEC_ERR | \
+			 DWAXIDMAC_IRQ_DST_SLV_ERR)
+
+static const char *axi_chan_err_str(u32 status)
+{
+	if (status & DWAXIDMAC_IRQ_SRC_DEC_ERR)
+		return "source decode error";
+	if (status & DWAXIDMAC_IRQ_SRC_SLV_ERR)
+		return "source slave error";
+	if (status & DWAXIDMAC_IRQ_DST_DEC_ERR)
+		return "destination decode error";
+	if (status & DWAXIDMAC_IRQ_DST_SLV_ERR)
+		return "destination slave error";
+	if (status & DWAXIDMAC_IRQ_LLI_RD_DEC_ERR)
+		return "LLI read decode error";
+	if (status & DWAXIDMAC_IRQ_LLI_RD_SLV_ERR)
+		return "LLI read slave error";
+	if (status & DWAXIDMAC_IRQ_LLI_WR_DEC_ERR)
+		return "LLI write-back decode error";
+	if (status & DWAXIDMAC_IRQ_LLI_WR_SLV_ERR)
+		return "LLI write-back slave error";
+	if (status & DWAXIDMAC_IRQ_INVALID_ERR)
+		return "invalid LLI or shadow register";
+	if (status & DWAXIDMAC_IRQ_MULTIBLKTYPE_ERR)
+		return "invalid multi-block transfer type";
+	return "slave interface error";
+}
+
 static noinline void axi_chan_handle_err(struct axi_dma_chan *chan, u32 status)
 {
 	struct virt_dma_desc *vd;
@@ -1077,11 +1107,19 @@ static noinline void axi_chan_handle_err(struct axi_dma_chan *chan, u32 status)
 	/* Remove the completed descriptor from issued list */
 	list_del(&vd->node);
 
-	/* WARN about bad descriptor */
+	/*
+	 * SAR and DAR advance as each burst is issued, so with bursts still
+	 * outstanding they can be a little past the one that failed.
+	 */
 	dev_err(vchan_chan_dev(&chan->vc),
-		"Bad descriptor submitted for %s, cookie: %d, irq: 0x%08x\n",
-		axi_chan_name(chan), vd->tx.cookie, status);
-	axi_chan_list_dump_lli(chan, vd_to_axi_desc(vd));
+		"%s for %s, cookie: %d, irq: 0x%08x, SAR: 0x%llx DAR: 0x%llx LLP: 0x%llx\n",
+		axi_chan_err_str(status), axi_chan_name(chan), vd->tx.cookie,
+		status, lo_hi_readq(chan->chan_regs + CH_SAR),
+		lo_hi_readq(chan->chan_regs + CH_DAR),
+		lo_hi_readq(chan->chan_regs + CH_LLP));
+	/* Only dump LLIs on non-data errors */
+	if (status & (DWAXIDMAC_IRQ_ALL_ERR & ~AXI_DMA_DATA_ERR))
+		axi_chan_list_dump_lli(chan, vd_to_axi_desc(vd));
 
 	/* A cyclic period callback may still be reading vd->tx_result. */
 	if (!chan->cyclic) {

-- 
2.54.0


