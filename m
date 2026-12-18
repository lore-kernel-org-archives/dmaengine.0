Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797619054;
	b=UmT0Rah8yOTfsz5sGUuKGBQtciEz//zZZ1C10YLl9BenMC5ltJxYOwUi1gXLU9dXfe9l
	 Kj3vJoUlebtUxyRvsubLZUSOGiKLOIXlktUdySpFvuVKA7FULxHADcDZ5H7bTY81D9OFQ
	 6BW3Z/NXYkZ4x70xdHVTkWJN+GmoIX3Mz5tpXRM+AOVAuvnjvVs0Z+2wfas6vltb1W8EF
	 ajJY/qVD8uyzEqSWe7xd8OXVxCfvvQs2f844JWrW42PJOC4rZAAxS5QgsgbBG/AexMnWw
	 jiZXj2S5Fy73+PTRbjRwIt2z4Su7nFio7hzcuG81x/GB0cF9CsQP0zt2lvBvsNuHgBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619054;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EJdPLkXkdSE0qbZ6moiOyeiYRe62iwbl39BwZQzFksY=;
	b=hKw1pYMpSs7fv2wfvo/ss44h35QsIB0C/fRvxZsfoYfbrh3Y05PBFQUm6wrnzwONl1af
	 D0t3eiKr2VTSflyiRqd1EEUU/J8oQPKKUXKKWq2wvUMRPcBoICh94xymEELIS9eIGxwLv
	 bEcZWsCCZmFmmLg2NRgexSMdnAYZkEZ0/eLaHcflC3HbTmnhTJ1QCwCfcvfbNTu0XSIzt
	 rBZiahWALQbEFUlvTGKaydH+2F4wpVxrIyC9u7q/802IrvpgvINWC6hYu52nFZF4OWfYj
	 rUQ+3VwGR3Z1QBFRplXAPRddNRmZIt+wnIuX/B7aQVCeOLF2bFN09sG2+zYnM5TdPPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWg90tQX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5E3606A32D;
	Fri, 18 Dec 2026 18:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWg90tQX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797619054;
	b=tpAd/k4mBnUrOmSU9VWyEzPiYbXtg9vLiCrE5BOdT35J4rdcPKZysFBEVq8nPHUmXpqz
	 CLh4OebSRTrEs/nFju7db3bxlylgf7NsxJoqwmtW7KSlRVXjQsmnqE8URybLgBm7+aBt9
	 W6WkvdaWb7iy8giDdgxnWCt76TLdliO5ctRgR6w8Np6HU7HGVw6hGu/xII+UHsx1KwFgw
	 Cvulkf7xHOWW3YFE89za9YxpsTDT/RhwLqTHwJEj+xJ8TlImF4P3fMkt9pUUI5hzUn/O8
	 bq1Pc5VkpLv1z/H8ub02FOpmyL1ruvpuhVDOcw8yBK0rRyiYuyklCXPX2Hv7bbWyqQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797619054;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EJdPLkXkdSE0qbZ6moiOyeiYRe62iwbl39BwZQzFksY=;
	b=RtDpDZbAG0uxUy6TqqPv6ImrUquXgtKAdL5pc63+LkXfHS7Ueg3NrGovYJN0YUO3iq7F
	 QMlBXLMdMIs5jlcZEvxovtXrYuMzPXYKEaMBXdNOyf0cFKqFNzhKvkKfbTdcljaYh8fiq
	 eE5tLaQe14AX/ElR/xZzP83lE0EUenxU/ZDWyliQYvHP/0ZoNZs8ee033/dZ/Y9W1sCIt
	 TO71mHjfuNAyjmBmQdd5hD75fEGT9c8+AO29D+ff8ClzuH2sisfS0SnlosXX4Ymco4KZo
	 CwgesGlpO5D+ddzjApZfmr+7VR469PMIyaMrPMON1Wo0ZuX95cYNvdOjzVOQd8V+9+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 973C51F000D9;
	Fri, 18 Dec 2026 18:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619054;
	bh=EJdPLkXkdSE0qbZ6moiOyeiYRe62iwbl39BwZQzFksY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=iWg90tQX1FajPzzR0zrV19ezD6vwnqozLKzoariqwb19TQcMZIz7/HPLM53a+oH+/
	 5qo7pdnCXBbyRVcSB/wnnEdeSHDwisQGYeO8gSZ8X0T7vCLRSkOVH/pMKBdpUiZysp
	 zlEmSK9LKgUUy9EQE/ZHz+Ed0RTN3hMDtAz7z3N70hvSFSZ46nHnHsGAYc5UAd7//G
	 Wr3SEb8F6EkSm70zpVgZD2RftFCO8cgasiBHkba4xmScd3WDuF/TY8rmTFLADWzFgC
	 ZAfHbX8JUgfB3+qx5ijJvcYvBEAgasGLlZu7zL9u62FCeLo9DDJwuwnjKyuy87yADf
	 4OYh9en2jeffg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E4DFF55464;
	Fri, 18 Dec 2026 18:37:32 +0000 (UTC)
From: Roland Dreier via B4 Relay <devnull+rolanddreier.rivian.com@kernel.org>
Subject: [PATCH v3 0/3] dmaengine: dw-axi-dmac: Fix LLP search, error
 reporting, and error dump
Date: Fri, 18 Dec 2026 18:37:17 +0000
Message-Id: <20261218-dw-axi-fixes-v3-0-0ef4bc58e0d7@rivian.com>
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
X-B4-Tracking: v=1; b=H4sIAF19JWsC/3WNzQ6CMBAGX8X0bE1/oFBPvofx0NJF1kQwLVYM4
 d1t8WA08TjZb2ZnEsAjBLLfzMRDxIBDn0BuN6TpTH8Gii4xEUwozpii7kHNhLTFCQItWqaUqZy
 uBCNJuXlYD8k4nt4c7vYCzZgbedFhGAf/XP9Fnnd/0pFTRqWVXENRKqflwWNE0++a4UpyO4qPL
 Xj9Y4tkG2NLWxpgWtdf9rIsLwbQn8D5AAAA
X-Change-ID: 20261006-dw-axi-fixes-4f066a7d9720
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Roland Dreier <rolanddreier@rivian.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797619052; l=1717;
 i=rolanddreier@rivian.com; s=20260814; h=from:subject:message-id;
 bh=RwKIdU3IKzzvpIm1YjQ7WYvMBtBOwhyPk4AJ/ah0+yY=;
 b=Iqrinocv/TkRCzGCaJabcx4fW/5+gnqXun84EC1WlvEhlrZuLr8FAP6XiVIPLRURETbSgmNej
 C3KG+HNhgN8AGzEDWlFvNv7JZ2UlACUi7jnARV252RX8hTaEM4a547i
X-Developer-Key: i=rolanddreier@rivian.com; a=ed25519;
 pk=C7SBXsDIlarq7BpINqyDL67XV/AGNqNt09NCCpFcExk=
X-Endpoint-Received: by B4 Relay for rolanddreier@rivian.com/20260814 with
 auth_id=952
X-Original-From: Roland Dreier <rolanddreier@rivian.com>
Reply-To: rolanddreier@rivian.com

Jia Wang fixed an out-of-bounds read in the LLI dump in commit
e6b49f8016ee ("dmaengine: dw-axi-dmac: Fix LLI dump out-of-bounds access").
The first patch is the same fix for the cyclic LLP search.

Patch 2 reports errors through tx_result for non-cyclic transfers so
memcpy clients can tell when a copy failed partway through. Patch 3
adds the error type and channel registers to the log and limits LLI
dumps to descriptor and programming errors.

Signed-off-by: Roland Dreier <rolanddreier@rivian.com>
---
Changes in v3:
- In patch 2, only update tx_result for non-cyclic transfers. As
  Sashiko pointed out, a cyclic period callback can still be reading
  the result when the error interrupt arrives.
  https://patch.msgid.link/sashiko-outbox-276605@kernel.org
- Link to v2: https://patch.msgid.link/20261218-dw-axi-fixes-v2-0-aab5b5ae0998@rivian.com

Changes in v2:
- Rebase on dmaengine/next as requested by Vinod. Use vchan_chan_dev()
  in the error log to match the current driver.
- Carry Frank Li's Reviewed-by on all three patches.
- Link to v1: https://patch.msgid.link/20261006-dw-axi-fixes-v1-0-3b319e456d93@rivian.com

---
Roland Dreier (3):
      dmaengine: dw-axi-dmac: Bound the cyclic LLP search to the descriptor
      dmaengine: dw-axi-dmac: Report failed transfers in the descriptor result
      dmaengine: dw-axi-dmac: Decode errors in the transfer failure log

 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 59 +++++++++++++++++++++++---
 1 file changed, 53 insertions(+), 6 deletions(-)
---
base-commit: f09bbc0b0bf9dd8cb3145f2d6d4f7a26130f32e0
change-id: 20261006-dw-axi-fixes-4f066a7d9720

Best regards,
--  
Roland Dreier <rolanddreier@rivian.com>


