Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797619054;
	b=bsGZPtsBew1liMIOb+7sGeBss2/CBXrlXWp/ntReUZK3oUUGdqRZHoSjO3RKW/dSByU8
	 z2HaTCGLUdHmg2Zlz/kttFgd9/M/6o19LnGtjUH7mG7KYFhvrpYg/+3Jtcy8rc/6xJfIK
	 MSWILLA1GOLEP5I0RT5/uU87KqMLdHpvFFKzq1vurpXe4H67CrelOq7gT1/yFQkTa+w5V
	 Gl34mJheZ5PkzpoonhZa6cRrW5k84wZhfrRtNZdUlcTYxYaW2Sw72KiaaoBwaTcO5VBHZ
	 q+OKVpll5jqKgdUdTM685l1U0kTplvnrZ8oFs2emmglEKqAYW+gsx6sgayTygjyfwiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619054;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M2s7ll4Dy0fHo+Ug0r4zg0n5HsXATQm1SOFxirA/2xs=;
	b=SNwUh8/2d2PtS+6WQSVEeb3IRFQYloj2/NiqzTLRzC3rv44APWSOl3sobbnv0QQokVeb
	 jSad4oFI4ZE9nrrmVFR05mfGHpJp7d6+riPxoNY2vA/4FxkFOEOR1SF+bpB8dd10zUPY5
	 q77Nca2VYnZ94mFA9ybw2koOFp/KleP6cIWZu21ePIBEc8LKyukSM/9vd9euBKp2fCwJA
	 PGpiv0InCPBAT+iN27QolU/rBJSWTxyAaeLGvZ8kalm1PM9axTWEK2aBMD789MTdFMm+o
	 9YVLSxfYuVgDh4yjHIHj7wNBIiPE1YJbotnl3Vc2rHtPzjzLtXl90n9TbennQ2gMwQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJh8paJh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC06A606A332;
	Fri, 18 Dec 2026 18:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJh8paJh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797619054;
	b=sDbK3vnEK5wkLEvjwMqFS6nLnCtkEvBDvwYoTLNt7dgU4CttNSrlvr7cAtNsRGOBrjCx
	 uCrq8EBAKDwxPLTbKGdwPqqXyxwpFsomYHadD197sc6TIfjphNVYZK0zI7BdtSFfqtbkX
	 T5YIdF3n7pA9Ot9C0Mzg/1qSrRqQdhg+Ou4mtfVJQkagshRJiCO63pZqHuTlmLbiLsSPK
	 tklcXzXPHqYMn+UX/Jcl4zPL5NkruX0lnHhsjwxj73CF21+y8AAW7uXekf2dJbeFrzXsC
	 ougsbor6bWCH9yeTC2kU35IPL4XeN7atZtfurKPMkW9XYSf5r7oNB+Y6w1/E+jsV48A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797619054;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M2s7ll4Dy0fHo+Ug0r4zg0n5HsXATQm1SOFxirA/2xs=;
	b=SvvhImgOCs9Rf2LZw1cjiBYqYVpR+8Q2AD1k1jm4k08rRDRT96sFh4kl/k82XBr/p/gt
	 VUEtJBgyytt9I9v00GRchhZ4kDVbqIEub+ZspBxb4gmOGhOj+e4/UHt9fVv7Mya1SLurs
	 JtRE9ZxmRuAH2gc6X0lb6Y0VMtCzxzOIZeHSe1HAuxvo20cCNH2naROmagMo27qpZpET3
	 MUqLbojsE6vSIxo0aBWhbo7BlcSqyJifl+BBgA9IF+3ApdRsOVlKXguxfMwEIMgAE7Wzq
	 RBdqboeKB7kAgX8R2vDBip3Mxfe6JJ0QZjqHNV/oU/9LazT79dl/wDrcYdec2UqzsoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F7A01F000DC;
	Fri, 18 Dec 2026 18:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619054;
	bh=M2s7ll4Dy0fHo+Ug0r4zg0n5HsXATQm1SOFxirA/2xs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MJh8paJhPtrcNzlfYoCTGEPeFqkYh6c0RDSOiiJNDW7h4mnXcUYuywKWBgjCQuAMP
	 H1Ykb8Xddp8ZWOAj9sM5bVLN/XlTgQNNXMknvWh0h16looWm3cysXyrGXZHdgxnoRD
	 fERviLQaN0vLZGRY9VH9aA9cGIpjwXhKelYSjLCRQpw5dQcprMgtlcbA6aANkPWZRr
	 KDjNLLO+w6m5p2sDEKJUEdq1OS/ZnFboiXN9R6odyLa4QPmy0iIdIz3LyOSYrT5TjC
	 YSyPkeoy28wCGDyMUZuGFiFAMXzDGtqIibNg/06QaFmrd4vFlD6bdDSGrH3YTuznCA
	 9ei5FFKXe2R9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A8FFB5545A;
	Fri, 18 Dec 2026 18:37:33 +0000 (UTC)
From: Roland Dreier via B4 Relay <devnull+rolanddreier.rivian.com@kernel.org>
Date: Fri, 18 Dec 2026 18:37:18 +0000
Subject: [PATCH v3 1/3] dmaengine: dw-axi-dmac: Bound the cyclic LLP search
 to the descriptor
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
Message-Id: <20261218-dw-axi-fixes-v3-1-0ef4bc58e0d7@rivian.com>
References: <20261218-dw-axi-fixes-v3-0-0ef4bc58e0d7@rivian.com>
In-Reply-To: <20261218-dw-axi-fixes-v3-0-0ef4bc58e0d7@rivian.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Roland Dreier <rolanddreier@rivian.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797619052; l=1845;
 i=rolanddreier@rivian.com; s=20260814; h=from:subject:message-id;
 bh=NtjfFbSUX+DoSB3axH5nL1MVrornCsmst/gagTRUSm8=;
 b=mzyaCPgNnQKJ4sKin61RwZTIRx9bngmAZyPpFq5fLRgV5OPOKIsE7/ASAqaLk1WIygYzawoKe
 +DMpjFMqAAMBbuhIMcieIa/LHYArtQBYlJ0xuE/ToctwyIrKULQJ15l
X-Developer-Key: i=rolanddreier@rivian.com; a=ed25519;
 pk=C7SBXsDIlarq7BpINqyDL67XV/AGNqNt09NCCpFcExk=
X-Endpoint-Received: by B4 Relay for rolanddreier@rivian.com/20260814 with
 auth_id=952
X-Original-From: Roland Dreier <rolanddreier@rivian.com>
Reply-To: rolanddreier@rivian.com
Content-Transfer-Encoding: 7bit

From: Roland Dreier <rolanddreier@rivian.com>

For a cyclic transfer, axi_chan_block_xfer_complete() looks for the
LLI whose address matches CH_LLP by walking the descriptor's hw_desc
array, but it bounds the walk by chan->descs_allocated. That counts
the LLIs of every descriptor allocated on the channel, not just this
one. If CH_LLP matches none of the descriptor's LLIs (should never
happen, but...) while another descriptor is allocated, the loop reads
past the end of the array.

Bound the walk with the descriptor's nr_hw_descs, as was already fixed
in axi_chan_list_dump_lli() by commit e6b49f8016ee ("dmaengine:
dw-axi-dmac: Fix LLI dump out-of-bounds access").

Signed-off-by: Roland Dreier <rolanddreier@rivian.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 7520c78f55cc..0b27ad4798af 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1094,7 +1094,6 @@ static noinline void axi_chan_handle_err(struct axi_dma_chan *chan, u32 status)
 
 static void axi_chan_block_xfer_complete(struct axi_dma_chan *chan)
 {
-	int count = atomic_read(&chan->descs_allocated);
 	struct axi_dma_hw_desc *hw_desc;
 	struct axi_dma_desc *desc;
 	struct virt_dma_desc *vd;
@@ -1121,7 +1120,7 @@ static void axi_chan_block_xfer_complete(struct axi_dma_chan *chan)
 		desc = vd_to_axi_desc(vd);
 		if (desc) {
 			llp = lo_hi_readq(chan->chan_regs + CH_LLP);
-			for (i = 0; i < count; i++) {
+			for (i = 0; i < desc->nr_hw_descs; i++) {
 				hw_desc = &desc->hw_desc[i];
 				if (hw_desc->llp == llp) {
 					axi_chan_irq_clear(chan, hw_desc->lli->status_lo);

-- 
2.54.0


