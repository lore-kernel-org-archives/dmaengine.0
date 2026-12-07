Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642889;
	b=Z48MLktroZWCIqgWsUiAfd5T5yh5hgzOAICvXkogoKuqjIAV6yp9URR9vXbfSaojQKA0
	 fI1M2Bb8rE3MI6jKG4G5VEn6KkNM4J3vZ/3ICp39YctMdxoSauxe/ic63l4QNCmaRh9/G
	 3uTg6NEaFkXgkKEr+T3Jy1j1h6xYdIYmL4XWHdq2nAd1JAKlwU7JDhw/rV+3aYMqk1VQD
	 w/vPH0Sujeicx3WsrydPVGM/iVFpV0IqM/3EEw4ztcXqxiMubSg0i2GQwdP9u9e0CiOSJ
	 E/XTPBrM+vlQ8duAFnnxzW1/pmZBEejYzanKQVjhRzQMKL15Csr+uDG/+raFj5Tipdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642889;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fw9WwCfKZncZwCAsbuoFOKScUwHzYnLimYu2JfFRIRA=;
	b=fptBmRvEC2LYCm2f9GtSF6zSKa6E5IqFIAyI0SLkOwXSPsZICKcT+2xHwrI3JrJF8am9
	 iP+2qVPHY7/vKXW6oMuEgjKiVZUGzNI48cHvhmjQknlkzBVCe3lWBY8sfO5pjw4v8vXKy
	 65/a7Bnetlf+bfx5Xpeo0Flb4Dur5ARtfSBW6xjpLhV6hNDGC9/W/VQ6XVyHT1HAAmKtK
	 9VVqEWwa5XeWJHFDZ3+AnyUJxeJyiz10yExuTVwjHMKAsksJ6SjYFTru2FVXsgoPc4oJ+
	 eBaltr/9MDypvXfPP8mka+2jSXrDdaDg3yHlpY61XSEvZebdmxaW0xnEFsYddqeu2lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=QDZmhnXu;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=b0ZS1SfY;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAB0606A31F;
	Mon,  7 Dec 2026 11:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBAB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=QDZmhnXu;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=b0ZS1SfY
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796642874; bh=fw9WwCfKZncZwCAsbuoFOKS
	cUwHzYnLimYu2JfFRIRA=; b=QDZmhnXuzxffaM/xsEi9MBQlrJIfSW0CVhSrhsk6KWVaXx79Tp
	QcuRZaaZ13J1I/pqKc9F5kMWFRXKX+Q9VWCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796642874; bh=fw9WwCfKZncZwCAsbuoFOKS
	cUwHzYnLimYu2JfFRIRA=; b=b0ZS1SfYXqwYkOUm/30eSYprZ0UMPjsMJTxOrvDpns15K7UKZ5
	v3StzpDFZuemV6Z4o0g8YSz5obfxfLJh92fm9gDCMsxt7lL0Cbz4jP3IEdgWWLoKAJiEfWlOEXw
	Q1fRXhsjz6RRIB15BcvYtL8DcTtCLHpcC2wrh9Hpboi3Rrf1ufTP6ruPCKPCmzSolGIsialaqaB
	Bp77jiV3vgnVU+AGoxVt412sK5QvJlcevSoaAoo17X/XOowbF5uElhLXwpBRiBk+28aQPEUKuYD
	zflCpFnxAIn1It9rcJepjUBSfwRwJ32W5KAZ2hoZzTAZrnihe7w585LjTI9oPU3Fm0w==;
Message-Instance: m=1; h=sha256:fymY6IptbTxu/B/7KT9Zj7vtD6RqDg+Dku86rhOF
	r8g=:zuVfU/DWVy9w/V4HtZJphruMTiRk6LL63NNzk21/DZ4=;
DKIM2-Signature: i=1; m=1; t=1796642874; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+,PHJkdW5sYXBA
	aW5mcmFkZWFkLm9yZz4=,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PHZrb3VsQGtlcm5lbC5vcmc+,
	PHNraGFuQGxpbnV4Zm91bmRhdGlvbi5vcmc+,PGxpbnV4LW10ZEBsaXN0cy5pbmZyYWRlYWQu
	b3JnPg==,PGNvcmJldEBsd24ubmV0Pg==,PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PHJpY2hh
	cmRAbm9kLmF0Pg==,PHZpZ25lc2hyQHRpLmNvbT4=,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5v
	cmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWRvY0B2Z2VyLmtl
	cm5lbC5vcmc+,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:XD8qhcauO0XAbwPqPvUQVA9ipZXJeChkZBF/I1YU
	fK4+qW483bj7l4wKpPWFWxK8o13esv7Ta8Lscz03CY+YCA==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:QZ66xA4m1mYIbZ1aYywMvGyEp/abwkI3HNTl3BPlB1UUSkQR
	hJKXB/6f7fyvQuXhPOA7r9p77sFFytJ4xGdR/TmSCnDytwFyRzO7x7k9h0Lk4+BUvioPy1jq
	yl4PDRyA6vS4Kcf7fsG8nepNkRmyLA1FRJHiEdc/mLtAoo1NJaPjw2HbJXSzuzxjDDY3mwvL
	GHQXmPTC9t8tonHqNJ4f07bsoueEIrwjoOqRBW4KZKmsVNk4WHIBP2G5Zmid6hTTHSeHC9Lj
	46fVv3f/QybQTIA7Me7SzYIVee/TNiJAOJoZNXMPnbY2rmFOkWxPE96WwJYJflUzPvOjGmme
	IQw8Og==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 14:27:50 +0300
Subject: [PATCH v2 1/2] dmaengine: bam_dma: Move control-word flags out of
 the generic API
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
Message-Id: <20261207-qcom-bam-dma-immediate-v2-1-a34c1063100f@mainlining.org>
References: <20261207-qcom-bam-dma-immediate-v2-0-a34c1063100f@mainlining.org>
In-Reply-To: <20261207-qcom-bam-dma-immediate-v2-0-a34c1063100f@mainlining.org>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Nickolay Goppen <setotau@mainlining.org>, dmaengine@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-mtd@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796642873; l=5809;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=zuVfU/DWVy9w/V4HtZJphruMTiRk6LL63NNzk21/DZ4=;
 b=4zYTLamf90gYlFdESEQSqLKTgrCIv+UdFPv8XA2RBiZQ+zhLmCN8Y+fTPK/HTvW+OzZy9uJng
 X9CxDERmfRlBhJNFYwdBwjDHdNjJGHOV25IKWv3reUGCkTEj07nfclH
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

The bam_dma driver takes preparation flags to tell it that the buffers
passed to the DMA engine API carry control words - BAM command elements
used for register reads and writes - instead of data to move. This is
signalled with the generic DMA_PREP_CMD flag, which has a single user in
the tree (the qpic NAND driver), forcing the whole dmaengine API to be
aware of a Qualcomm-specific concept.

Move the flag out of enum dma_ctrl_flags into the driver-private header
include/linux/dma/qcom_bam_dma.h as BAM_DMA_PREP_CMD, following the
approach used by mxs-dma (see include/linux/dma/mxs-dma.h): private
control flags are passed through dmaengine_prep_slave_sg(), which
forwards them unchanged, and are interpreted by the controller driver
only. Update the bam_dma and qpic NAND drivers accordingly and drop the
flag and its documentation from the generic API.

No functional change.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 Documentation/driver-api/dmaengine/provider.rst | 10 ----------
 drivers/dma/qcom/bam_dma.c                      |  3 ++-
 drivers/mtd/nand/qpic_common.c                  |  5 +++--
 include/linux/dma/qcom_bam_dma.h                | 12 ++++++++++++
 include/linux/dmaengine.h                       |  4 ----
 5 files changed, 17 insertions(+), 17 deletions(-)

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
index e62e411dc8f8..7e2cd8261588 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -28,6 +28,7 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
+#include <linux/dma/qcom_bam_dma.h>
 #include <linux/dmaengine.h>
 #include <linux/init.h>
 #include <linux/interrupt.h>
@@ -712,7 +713,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 		unsigned int curr_offset = 0;
 
 		do {
-			if (flags & DMA_PREP_CMD)
+			if (flags & BAM_DMA_PREP_CMD)
 				desc->flags |= cpu_to_le16(DESC_FLAG_CMD);
 
 			desc->addr = cpu_to_le32(sg_dma_address(sg) +
diff --git a/drivers/mtd/nand/qpic_common.c b/drivers/mtd/nand/qpic_common.c
index e97043b866d2..05ce35918f0a 100644
--- a/drivers/mtd/nand/qpic_common.c
+++ b/drivers/mtd/nand/qpic_common.c
@@ -279,7 +279,8 @@ int qcom_prep_bam_dma_desc_cmd(struct qcom_nand_controller *nandc, bool read,
 
 		if (flags & NAND_BAM_NWD) {
 			ret = qcom_prepare_bam_async_desc(nandc, nandc->cmd_chan,
-							  DMA_PREP_FENCE | DMA_PREP_CMD);
+							  DMA_PREP_FENCE |
+							  BAM_DMA_PREP_CMD);
 			if (ret)
 				return ret;
 		}
@@ -574,7 +575,7 @@ int qcom_submit_descs(struct qcom_nand_controller *nandc)
 
 		if (bam_txn->cmd_sgl_pos > bam_txn->cmd_sgl_start) {
 			ret = qcom_prepare_bam_async_desc(nandc, nandc->cmd_chan,
-							  DMA_PREP_CMD);
+							  BAM_DMA_PREP_CMD);
 			if (ret)
 				goto err_unmap_free_desc;
 		}
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index d9d07a9ab313..a97ccb790cda 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -7,6 +7,7 @@
 #define _QCOM_BAM_DMA_H
 
 #include <asm/byteorder.h>
+#include <linux/bits.h>
 
 /*
  * This data type corresponds to the native Command Element
@@ -79,4 +80,15 @@ bam_prep_ce(struct bam_cmd_element *bam_ce, u32 addr,
 {
 	bam_prep_ce_le32(bam_ce, addr, cmd, cpu_to_le32(data));
 }
+
+/*
+ * The BAM DMA engine, like the mxs DMA engine (see include/linux/dma/
+ * mxs-dma.h), can pass control words to a peripheral instead of moving
+ * data. These control-word preparation flags are private to the bam_dma
+ * driver: clients pass them to dmaengine_prep_slave_sg(), which forwards
+ * them unchanged, and only the bam_dma driver interprets them. They are
+ * deliberately kept out of the generic enum dma_ctrl_flags, since the
+ * format of the control words is controller specific.
+ */
+#define BAM_DMA_PREP_CMD	BIT(30)
 #endif
diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index 805668fbe437..65c341a2f65a 100644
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
@@ -209,7 +206,6 @@ enum dma_ctrl_flags {
 	DMA_PREP_CONTINUE = (1 << 4),
 	DMA_PREP_FENCE = (1 << 5),
 	DMA_CTRL_REUSE = (1 << 6),
-	DMA_PREP_CMD = (1 << 7),
 	DMA_PREP_REPEAT = (1 << 8),
 	DMA_PREP_LOAD_EOT = (1 << 9),
 };

-- 
2.56.1

