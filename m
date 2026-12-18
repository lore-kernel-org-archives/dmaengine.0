Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562774;
	b=D3UbuQPzmtdEDqmjbvPGYRnREUX0AgZPTdNg1rLyQoRvEESuDhI5tlSYkuW4uxF+Ze76
	 Kd1uDeYLeShOvSo07WHqeOSmscxCn7oBwZhDSGEgNtkj72XCCulX0CJ0rnI9cqq0LScM+
	 cGlSuatdDCj2Z7sEDxjZqswWt5t0NOv24v8kdHiyWIUDHYpB878fYJJ5AbHHbcUIyUs8Z
	 Eoh+np4X2rH4nr/usOr+Y0xizm5A2RRvuLLArEjc1gFXM4jida/iUabVHoTITaKnNB/96
	 Xmk+zZt17mbPmmv3j8gcbLmLBZhOMfYaZjRbW8XbiZ4bjsIJCiZV1qZxVhmo4Ws9nVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562774;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zYO1n4I1LtiRe/Fw4+OPExqqfG3GoWLGLxnEUuq6Tvk=;
	b=5HGn6TrniSFWCJYI0XeDdp0SjCKwMxCE6Irlidfxq2ENjNMSgkjqP0FvYGwNC8pH++QJ
	 /8QFFMglUMHkDFoKY8gY4JtX7/jCJKyD/YH+BEHRB5B7jwgAK+i1t/Irl6cbLdLl3sydl
	 CE6T09kroCdOqIh2Y+RQwFJDQcPbebICuQhPcAebHlDldjwnxXAhKi3bADHFkKEayhrMN
	 t1ylkdBS2FlFxVSrA/gjfhjy9YBj+6zbmJ1gCI+i27p1tagMjKBECa1wsxZzpAZL6nQL2
	 NzI1g38/SSXMwEHsnINklHpwHsSP2xGWSXqHts45wq+L8P4EecACSwFgmMOn/wfTU8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNf1YZIT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2227606A31D;
	Fri, 18 Dec 2026 02:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNf1YZIT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797562774;
	b=AccUuXE0X2t/27A6gkg1yopb08KgHsORG4jhHfY6wZ+EbzLqhZLpSqHPOn9q6RDWaDZP
	 eJu7BwlyVsoniDP8DMkzuBcOb/wWmhH1/P5p0UQNP0y5IcKn1lILilD+inQruNWxKd5Pg
	 bSWrqonCtp1Jk1uQAowsmVKWGrZCo5CW62iKTWw5EuF5jcclAmgqWvj4swMP/24uVexFb
	 QtXKCt0ThKzvD2Ac23h0TgLVmgJvdwhE8+R2hsTEUyYRteQcGGqMTaIbkb1QzC+y9mzNT
	 LS8Sk/7LoeUV/ghdEwC6FxOLAxZot2LyIpgu+YFnABdPwVOvQ88E5Gjrzuod7sZy8Zg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797562774;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zYO1n4I1LtiRe/Fw4+OPExqqfG3GoWLGLxnEUuq6Tvk=;
	b=qa5PaRMvjBivjBn7qJ04KsNoj7rylWEemqFN4tg9xooL7mv29/sWlZNV2oIwhO0rpO+h
	 /j+VtSEkV+GLS3rRU+NRVksOBNXaJbeJ8TsxpL0u031xB1fSElRxfr7xd/bxSgK65ArW+
	 GurpTNapW1jdYsMLEUXdHRi6Z4fNXdCFMkg0VbQ0yLuT9o3PVtaYRr9VR+r7A+/Ndpiha
	 losF3MTASrYfE9upsPVvm3IdIowrOYNP2ybLHbyJup0uQ6T+KnADMJnpcFdyKqsKYw2N9
	 LK3bTQh/jx2IDKCb8vG2ismQw4NF+OPjqitmuJoYnRnnrLgdj+IKkKSTkmA3TctMIyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2913F1F000DB;
	Fri, 18 Dec 2026 02:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562774;
	bh=zYO1n4I1LtiRe/Fw4+OPExqqfG3GoWLGLxnEUuq6Tvk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XNf1YZITLQLprMY97geyrobAg4q4nhH74QUfIvn2YWntqSaK4ZZ5uYCMwcAQFPgE3
	 Exw960drpWTdlcBC5pMZDQPGkBQd0McIwQwaRz7OGOKDv45EC9Wyt7sSvqC4z8E9Ao
	 PSlJHnZmMA0KKCrdRFCMUItjL10zqS0BlE6UY7N0JV6JKndVTD7rdmD9ksbTIMyX24
	 uQ8OoR6YMDW50c6f9a2itmyMmN+eXSCVRmNI8gLP6KasWUuY5aGBR2uWXcT0g+L6fQ
	 DW6kR72FLJdlJ72Qk9QFuU7N4YylYdYwKwFE9CjBb5d+mfPpKow/O3ddfnFHRPWre8
	 zmvfV5gjqA4mw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5F234265F;
	Fri, 18 Dec 2026 02:59:33 +0000 (UTC)
From: Roland Dreier via B4 Relay <devnull+rolanddreier.rivian.com@kernel.org>
Date: Fri, 18 Dec 2026 02:59:19 +0000
Subject: [PATCH v2 2/3] dmaengine: dw-axi-dmac: Report failed transfers in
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
Message-Id: <20261218-dw-axi-fixes-v2-2-aab5b5ae0998@rivian.com>
References: <20261218-dw-axi-fixes-v2-0-aab5b5ae0998@rivian.com>
In-Reply-To: <20261218-dw-axi-fixes-v2-0-aab5b5ae0998@rivian.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Roland Dreier <rolanddreier@rivian.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797562772; l=1497;
 i=rolanddreier@rivian.com; s=20260814; h=from:subject:message-id;
 bh=9vt8540uZXEfrl3eGFgDgWKamsf4Pg5uWysNOZvb9Ro=;
 b=jJ04Eby0Kha/LYv7TXjukdJvVRq6uahDez3B9wPphwQhxjYZZj1IyBqdJGJWJCGRso3VGK4jf
 IiBd/lgE1mqAS3xHR0LkhGtzJd1TagsbghYo9YwHO6RSWqn3ac9fyvV
X-Developer-Key: i=rolanddreier@rivian.com; a=ed25519;
 pk=C7SBXsDIlarq7BpINqyDL67XV/AGNqNt09NCCpFcExk=
X-Endpoint-Received: by B4 Relay for rolanddreier@rivian.com/20260814 with
 auth_id=952
X-Original-From: Roland Dreier <rolanddreier@rivian.com>
Reply-To: rolanddreier@rivian.com
Content-Transfer-Encoding: 7bit

From: Roland Dreier <rolanddreier@rivian.com>

axi_chan_handle_err() completes a failed descriptor without updating
vd->tx_result. So clients using tx_result always get DMA_TRANS_NOERROR,
even for incomplete / failed transfers (bus error or other reason).

Set the result so a client can detect failures:
 - DMA_TRANS_READ_FAILED for source decode or slave errors
 - DMA_TRANS_WRITE_FAILED for destination decode or slave errors
 - DMA_TRANS_ABORTED for everything else

Signed-off-by: Roland Dreier <rolanddreier@rivian.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 0b27ad4798af..1ca0a9e47248 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1083,6 +1083,13 @@ static noinline void axi_chan_handle_err(struct axi_dma_chan *chan, u32 status)
 		axi_chan_name(chan), vd->tx.cookie, status);
 	axi_chan_list_dump_lli(chan, vd_to_axi_desc(vd));
 
+	if (status & (DWAXIDMAC_IRQ_SRC_DEC_ERR | DWAXIDMAC_IRQ_SRC_SLV_ERR))
+		vd->tx_result.result = DMA_TRANS_READ_FAILED;
+	else if (status & (DWAXIDMAC_IRQ_DST_DEC_ERR | DWAXIDMAC_IRQ_DST_SLV_ERR))
+		vd->tx_result.result = DMA_TRANS_WRITE_FAILED;
+	else
+		vd->tx_result.result = DMA_TRANS_ABORTED;
+
 	vchan_cookie_complete(vd);
 
 	/* Try to restart the controller */

-- 
2.54.0


