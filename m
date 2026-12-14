Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245815;
	b=JeBJV91Jtu219JgAXXLNMCAY2p3uUAlsXEBCWW25uFDAAfH2mbRgQl85dD5EjW3YytVd
	 dHau2l3iADw8HiDK0kRMHQKFpb023/N2cv9Cd7aqE2Ygq5HSLhV89rv1G1jx2wejn+ZEE
	 Jtt1x/VOHA9VLAiXJnVZTRkGnGwSAwWOgalDh4zVxC3WmNU5flz+LhQPti11RHAWZ0I5N
	 TxoBnGK5qMOnfPGWqrYdMoj2yfvr3grFy8RyPsvfKHoCJ3KInI69EoOKWPOZ4ZJdhHwfa
	 +4vhv3TBC8Wls8SYRYAKHAc0JhdBmxqqkU7vhl+77Zuj742haZtYrYgfBRhcYHQ82DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245815;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UdxsPQPH0+AACvaXsxEhVLtARYihk2E/iDgixZgrNBU=;
	b=N5cChQjgxFQT49P1j1ZOsY4TIzeT9QEwaHTKylK7gJC9xRn7rFwe6iyU/ZrEdSEOAtWz
	 soaKAuPT7AYCrJagBcRg8wot4HUH2am/BfiLf5Uu9HFXdKAH9efCd0P6mQRpFjqI3LN4W
	 +qFCXIJNmXb+IrPzvKqRO7qbhcA64OXPCIAYuydeTQm3qCC/Yxfdu0zB1/4iVLB5Yi0GO
	 4PTqI+CZQqzI8eCm9IG52v99fYKY6EO9ntey0NyBCm6NH39Uge6UUzVllJJnA+b/4Tyhd
	 ogh3ZWq5owVBHliXLdKVFEBXzZZOiZpF7Lep1jFsucp3uraicS30FVYPi02qjk9klew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=YBSPJDEY;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB2C606A6B8;
	Mon, 14 Dec 2026 10:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB2C606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=YBSPJDEY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245923;
	bh=UdxsPQPH0+AACvaXsxEhVLtARYihk2E/iDgixZgrNBU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YBSPJDEYtx1O80wZBqhAJmP7x7RgCfaSf74FpI4H8SrAMZtjDfVP/w6B9lFJ27JQM
	 ZaaPznLOto9pkzbvrlFMs+V6FkxnVhU4XMSTF1uuOn3YXtkJKLGyK75w535Vr4Wf1K
	 ww8MOpXR0UMJu6tOP1mbNexz4j0E80yt1Kd9ghfcptXaCEAkCTmcf5tJlDBmmM0STj
	 I6UU39h2Xo8qrVPIab5r3W9vPiDPD+E/a5GIxRiPUeg35g8NWDVq3tBlPpaL0969Qp
	 PPcxhKI23r42M1dO/3k+dHXI7S07uQ70d7KYphWrpur+um8/uyMC22yGlN1xlA3x+m
	 G6/E/Z5sDskOA==
From: Jelly Jia <jelly.jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com
Subject: [PATCH v8 07/15] dmaengine: arm-dma350: Track descriptor byte lengths explicitly
Date: Mon, 14 Dec 2026 18:56:24 +0800
Message-ID: <20261214105632.1938335-8-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jelly Jia <Jelly.Jia@cixtech.com>

Keep the total transfer length in the descriptor instead of deriving it
from memcpy/memset-specific size fields. This allows the queued-status and
start paths to report the total length for linked peripheral work.

Use local size fields when constructing existing memcpy/memset commands.
Keep these CPU-consumed command words and their MMIO loader in CPU byte
order; little-endian pool storage is introduced with peripheral support.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index cf3fa821b770..1dae0f104a76 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -179,8 +179,7 @@ enum ch_cfg_memattr {
 struct d350_desc {
 	struct virt_dma_desc vd;
 	u32 command[16];
-	u16 xsize;
-	u16 xsizehi;
+	size_t bytes;
 	u8 tsz;
 };
 
@@ -225,15 +224,18 @@ static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
 {
 	struct d350_chan *dch = to_d350_chan(chan);
 	struct d350_desc *desc;
+	u16 xsize;
+	u16 xsizehi;
 	u32 *cmd;
 
 	desc = kzalloc_obj(*desc, GFP_NOWAIT);
 	if (!desc)
 		return NULL;
 
+	desc->bytes = len;
 	desc->tsz = __ffs(len | dest | src | (1 << dch->tsz));
-	desc->xsize = lower_16_bits(len >> desc->tsz);
-	desc->xsizehi = upper_16_bits(len >> desc->tsz);
+	xsize = lower_16_bits(len >> desc->tsz);
+	xsizehi = upper_16_bits(len >> desc->tsz);
 
 	cmd = desc->command;
 	cmd[0] = LINK_CTRL | LINK_SRCADDR | LINK_SRCADDRHI | LINK_DESADDR |
@@ -248,8 +250,8 @@ static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
 	cmd[3] = upper_32_bits(src);
 	cmd[4] = lower_32_bits(dest);
 	cmd[5] = upper_32_bits(dest);
-	cmd[6] = FIELD_PREP(CH_XY_SRC, desc->xsize) | FIELD_PREP(CH_XY_DES, desc->xsize);
-	cmd[7] = FIELD_PREP(CH_XY_SRC, desc->xsizehi) | FIELD_PREP(CH_XY_DES, desc->xsizehi);
+	cmd[6] = FIELD_PREP(CH_XY_SRC, xsize) | FIELD_PREP(CH_XY_DES, xsize);
+	cmd[7] = FIELD_PREP(CH_XY_SRC, xsizehi) | FIELD_PREP(CH_XY_DES, xsizehi);
 	cmd[8] = dch->coherent ? TRANSCFG_WB : TRANSCFG_NC;
 	cmd[9] = dch->coherent ? TRANSCFG_WB : TRANSCFG_NC;
 	cmd[10] = FIELD_PREP(CH_XY_SRC, 1) | FIELD_PREP(CH_XY_DES, 1);
@@ -263,15 +265,18 @@ static struct dma_async_tx_descriptor *d350_prep_memset(struct dma_chan *chan,
 {
 	struct d350_chan *dch = to_d350_chan(chan);
 	struct d350_desc *desc;
+	u16 xsize;
+	u16 xsizehi;
 	u32 *cmd;
 
 	desc = kzalloc_obj(*desc, GFP_NOWAIT);
 	if (!desc)
 		return NULL;
 
+	desc->bytes = len;
 	desc->tsz = __ffs(len | dest | (1 << dch->tsz));
-	desc->xsize = lower_16_bits(len >> desc->tsz);
-	desc->xsizehi = upper_16_bits(len >> desc->tsz);
+	xsize = lower_16_bits(len >> desc->tsz);
+	xsizehi = upper_16_bits(len >> desc->tsz);
 
 	cmd = desc->command;
 	cmd[0] = LINK_CTRL | LINK_DESADDR | LINK_DESADDRHI |
@@ -284,8 +289,8 @@ static struct dma_async_tx_descriptor *d350_prep_memset(struct dma_chan *chan,
 
 	cmd[2] = lower_32_bits(dest);
 	cmd[3] = upper_32_bits(dest);
-	cmd[4] = FIELD_PREP(CH_XY_DES, desc->xsize);
-	cmd[5] = FIELD_PREP(CH_XY_DES, desc->xsizehi);
+	cmd[4] = FIELD_PREP(CH_XY_DES, xsize);
+	cmd[5] = FIELD_PREP(CH_XY_DES, xsizehi);
 	cmd[6] = dch->coherent ? TRANSCFG_WB : TRANSCFG_NC;
 	cmd[7] = FIELD_PREP(CH_XY_DES, 1);
 	cmd[8] = (u8)value * 0x01010101;
@@ -392,7 +397,7 @@ static void d350_synchronize(struct dma_chan *chan)
 
 static u32 d350_desc_bytes(struct d350_desc *desc)
 {
-	return ((u32)desc->xsizehi << 16 | desc->xsize) << desc->tsz;
+	return desc->bytes;
 }
 
 static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie,
-- 
2.54.0

