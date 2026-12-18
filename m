Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797619055;
	b=nNtpCnYPQn0c38B/ulnNy/jse5Z0SaPspbTRMlSEi7VGB/y167D9cC0NdvtQ1VqLeF1P
	 ecxoG3Sfdbp3BqSM11j7jQR93vO2QMb1yqqXfSmLHID9OWwtljQ6egmsOdNrw5U0ir4La
	 lJCgXGf1ZceJRFboFjfth0pkflFWaQ7vROxsg5o04WDu4B3C4vW2xz9rCxlyvazpTxp1f
	 J6Hk3HlKP73Rhd5IoFQCnjL9jC1ckrNRKWXDSM+TaIXryTkB5tKDaUO994lU+0MJivOg8
	 rBmPy6GOLEXcC6PELFuQACMnJO+6jiDOBFy7jseZTNuF2CcW1yU7l1Y5wFRhTVIXV2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619055;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0fySs+NmaGoyg1vuBlAlXPCwTOr3fo/s7dQvGzdbHm0=;
	b=CO3kik/wJ3hHHnBlV9KBLBSiQC5QsE7EBcIzBI8B0rzWIOVDQWBxkCQP08CLr//3O3Ao
	 qwmG+LrIIYRiC0mjm1sgtxsATreAo81uGoZQz04FYU2t+9LbtbjMH1gQl9GfXbsDiHPRX
	 RnmH46Cn/s1UdSQJz92I8KKno1LYTRcC02armlyH83M2JiH/bkgcpIowCGEzRf+nrC+V6
	 lHUmJYG86b/swOc1BF/1w+SN3a04DkqfHJ2vgVbFr8fPb8UuPgCRWBhtatM0TxtAxXAt1
	 M1/BbEAUqK5jS77/QsOGbSRrYnyn4GcWZ519vyT6AqXkDu+VYl+m8bWmHS7gzjRgsZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYaQLOxI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DD7606A338;
	Fri, 18 Dec 2026 18:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYaQLOxI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797619055;
	b=ZuA0E/iGQQ2+xpAa1VFpnwM/T7iyhHjSAcwL97MeEKqtWfWn1mOa7KKrEsFzkipj5Ktc
	 Mvm5sFBeYXVFziDB1ibz9P0Ne5A3mcBix2pybyFH79EXWv+kgOl0s35FTfsnQXkL3nsPN
	 YHD8DaiUJ+zieRUV++kcvnnMVzgRqBFyv86xQ+G1antY1VLqPfv8dOpbVFi8nE3+s5E18
	 wcYv0vBHxlCuLxSgHmS8B87mk4YUfbgLfHowX3skJGcAnbd6q7OPCZnU9ArCknsHOpJSO
	 k1j4ISmUBGCz5yPL4veyzm/1tocDp2pVKQ5MP0Pe4WDCapDvZOQmONklzrrywM0dqrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797619055;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0fySs+NmaGoyg1vuBlAlXPCwTOr3fo/s7dQvGzdbHm0=;
	b=akdBPXXWGwidicVTMgEVf4ckv1OOR6if0FXB935N4iWsAFXWEGQp4knGf2/o2OQrUwke
	 fmqcjDu2UWxEfXuEiVboANMtCnw+Fzoa/g6np+dSdGCU35r6JAsBVabqteM9S2GVb5D8s
	 D/2IWfowO6K8xecSc2VfSoVJS6Rgnb7HHyvmErE2LMmrnGRv3KvM1yQIwAQrf/jOTaJLe
	 m+20LE2/yaGD67TPz88U2eyo1jkmy7nOF3gzOR90zkS70gv4ayYfmGeudhLMQQd1s9qxy
	 TJ5v/gDtV0gqWCGtSoOIBkX3D2nB/a/W17rxJnD7+rv/wzd9Yy47OlleEWKYojW8oRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7F0F41F000DA;
	Fri, 18 Dec 2026 18:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619054;
	bh=0fySs+NmaGoyg1vuBlAlXPCwTOr3fo/s7dQvGzdbHm0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NYaQLOxIxKucJgRguxxyhtgUQsjzMkEFwJcjqErV9lhjoMVm0hiOISg4ZnA5omHvP
	 njQSgC7dlZO70HObaXoacGrvIhzomJxbQRYvLfDSO7uGOEX4P+2JiqXvrFeO3mlpwJ
	 jlvrK3UttWcO+9iXoEyrN4MRv9sIjC/d18k3nAzWGBTIN3OYhy/zl9/bhvDmz+zBLW
	 Kmrh14ALOydvTK4ktA34S3XR9b5PTEJZv9VObe3Axn334KpV62mN/pZYsf8kxhUvKn
	 mhYeRGiofHCJCrOSuHQe12uy39P6QRTUhwSdvK8blAUY14vS5WTh2iq9dsNpuaR3J3
	 2Imi5XUrt3hXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 022A655468;
	Fri, 18 Dec 2026 18:37:34 +0000 (UTC)
From: Roland Dreier via B4 Relay <devnull+rolanddreier.rivian.com@kernel.org>
Date: Fri, 18 Dec 2026 18:37:19 +0000
Subject: [PATCH v3 2/3] dmaengine: dw-axi-dmac: Report failed transfers in
 the descriptor result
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
Message-Id: <20261218-dw-axi-fixes-v3-2-0ef4bc58e0d7@rivian.com>
References: <20261218-dw-axi-fixes-v3-0-0ef4bc58e0d7@rivian.com>
In-Reply-To: <20261218-dw-axi-fixes-v3-0-0ef4bc58e0d7@rivian.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Roland Dreier <rolanddreier@rivian.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797619052; l=1805;
 i=rolanddreier@rivian.com; s=20260814; h=from:subject:message-id;
 bh=YWLDmJF9I0dis8p+SwnFj8fh8isBXKTv/CY8kb0F/yw=;
 b=midJvHphIoD8LaFblPVXPrLFTspTs++eQeTlg2+cM/laTPayZFT03rE9ACWljWdNpDFZSuZsG
 G4MhX4u3j2aAt5hdGQ4K79HqSIj4DN++SLBJHY4Ra16+fm7s+6QIB+B
X-Developer-Key: i=rolanddreier@rivian.com; a=ed25519;
 pk=C7SBXsDIlarq7BpINqyDL67XV/AGNqNt09NCCpFcExk=
X-Endpoint-Received: by B4 Relay for rolanddreier@rivian.com/20260814 with
 auth_id=952
X-Original-From: Roland Dreier <rolanddreier@rivian.com>
Reply-To: rolanddreier@rivian.com
Content-Transfer-Encoding: 7bit

From: Roland Dreier <rolanddreier@rivian.com>

axi_chan_handle_err() completes the cookie without updating
vd->tx_result. A memcpy client gets DMA_TRANS_NOERROR even if a bus
error stopped the copy partway through, so a client has no way to
tell whether the whole buffer was copied.

Set the result for non-cyclic transfers:
 - DMA_TRANS_READ_FAILED for source decode or slave errors
 - DMA_TRANS_WRITE_FAILED for destination decode or slave errors
 - DMA_TRANS_ABORTED for everything else

Leave the result alone for cyclic transfers. Sashiko pointed out a
callback for an earlier period can still be reading vd->tx_result
after vchan_complete() drops vc->lock.

Signed-off-by: Roland Dreier <rolanddreier@rivian.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 0b27ad4798af..d59bebd36dae 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1083,6 +1083,16 @@ static noinline void axi_chan_handle_err(struct axi_dma_chan *chan, u32 status)
 		axi_chan_name(chan), vd->tx.cookie, status);
 	axi_chan_list_dump_lli(chan, vd_to_axi_desc(vd));
 
+	/* A cyclic period callback may still be reading vd->tx_result. */
+	if (!chan->cyclic) {
+		if (status & (DWAXIDMAC_IRQ_SRC_DEC_ERR | DWAXIDMAC_IRQ_SRC_SLV_ERR))
+			vd->tx_result.result = DMA_TRANS_READ_FAILED;
+		else if (status & (DWAXIDMAC_IRQ_DST_DEC_ERR | DWAXIDMAC_IRQ_DST_SLV_ERR))
+			vd->tx_result.result = DMA_TRANS_WRITE_FAILED;
+		else
+			vd->tx_result.result = DMA_TRANS_ABORTED;
+	}
+
 	vchan_cookie_complete(vd);
 
 	/* Try to restart the controller */

-- 
2.54.0


