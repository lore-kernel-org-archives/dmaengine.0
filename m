Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937201;
	b=oFSOS17VOLqkyNfZcguPD0CUhzJalcOd1fZp1jikYJyjQR5AGnaqSKOUq7R3RtIA/blo
	 jwsbcijg1oQlzGYSYgq5LXB639GKtOxQihziEUTJbAiHU3XUhmReALcM+ZohqkJlBjqpp
	 OOCIuFIpIdbLjCUnv1G+KET5OJTcOssjJZIMh/tM26lCi0ETGagIQukZRmyE+XLGYZaz9
	 +HwN9HJmPDuoMGPqfOWNv4IJjzejc/3R0xmEIoKnnlUSWOTZqjZepfxCAcUTRW9mdwJ7F
	 c9gGlXt+8rq/zg8UshJPfJ4nBVDex2MtUvazvaN6bYPAJJ5S1Pz9hvYx/dsb5YAmSlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937201;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e4h9dJRo1KCpq3GGhX2nOVS5+4aq8GjEvkIm/hCf1vw=;
	b=06gMevKCFbsJm3l5/fgN2FqWbCAKNl+lPePOia3+V1FTWXKzaUVC4XDT4B0c0emqfCnn
	 HXl3kNuoW+kP9yls4CEJJw2+b/afbiejvO8UIc6e5irxCzUb7+23433WODRj4/DaAKEdI
	 hf8rrkDfyZp0AfzJNpPwhwJQ61VAcLN3nQ7/5AfIvQ9mUou5yYts/9lEg+OzY+h/Lv/up
	 sV1b7E6yCrbmU8jK7HcaRrU4erYTIMxp4MPHrn9IduJQ1HxW419Wl5Ef9u1Y5dEt1gARx
	 Z+bGQsVnfaDRqfc8RbAVc3lmLVEGW29DMU4AycaXIZ4JrfgM7BLsDbtdpP1w6/lTrPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=tLH3g+nK;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=lQDUZZRv;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45CE606A339;
	Thu, 10 Dec 2026 21:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A45CE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=tLH3g+nK;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=lQDUZZRv
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937192; bh=e4h9dJRo1KCpq3GGhX2nOVS
	5+4aq8GjEvkIm/hCf1vw=; b=tLH3g+nKUapEx5J7GeN8QcMDd5gKBwiWHkh9VsKIJQMmAZ7BFH
	oPdP//2QLqf62Xvuz7ei9I1dJznsrzeexYAw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937192; bh=e4h9dJRo1KCpq3GGhX2nOVS
	5+4aq8GjEvkIm/hCf1vw=; b=lQDUZZRvyk9fXu9NuT0nqgLt2uazs8RnvDjPa4/XTZVynsmRfD
	V30g5ir1G1ClUIKZ4pZ3lfmQbHrV8bL90cEvzZXVgIikBFRArz8N1kFjCtSai9OF9Fy7DNlMChZ
	myX1LVEOLMM6gwhLSkgUmveO+qM4XJlbEbzlDxiO0smXchpfFJfSci9E5Cgjqf0YZkQpldV71a8
	s5UvC1CrjoHsJdyCU46mf6VzAF6FKH6Fz/1ap0zyQXMrg3sinZHb7zgq6o8Yb3Lj4vjobIYwy8x
	AvYzz79HWTKg7f2ran+H2vAKmA3mjw66KrzBkiuaMdUX2tthtgym/UYTw2lQP4tUM3Q==;
Message-Instance: m=1; h=sha256:AQpUn+tuHa0fzBDQ1wRqGt8qv3Q7xRY29qfkSCog
	1rk=:+OAQRvFaDkdtuJKXsZI7VoODdiER0tXJlpgge/Ldrng=;
DKIM2-Signature: i=1; m=1; t=1796937192; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+,PHJkdW5sYXBA
	aW5mcmFkZWFkLm9yZz4=,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PHZrb3VsQGtlcm5lbC5vcmc+,
	PHNraGFuQGxpbnV4Zm91bmRhdGlvbi5vcmc+,PGxpbnV4LW10ZEBsaXN0cy5pbmZyYWRlYWQu
	b3JnPg==,PGNvcmJldEBsd24ubmV0Pg==,PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PHJpY2hh
	cmRAbm9kLmF0Pg==,PHZpZ25lc2hyQHRpLmNvbT4=,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5v
	cmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWRvY0B2Z2VyLmtl
	cm5lbC5vcmc+,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:42SmrB+B7HPEQRTVA9ZCcpH+HDhWeHehF9dI7FYD
	GFtwcEjeYwwSJXpWwnrlJRCi/F8TxJ5zvLHLJA7aHcAeAA==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:sRGg4CpP0irRfnerXGi4+e8a5hDAOUYf3owK326whiK2Z6ql
	QjPTn/U7iY6oWqeNj5g5dFlezwvsYpI3CJNDWNYYmex+A+2NsmcYRlBHb0zWOC6Y/m4eYeU8
	VCJ8iXUABDpehBNDZ0KIih9GmoDvBBlYWoTsWzrm3/R40O6H1/PJCrfdyhPbB7fNWscrrfdx
	MTXT2GQteCsF39qSKNOBOuQW07V6WfcLXKWTvT/V6VpkhbZrANkE7aB6QEk9dobNoITrpd9C
	1zdWQGUVvAr87t20WoaJpWCf+E1OEnlQTwCeTjAHXpo7aYrk//tsvj5JEFzwTWh806NrhKCS
	UF4ApA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:13:08 +0300
Subject: [PATCH v3 3/3] dmaengine: drop the DMA_PREP_CMD flag from the
 generic API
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
Message-Id: <20261211-qcom-bam-dma-immediate-v3-3-16e37f15a672@mainlining.org>
References: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
In-Reply-To: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Nickolay Goppen <setotau@mainlining.org>, dmaengine@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-mtd@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937189; l=3081;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=+OAQRvFaDkdtuJKXsZI7VoODdiER0tXJlpgge/Ldrng=;
 b=MwpwP4lAsjss055KoQVjOpOECKR/7t7OEOcEx6mh8iVTNNeI0ZGA0GbMwzQMDww/Oo0W6cD+S
 NyBU8Y6JuWoDqp5/gQviyJsuK6TZgnc+CJjKk1ZYBuW6X317VjCG8/D
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

DMA_PREP_CMD told a DMA controller driver that the data passed to the
DMA API is command data, requiring a controller-specific descriptor
format.  Its only user was the qpic NAND driver talking to bam_dma,
which now uses the driver-private BAM_DMA_PREP_CMD flag anchored at
DMA_PREP_VENDOR.  No driver uses the generic flag anymore, so drop it
from enum dma_ctrl_flags together with its documentation.

No functional change.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 Documentation/driver-api/dmaengine/provider.rst | 10 ----------
 drivers/dma/qcom/bam_dma.c                      |  2 +-
 include/linux/dmaengine.h                       |  4 ----
 3 files changed, 1 insertion(+), 15 deletions(-)

diff --git a/Documentation/driver-api/dmaengine/provider.rst b/Documentation/driver-api/dmaengine/provider.rst
index be47852e5a0f..eb1027d15235 100644
--- a/Documentation/driver-api/dmaengine/provider.rst
+++ b/Documentation/driver-api/dmaengine/provider.rst
@@ -602,16 +602,6 @@ DMA_CTRL_REUSE
 
   - Terminating the channel
 
-- DMA_PREP_CMD
-
-  - If set, the client driver tells DMA controller that passed data in DMA
-    API is command data.
-
-  - Interpretation of command data is DMA controller specific. It can be
-    used for issuing commands to other peripherals/register reads/register
-    writes for which the descriptor should be in different format from
-    normal data descriptors.
-
 - DMA_PREP_REPEAT
 
   - If set, the transfer will be automatically repeated when it ends until a
diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index 470a6c1e555f..7e2cd8261588 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -713,7 +713,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 		unsigned int curr_offset = 0;
 
 		do {
-			if (flags & (DMA_PREP_CMD | BAM_DMA_PREP_CMD))
+			if (flags & BAM_DMA_PREP_CMD)
 				desc->flags |= cpu_to_le16(DESC_FLAG_CMD);
 
 			desc->addr = cpu_to_le32(sg_dma_address(sg) +
diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index 74166a8bb289..de499758cecc 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -187,9 +187,6 @@ struct dma_vec {
  *  on the result of this operation
  * @DMA_CTRL_REUSE: client can reuse the descriptor and submit again till
  *  cleared or freed
- * @DMA_PREP_CMD: tell the driver that the data passed to DMA API is command
- *  data and the descriptor should be in different format from normal
- *  data descriptors.
  * @DMA_PREP_REPEAT: tell the driver that the transaction shall be automatically
  *  repeated when it ends until a transaction is issued on the same channel
  *  with the DMA_PREP_LOAD_EOT flag set. This flag is only applicable to
@@ -214,7 +211,6 @@ enum dma_ctrl_flags {
 	DMA_PREP_CONTINUE = (1 << 4),
 	DMA_PREP_FENCE = (1 << 5),
 	DMA_CTRL_REUSE = (1 << 6),
-	DMA_PREP_CMD = (1 << 7),
 	DMA_PREP_REPEAT = (1 << 8),
 	DMA_PREP_LOAD_EOT = (1 << 9),
 

-- 
2.56.1

