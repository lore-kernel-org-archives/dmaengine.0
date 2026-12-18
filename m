Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562775;
	b=AqjlA59GghdgvTWqioC2EtXV9a7IQcxWb2QvlyFPZ4LumJJSOehA4DG84q6xV8fzdb8x
	 OxQiFgaK4sPVrTUyGBjKTZMg9PClwfEq5Lpdx/6dlN9Bxvh4CsZPoNBuKIzYSEfLLApsr
	 nie1/iXh2fVkKlUg/XvB4M0FwZtPO14mmX1opXj8cbEkYnTgqYPaJIjPJcFZUdg4VyGcb
	 t4nHzYHnuYRMYAndbklRkylrYDwRqnntqKumK/ccWbP5kfApe4IXgP5/BY0ihUI1png5f
	 +ThibhXqUnNCHU7n/aQT51IyO3GIbivphMVLAxfpbC0/sHTjfOudq9ihWcmIBeeyO+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562775;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=plHWBsmUV5UwGJNqXCd0XErI0ySRecSsTdCE4SehVk8=;
	b=AWhoU5JZcM+Ok+nY8aSWD8uWqadBA83mojlcj/1AhS9TjpX2Ei7ELAJ9oX7IJf4//d8o
	 /5Hld7/V9b7zD4e9TbY6q0SWfNhSRbSrttsyiFQnyAoJOZ2rUmsThOwvZqR2rzeGRqA/y
	 cFcyD0K09jnuK367eIylSGZum+K84DZDZ3sGxAIM1Wqg1dRePgr5fe5w24nbgXKYbEvOU
	 bjD3UkYf0Lx6kIMVeVOH6jrSlX3BJiR8JyxI//e8/Z4ytJBUjYAbc2NuKj79nc+y0rpSo
	 0f+N6YCxMXpZEoR+vrAVDlFkC63eqOaAbB58W18M+E/3ADyDc2he2jUA9nIJVj1tm2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fNO/he/s";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DC1606A33D;
	Fri, 18 Dec 2026 02:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNO/he/s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797562774;
	b=xMOKdyLy++zUuxHDKss9smGF4W8KxW9Y0K5jNANzzFWxGsVtZj11fPxN9M4T3jnHNbnx
	 Na8EXVfubAIxlCuNOmpJ9xOTAbgmNBGuRK3qjXytR6YS8NEQQLNUxo+4A58yMOZ0+uCZr
	 yt2OlGn5CbjVI5Pf3uIA/jJGpJge5+OhhszRvCkpCz2wnXqEzg8kRqrXmIO6XKcSF+QAg
	 ti/yRv65gtGcvHIP9Xncn0ysjO6ZW4I4hnSalmO/14FC3f43iGXQzzfNJzoJsOW1iIO6p
	 bwGRHHHo39H+ZcmG2olPTl5YOHBQ2QnSxEpgiJ6VEUbtT6YpBBLnmGQnso88p60wu7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797562774;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=plHWBsmUV5UwGJNqXCd0XErI0ySRecSsTdCE4SehVk8=;
	b=kLkmV4kdU4qLExsXexdyesO1JGidl7xgp05uaS4Bis6bFhJVOhVZaOUAZ3725hTcstth
	 QgGLiU7mBvxyuQJGwlqsjB/ppOZhDbt6OUUGqO2mfheoirnBfK0Mwo4b56D2lBYpJ8WZ+
	 +y8Qw4e0Nv+jWmC2r6n9AmVRUukT3zEs3G66S2ZO7VV4I01L3uCv8r8whd6BH5bgQ4DBJ
	 borpdMsV5hzXsXm15xAwQ+dHKQdgbS4+W+InCk3FRVqg3zcX79citlXN3OoRrx+B9JTCC
	 4HeP1PP2UlXGiUKgUIBgFeK4g0/QTt9NByn2OnXzrzMgZKLOi3To2aLCf7fOEDTjenA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6366F1F000DE;
	Fri, 18 Dec 2026 02:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562774;
	bh=plHWBsmUV5UwGJNqXCd0XErI0ySRecSsTdCE4SehVk8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fNO/he/sI8VhV/Q/OA8LVn2Vb9cpNFpngYhKAOvfUjdyPYv6YTHElnJtB44Wk6Lg2
	 CxQozFPMWRkLYfaFjEVfyG44LnQBigajOpu9ueJd8/l035aVBCrObkoDokFI9G9og2
	 wfNLpOmoFxW7a7B48u0vJCowerpmrvyKYPMEe1cVlm5UJ+Cl4dKD4thgbBQx2jO/A/
	 e9I/St3niW2Uoq2edGjrBvwXAkkx0IuR3K+ppwjA127Sd3OBWzx2RusCe0cB08kMzK
	 8+8Qa3MgK/p/dpoMWeytUiuZTdp2reAQ+cHL3a9/IjncJXbtjjibabTROwXaOH7P+E
	 hu2o6ULDgMfSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD67342BDC;
	Fri, 18 Dec 2026 02:59:33 +0000 (UTC)
From: Roland Dreier via B4 Relay <devnull+rolanddreier.rivian.com@kernel.org>
Date: Fri, 18 Dec 2026 02:59:20 +0000
Subject: [PATCH v2 3/3] dmaengine: dw-axi-dmac: Decode errors in the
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
Message-Id: <20261218-dw-axi-fixes-v2-3-aab5b5ae0998@rivian.com>
References: <20261218-dw-axi-fixes-v2-0-aab5b5ae0998@rivian.com>
In-Reply-To: <20261218-dw-axi-fixes-v2-0-aab5b5ae0998@rivian.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Roland Dreier <rolanddreier@rivian.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797562772; l=3938;
 i=rolanddreier@rivian.com; s=20260814; h=from:subject:message-id;
 bh=y64MH0z7QTO/R+BRJ7oEHh8bEvNkRyaYMpbjhfBHfMA=;
 b=s0cQPkgInOUIGeC5g9tVU/uA40jQnCVcv3/FcD9mqkCFAt7Vbr0hWlnhh3YOx81XZEiKRuH0X
 0ntFK4Y9PV9C7Uhhp5qQb3OCZnwyM1y+RyGka4qNBnECO36G/Zw7A72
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
index 1ca0a9e47248..b084e10a3325 100644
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
 
 	if (status & (DWAXIDMAC_IRQ_SRC_DEC_ERR | DWAXIDMAC_IRQ_SRC_SLV_ERR))
 		vd->tx_result.result = DMA_TRANS_READ_FAILED;

-- 
2.54.0


