Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562774;
	b=uq+13RW6gOwZBqduwU7X5bBBZ2e9J+R6B8EoMTWd0/iwUROqyH2iHpU7l25egCz7g8kv
	 +a8Amj8dWjNGRm2wQebLVbKAfrol4uzA9Yg64hO10Uf/3w4YxRu2Qf85WcHyEmeCu5mea
	 pM1gTTTPtV9n1Vd3vBthjhkGnwPNigEsGYA/sFfIYEeMlgP/fA0LiLAsiT5hOMmNJKhwb
	 sPWTUyTDZ8WXbQcCDcGD1B/ES42+4XPlKfCkKQvdU7Q7tsGhkgoxEykrqfkWjsICMLEUz
	 KhP4eiAn4m9adYt6p78bEPSJ6Se02cZ3Ad/be7BZDWzDPB0CF/mE54XsxU4oZ0kNj2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562774;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=y+8YWQCilKRxn3qBj/rFdxFjellXRpuZKK+XEj8s8t4=;
	b=YeLqFnSjunAyIRztQ1SAlqZkclv4ewt6MhQM4/dv2jRiO+BZLW+EwkadqL3rSgqDYQ9Q
	 mLXEl7KrlrY8DINp3o5Gcec9Ft+9cb6OaWQxQpSFQPS0xdug4L4gLhKlEQMdbegYiWoyT
	 3EkZ59wmU1ImjD8SJspwBEwY/QrAb6OFxqO2tdbUwoBzjPI+R4KniRy7Rrq0ics6F44yU
	 Cx0pVBn1eFgUw0r6TlPezGILE1xWvpMKTIbkaXK2CSp3HpmDe3gTfBtmtSqDuS0eGnbnI
	 hcGq7gKPoblpZajq4eqjbk3le9kcrR1BKOt/huDeeGNjbrEKfbZk7RuaBqcKoK3PoJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCYkOgg5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2998606A32C;
	Fri, 18 Dec 2026 02:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCYkOgg5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797562774;
	b=HwSYc1qcSFexNcxJ9bYmleqnUiYLo24xDu5qpb5/3uYqIruG4Ka0MPtBU2waMevsDb3m
	 ux3FoBHtc4tBxepMeh2q1ddzbFYh+QarWeMv49Wq/xZ8hbAusVd17ricVI3O5iUgghDKF
	 mnWziqYe7pGf8He/kzv3AmAVcuyycEe2xdMStqBDYL5rHr0PBHhEXrKFo+vi3f2G3TeWM
	 221lLjb04CZv0qDam4Y7l2kGR0Wij1WtU6ceAIJb5xohNYxyvmMvCORbRx2rxlnxhh9C4
	 c3WJUAwbshGDwO9jGJPYthb5McaEWGIODHH9v/0rUgIgpuHZrVZq3mepBd45u/YX4Ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797562774;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=y+8YWQCilKRxn3qBj/rFdxFjellXRpuZKK+XEj8s8t4=;
	b=Y8UvvtmUd0Nk0Y9B87NFlSEHvjFTad7MbaJqslBZjJipQfAIwV73YTEX8NviZNiBZhJi
	 H/XG3+SMy9oykUScZGBlgXS/oHeVjIcNuf6WtDyyLMpGhOn9WH7RtuXXy1YEAojJT4WWg
	 3jxRRaTAv2Cdci+8YkB3X/mr3ojxFg1Aqpo4KS+jXjLg0gREX6W3KExYYyyELz7acw1Sr
	 w681prVq+ROzHm0r5d8QDY1w5eOy+sQTMNq39Sc2TtX4nHZ21gy4xXOgUn3ooB/MjyDto
	 h/UAKyQAoqsSaAb1LiH/Tcol851mAAJfg7JxzAVd9rT2Id+B6HAYuE/nXibwv+FDKQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4D0F1F000D9;
	Fri, 18 Dec 2026 02:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562774;
	bh=y+8YWQCilKRxn3qBj/rFdxFjellXRpuZKK+XEj8s8t4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VCYkOgg5sunXue/y7Rj62u9MSlPSJ3gzxM6Fca7q7BzLMIvwMf8QhLW7hLkziopDe
	 3MVcnxS2cPQB/A2QJleK4XWVDhsChekHwXTODd7yUoj006IEYobLd2vbzguq9ZNSoH
	 h5B0ImnKqlQ12VUwWb8hB5nwe+IyPJsHqomgbdr07MfBkrE9QzTKRnY2l1krvuNnZp
	 LKYPBdepAByWnoNfKW2F4TXa7EvPCQ8vFrLiDS+UF0wTfM6nPmdJd2cbKCfowFbnjY
	 H315p1O9Bkq74b/t6CKLWkaJ1OMp+NWCgtQA14ChZr+fAbT3qatCfBoNcBJG6BUAXf
	 aDOQ5pcyDmKAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26A0742649;
	Fri, 18 Dec 2026 02:59:33 +0000 (UTC)
From: Roland Dreier via B4 Relay <devnull+rolanddreier.rivian.com@kernel.org>
Subject: [PATCH v2 0/3] dmaengine: dw-axi-dmac: Fix LLP search, error
 reporting, and error dump
Date: Fri, 18 Dec 2026 02:59:17 +0000
Message-Id: <20261218-dw-axi-fixes-v2-0-aab5b5ae0998@rivian.com>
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
X-B4-Tracking: v=1; b=H4sIAIWhJGsC/3WNwQ6CMBBEf4Xs2TVtwZJ68j8Mh0IXWRPBtFgxh
 H+3xbPHl5k3s0IgzxTgXKzgKXLgaUygDgV0gx1vhOwSgxJKSyE0ujfahbHnhQJWvdDa1s7USkB
 Snp72IBnX5sfh1d6pm/NGbgwc5sl/9r8oc+/PdJQosGxLaag6aWfKi+fIdjx20wOabdu+DAXit
 rsAAAA=
X-Change-ID: 20261006-dw-axi-fixes-4f066a7d9720
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Roland Dreier <rolanddreier@rivian.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797562772; l=1311;
 i=rolanddreier@rivian.com; s=20260814; h=from:subject:message-id;
 bh=UOg95IlcR2KthjSRIFEwFUPnO5qfi8kj900ZoMvA8aE=;
 b=/uDrqSEnOnujGXmPgwWuZFPaPjW2Dp09LIMxq2uSl/E/p+TdnR4Hqw/EelTpGS41Y055tf/23
 uiJPMRBY51CBWhmF6n3Wecic+98V8K6VvBUCC43t39hnGnwchXkGV1v
X-Developer-Key: i=rolanddreier@rivian.com; a=ed25519;
 pk=C7SBXsDIlarq7BpINqyDL67XV/AGNqNt09NCCpFcExk=
X-Endpoint-Received: by B4 Relay for rolanddreier@rivian.com/20260814 with
 auth_id=952
X-Original-From: Roland Dreier <rolanddreier@rivian.com>
Reply-To: rolanddreier@rivian.com

Jia Wang fixed an out-of-bounds read in the LLI dump in commit
e6b49f8016ee ("dmaengine: dw-axi-dmac: Fix LLI dump out-of-bounds access").
The first patch is the same fix for the cyclic LLP search.

The other two patches report failed transfers to clients through
tx_result and add the error type and channel registers to log
messages. They do the LLI dump for descriptor and programming
errors.

Signed-off-by: Roland Dreier <rolanddreier@rivian.com>
---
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

 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 56 +++++++++++++++++++++++---
 1 file changed, 50 insertions(+), 6 deletions(-)
---
base-commit: f09bbc0b0bf9dd8cb3145f2d6d4f7a26130f32e0
change-id: 20261006-dw-axi-fixes-4f066a7d9720

Best regards,
--  
Roland Dreier <rolanddreier@rivian.com>


