Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562774;
	b=3Zl38c86HXbpTfB/DFhu5cj/JSaUO4F54Mm4T2t3aBs3JhqcS6+wal9iAkPyF6KDpgeg
	 5TEsXRea+aFz46NMO4qiZedE7qwP2GfOGK09n5Q4UhY9ZYwkEtRqZqd5j/NlInOG3CYel
	 VLfk77nhG4Dvuof8tNY2irf2fMxY7c3yeVayBfWZ6e4xc95+cOYq8wwjCO7Djyu+L9j2u
	 F2LuT4c+esCy8eXz8te6X3vpb5Juc43W4KU5fd1IZ9swfXYLoeqF/G/KovPusT5u/gbZa
	 Z1zQiAze/OlvAZinTTJO3My9+4R36g7r6A+tpB4vMHDat5Vka+WKJT/i+Zf1IVCfSAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562774;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M2s7ll4Dy0fHo+Ug0r4zg0n5HsXATQm1SOFxirA/2xs=;
	b=wovzlKxT8X7qAiCw7E4MEPBI7dIo0lbXZ/ALBuTBymHba8lxAZywT/PD7z7Cw7wB76Zl
	 fIga3ul6x6oEUpTeLjAM4mR4jz0PSRavPQwmn/9DApYKw5kcv7YhWAndmqMsV5zH6KKq8
	 sx710lsJsZ453/zZHLaS79XM1GqTNJAHyVBNSLy68ecVaTaPNqUFmivB72DfslbU1tS+s
	 TDXHgq1hJOKcrKe2TV3NwDHAYTsiynlOTVGRXxOTBKBCmUOiwiN8Tz3q71qEquKmuh/xK
	 5i9EmOBVfiN17L7VgALo2LtSevfzNZIl7h5rCdp1fXZrlhogpiOT6UcxZril5O0bkxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qxx2jBIe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38F1606A32D;
	Fri, 18 Dec 2026 02:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qxx2jBIe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797562774;
	b=2admjm3N+PfncFXk6wg+c6zraEFTj7L1LOsudNAvkUz6W7nJ7xicxlJzwqj93xS4Q3pR
	 JalxQq9OnY7XT9yHHR4XTCCzCSNvLPhkDKyJuryXPw58mbnEaQkhO0o4xcIlfd7j/73iG
	 L3XvqdqWBAIfcI7soh82g27JT6ALAunTKfccaCo5n+6ZFaaBr4UKPilrxcD8Cn8eK/oox
	 lnlZt1CR9J7qpAN+w/wbffrXDiL45aiOIE8EKDK20sgKBPx4Ts7cQnJJro5ZrWiN5Amvy
	 +1SYK5uB4LKTyyFFnqvhPESoLH8Ddq7ZW4yrwaDYNhnCtxlBr0FZRLcl9W62eaVo2xg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797562774;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M2s7ll4Dy0fHo+Ug0r4zg0n5HsXATQm1SOFxirA/2xs=;
	b=zPfV2LXxz+A3R/gAoB0JzI362NTWF4D/V93d1tM5btd43yoCdxoVRFas+vdVvuwZqT7d
	 ElPzAcYj1xSMOBi9ybxnyEKJ0DF1tWvu+zv5K0+ssj2lFB+2LHz47CEpvGZXgnywG1UDd
	 peKbhHuRUQS1M7kAOzlgoGC8gdAYdD3FcUQQZq7BVarZIg/Oal9J12LZ3/R5BP+jbwV95
	 myZWLGm4A1f9LfMeRKTexGuwyWypHdJMsr+iDJlKI1a96Mn5SILLtEM2UdWMwog0Vp615
	 jsyp7RvJU/s9GSkkMCf7QnDDH/j/8BQdTTi4WaHRb8sWmsHWnuSRo3xQ4r88guCy33Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E49391F000DA;
	Fri, 18 Dec 2026 02:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562774;
	bh=M2s7ll4Dy0fHo+Ug0r4zg0n5HsXATQm1SOFxirA/2xs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qxx2jBIelej1EkJt5qPgqo/FFsa2BA8OdoLxbPqxf+ILaapJp3qmS/gzgtyHOwQRw
	 t28vaYfPERQbCgbj4AGsSAkh/A/XnK0cX/99w2/hInIVNLt5BJrc9VSFKU2xUzWhLG
	 9i7GmUTTxkVevLu2XhZyAVIpcVOdDxtK8ybXv92Wk7feviToP8DmJJAjPy1fwfxP2z
	 2sqCgsf3GHaN9x8+Tvr0n52ILgBnNO5aAuzwvtWnH7DxL1LPuQgT0BYr+yUANTuPwv
	 xL5flrM/F8f/LXmT/MbQ8pFykeIg3YUEE+mG4Q/ckKT6j+j+0ApQM8wWucbAG6y+GL
	 DFZwbY6BPWoXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D5E84265E;
	Fri, 18 Dec 2026 02:59:33 +0000 (UTC)
From: Roland Dreier via B4 Relay <devnull+rolanddreier.rivian.com@kernel.org>
Date: Fri, 18 Dec 2026 02:59:18 +0000
Subject: [PATCH v2 1/3] dmaengine: dw-axi-dmac: Bound the cyclic LLP search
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
Message-Id: <20261218-dw-axi-fixes-v2-1-aab5b5ae0998@rivian.com>
References: <20261218-dw-axi-fixes-v2-0-aab5b5ae0998@rivian.com>
In-Reply-To: <20261218-dw-axi-fixes-v2-0-aab5b5ae0998@rivian.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Roland Dreier <rolanddreier@rivian.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797562772; l=1845;
 i=rolanddreier@rivian.com; s=20260814; h=from:subject:message-id;
 bh=NtjfFbSUX+DoSB3axH5nL1MVrornCsmst/gagTRUSm8=;
 b=K2Bh+P4AvfVkapMQc9zmorXzPgi0j9E2KqocPtq4g+dr2cF+A7QulbCzytT2+7B0HZEUqGX2M
 rAOcTtqnMR0AmebGE5JU66203z8H2mBAwPCO6kD1Mo8tKMbEYwL0ZXi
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


