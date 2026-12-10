Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937968;
	b=NB2T3ky4h0mv/CHNapzmbkd54GiTDjnk5Zxi8lrzS9VoM/8blJ2U5kTc+4dTQJFJHn4r
	 7+No9piPz9Ov5yQN/YKbMGGUaGEbZx8Ngj8YTw4mVRtIpRN9kbDlcJgvdgea3TJyg5XLK
	 tG7BviD0XFBk4GZixz4NhQox9rUXlB8RMW/nP9O8dnFFKRNJs66wx/lSav/9K+er7jmf0
	 +DjGU/FHDT3bIASV53rPSeqyexNf362l6+Qc6tJ7ud9iRX2RxCBTcmkGqd9w9UXcgcxGu
	 tso8tGxZpQXMNukc/Kg6rkH2xneA+P+g67PA4bc0yXVaenRXN6jQRAR4tmK9C35udew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937968;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4fi2Nk8oPyCB94zPiNAl5/Yo98g7beoox/pUaoszDic=;
	b=5QU40qYLPbkfyrnK+sTjlzjNyFKG50jTuu6spZ5JyvDl3UMdrXDGluyowX0pI/LCjDSP
	 94KX2FDO8jEJhiargVaQR7xbO//CmUpTngVSoTdpJgwWiO6RV3tszQEW9o3RflGOrXXo/
	 NE0e8gySCFpXDfdc4YFyqreadiihMu+b17yJKYprN3vH4QXcjBJDtHn3+THHIfDlfWH1D
	 v4LrzKQypHyjX2u3zh6n8uxCDTxNGkgC1obdIZncUjxTVJedILFKGBEcekZ49vyxxXRDf
	 tzTzCV3tx8VxCGg1wC7RiEKh7Oop3J6T8Yep5FyRlYOYhQ8SWzCRjwE7wtF8OXfh9TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=7T6v9ehA;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=vclqVovl;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B2A606A68A;
	Thu, 10 Dec 2026 21:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B2A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=7T6v9ehA;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=vclqVovl
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937966; bh=4fi2Nk8oPyCB94zPiNAl5/Y
	o98g7beoox/pUaoszDic=; b=7T6v9ehAXMd5ppCZKFGR3ezs2EvtKKyB9/09S/49OmoTe7SmSs
	U3r+4eQzVMtu0XuL8zYnhq00KQjz4Bf1XOAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937966; bh=4fi2Nk8oPyCB94zPiNAl5/Y
	o98g7beoox/pUaoszDic=; b=vclqVovlJF6i892X0XQJ2gvAE6yMLb3bN0IhwGCmUOJaRdMUEU
	pb0nfmiAI1S1c1p8P5RrQ9Vdo2Rj519XiXFhL8/PYg+CJNB34BlSsm8QvY1KZw9YRIm4CfME90i
	dM9lbSF2iBn3X3IH6U6mVc55nRdEFGgAXm+BbCzqrm8USkA1UDy/Inbv2tdg4+qR/gBgpgVSsHW
	XYQimQy/v+D19tVaPAptOfOsoFvmK58coxbQ3Yi4VKvIQgZTDz0dObh/d8Gfdm5sAsS3dckHm/a
	/6CF3JYii184Jg2bzkMr8XOP7Es2+CQy4yLthLHou2aa9Z4mh0saTlojzBRu+Ba6AiQ==;
Message-Instance: m=1; h=sha256:NgSaCeanmy/KFGuzNuTXU7ARtCVf1PPALArX/K13
	gxw=:sKR5Ik2wviDklTIjz5KJpTHY8nIyPIBIk9HVUc3ZGfE=;
DKIM2-Signature: i=1; m=1; t=1796937966; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:cjzSZ2VRWry5Awid
	BGPYC/5QtwRY+jNOc0hnDs7QbzUoKtsya5U5/M3/b78iG8Cy/9oyPJYjeaAMNp0jCZ6HBQ==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAgbLTw=|v2-rsa-20261206:rsa-sha256:J0c9h6Bui7YwEqhorZNwRqEhb59f
	+2IwUR/OqfukWs07PZ0KoDXwBNBeKPLt/KmpdXIZp4NPk+x5WIbscQ8VExJ1xUKoOHhdUGmV
	YDh/oqVZ1wg8DI5RgxLog5jcu0bprpj1NGLV9BliqEFAAXfFNsfXTr9IhmMBSzgobDZ3Iznb
	Re9iqekN+1v59F4VUJba4wTZhhLJFSC0CjEngtgCTM3XYSXx+nujoZN+ZdA+AI6d7kBEyj3/
	JjtkqrfXhrBVrxDkTJCoSGykUDEfEV2zjAnAJ7Qw2gC2UK1byYyOu9k0a3qfl7rSlY+LKLGq
	HPQU0Iv9l2rEvLMYON14yw00Rg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:25:59 +0300
Subject: [PATCH v2 05/14] net: ipa: add support for using BAM as a DMA
 transport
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
Message-Id: <20261211-qcom-ipa2-support-v2-5-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
In-Reply-To: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>, 
 Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=27620;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=sKR5Ik2wviDklTIjz5KJpTHY8nIyPIBIk9HVUc3ZGfE=;
 b=KlQ80QdOiUFbMdFNom760u6a5nfoigxurCP7MmfPMo4jWJSHMDb5O8RkbE40/03NVIs9Wdysr
 hCpAJ3NPHyvBnlvxygba9D7IAll1uFCa3aIFIcF9wahjpn0P8Gt9T94
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

BAM is used on IPA v2.x.  Since BAM already has a nice dmaengine
driver, the IPA driver only makes calls to the dmaengine API.  Also
add BAM transaction support to IPA's transaction abstraction layer.

Each IPA channel maps to a BAM pipe operating in system mode, with the
descriptor FIFO in memory owned by the AP.  Several v2.x integration
details need handling that GSI does not:

- The IPA BAM does not raise its completion interrupt on all SoCs, so
  completed descriptors are retired by a 2 ms polling workqueue calling
  the bam_dma_poll() interface added to the BAM DMA driver.
- Immediate commands are each a complete BAM transfer, so the command
  channel is issued per command rather than in batches.
- RX byte counts come from the DMA residue: the BAM reports how much of
  each buffer it did not receive, which is subtracted from the expected
  total.  On a DMA error the residue is undefined and the transaction
  is cancelled, so the endpoint layer drops the buffer.

BAM transactions use NAPI just like GSI transactions: completion
callbacks schedule NAPI, which marks transactions complete (consulting
the DMA engine) and hands them to the endpoint layer.  Channel stop
drains in-flight transactions - including ones committed for batching -
before flushing the channel, and channel reset cancels them, so no
transaction, DMA mapping, or TRE credit leaks across an interface
down/up cycle.

The IPA-specific BAM instance configuration (workaround bits and fixed
thresholds, RX interrupt descriptors) is applied by the driver through
the bam_dma_set_config() runtime API added to the BAM DMA driver.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/Kconfig    |   1 +
 drivers/net/ipa/Makefile   |   2 +-
 drivers/net/ipa/bam.c      | 789 +++++++++++++++++++++++++++++++++++++++++++++
 drivers/net/ipa/ipa_data.h |   2 +
 drivers/net/ipa/ipa_dma.h  |   1 +
 5 files changed, 794 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ipa/Kconfig b/drivers/net/ipa/Kconfig
index a9aff1b7977d..e66a06dbf648 100644
--- a/drivers/net/ipa/Kconfig
+++ b/drivers/net/ipa/Kconfig
@@ -5,6 +5,7 @@ config QCOM_IPA
 	depends on INTERCONNECT
 	depends on QCOM_RPROC_COMMON || (QCOM_RPROC_COMMON=n && COMPILE_TEST)
 	depends on QCOM_AOSS_QMP || QCOM_AOSS_QMP=n
+	depends on QCOM_BAM_DMA
 	select QCOM_MDT_LOADER
 	select QCOM_PAS
 	select QCOM_QMI_HELPERS
diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
index 681f9fb1e71b..f644dbe9242e 100644
--- a/drivers/net/ipa/Makefile
+++ b/drivers/net/ipa/Makefile
@@ -14,7 +14,7 @@ obj-$(CONFIG_QCOM_IPA)	+=	ipa.o
 ipa-y			:=	ipa_main.o ipa_power.o ipa_reg.o ipa_mem.o \
 				ipa_table.o ipa_interrupt.o gsi.o gsi_reg.o \
 				ipa_trans.o ipa_gsi.o ipa_smp2p.o ipa_uc.o \
-				ipa_endpoint.o ipa_cmd.o ipa_modem.o \
+				ipa_endpoint.o ipa_cmd.o ipa_modem.o bam.o \
 				ipa_resource.o ipa_qmi.o ipa_qmi_msg.o \
 				ipa_sysfs.o
 
diff --git a/drivers/net/ipa/bam.c b/drivers/net/ipa/bam.c
new file mode 100644
index 000000000000..4a205f8fd22a
--- /dev/null
+++ b/drivers/net/ipa/bam.c
@@ -0,0 +1,789 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/* Copyright (c) 2020, The Linux Foundation. All rights reserved.
+ * Copyright (C) 2019-2024 Linaro Ltd.
+ */
+
+#include <linux/dma-mapping.h>
+#include <linux/dma/qcom_bam_dma.h>
+#include <linux/dmaengine.h>
+#include <linux/mutex.h>
+#include <linux/netdevice.h>
+#include <linux/platform_device.h>
+#include <linux/refcount.h>
+#include <linux/types.h>
+
+#include "ipa.h"
+#include "ipa_cmd.h"
+#include "ipa_data.h"
+#include "ipa_dma.h"
+
+/* The IPA BAM does not raise its completion interrupt on all SoCs, so
+ * retire completed descriptors by polling instead.
+ */
+#define BAM_POLL_MS	2
+
+#include "ipa_dma_private.h"
+#include "ipa_endpoint.h"
+#include "ipa_gsi.h"
+#include "ipa_trans.h"
+
+/**
+ * DOC: The IPA Smart Peripheral System Interface
+ *
+ * IPA v2.x uses BAM rather than GSI as its DMA transport.  Each channel
+ * here corresponds to one BAM pipe configured in system mode: the
+ * descriptor FIFO lives in memory owned by the AP.  The IPA-specific BAM
+ * configuration (workaround bits, thresholds, RX interrupt descriptors)
+ * is applied by the IPA driver through the BAM_DMA driver's
+ * bam_dma_set_config() runtime API.  IPA immediate commands are
+ * transferred one at a time, each in one BAM transfer.
+ */
+
+/*
+ * The IPA BAM instance configuration: the SPS workaround set (all global
+ * workarounds except BAM_FULL_PIPE, no local clock gating, no cache-miss
+ * error responses, no cancelled-writeback messages), the SPS event and
+ * descriptor-count thresholds, and interrupt descriptors on RX.  The
+ * BAM_DMA driver applies it without knowing that it is serving IPA.
+ */
+static const struct bam_dma_config ipa_bam_config = {
+	.ctrl_clr = BAM_DMA_CTRL_LOCAL_CLK_GATING |
+		    BAM_DMA_CTRL_CACHE_MISS_ERR_RESP |
+		    BAM_DMA_CTRL_MESS_ONLY_CANCEL_WB,
+	.cnfg_bits = 0xfffff7ff,
+	.desc_threshold = 0x10,
+	.event_threshold = 0x10,
+	.rx_int_desc = true,
+};
+
+/* Consult hardware, move any newly completed transactions to completed state */
+static void bam_channel_update(struct ipa_channel *channel)
+{
+	struct ipa_trans_info *trans_info = &channel->trans_info;
+	struct ipa_trans *trans;
+	enum dma_status status;
+	u16 trans_id;
+
+	/* Nothing to do if there are no pending transactions */
+	if (trans_info->pending_id == trans_info->committed_id)
+		return;
+
+	trans_id = trans_info->pending_id % channel->tre_count;
+	trans = &trans_info->trans[trans_id];
+
+	status = dma_async_is_tx_complete(channel->dma_chan, trans->cookie,
+					  NULL, NULL);
+	if (status != DMA_COMPLETE)
+		return;
+
+	/* For TX channels report what this completion represents up the
+	 * network stack before marking the transaction complete.  (For RX
+	 * channels the received byte count has already been recorded in
+	 * trans->len by the DMA completion callbacks.)
+	 */
+	if (channel->toward_ipa)
+		gsi_trans_tx_completed(trans);
+
+	ipa_trans_move_complete(trans);
+}
+
+/**
+ * bam_channel_poll_one() - Return a single completed transaction on a channel
+ * @channel:	Channel to be polled
+ *
+ * Return:	Transaction pointer, or null if none are available
+ */
+static struct ipa_trans *bam_channel_poll_one(struct ipa_channel *channel)
+{
+	struct ipa_trans *trans;
+
+	/* Get the first completed transaction */
+	trans = ipa_channel_trans_complete(channel);
+	if (trans)
+		ipa_trans_move_polled(trans);
+
+	return trans;
+}
+
+/**
+ * bam_channel_poll() - NAPI poll function for a channel
+ * @napi:	NAPI structure for the channel
+ * @budget:	Budget supplied by NAPI core
+ *
+ * Return:	Number of items polled (<= budget)
+ */
+static int bam_channel_poll(struct napi_struct *napi, int budget)
+{
+	struct ipa_channel *channel;
+	int count;
+
+	channel = container_of(napi, struct ipa_channel, napi);
+	for (count = 0; count < budget; count++) {
+		struct ipa_trans *trans;
+
+		trans = bam_channel_poll_one(channel);
+		if (!trans)
+			break;
+		ipa_trans_complete(trans);
+	}
+
+	if (count < budget)
+		napi_complete(napi);
+
+	return count;
+}
+
+/* Get and configure the BAM DMA channel */
+static int bam_channel_init_one(struct ipa_dma *bam,
+				const struct ipa_gsi_endpoint_data *data,
+				bool command)
+{
+	struct dma_slave_config bam_config = { };
+	u32 channel_id = data->channel_id;
+	struct ipa_channel *channel = &bam->channel[channel_id];
+	u32 tre_max;
+	int ret;
+
+	channel->dma_subsys = bam;
+	channel->dma_chan = dma_request_chan(bam->dev, data->channel_name);
+	if (IS_ERR(channel->dma_chan)) {
+		ret = PTR_ERR(channel->dma_chan);
+		dev_err(bam->dev, "failed to request BAM channel %s: %d\n",
+			data->channel_name, ret);
+		goto err_clear_bam;
+	}
+	channel->toward_ipa = data->toward_ipa;
+	channel->command = command;
+	channel->trans_tre_max = data->channel.tlv_count;
+	channel->tre_count = data->channel.tre_count;
+
+	ret = ipa_channel_trans_init(bam, channel_id);
+	if (ret)
+		goto err_dma_chan_free;
+
+	if (data->toward_ipa) {
+		bam_config.direction = DMA_MEM_TO_DEV;
+		bam_config.dst_maxburst = channel->trans_tre_max;
+	} else {
+		bam_config.direction = DMA_DEV_TO_MEM;
+		bam_config.src_maxburst = channel->trans_tre_max;
+	}
+
+	ret = dmaengine_slave_config(channel->dma_chan, &bam_config);
+	if (ret) {
+		dev_err(bam->dev, "error %d configuring BAM channel %s\n",
+			ret, data->channel_name);
+		goto err_trans_exit;
+	}
+
+	if (command) {
+		tre_max = ipa_channel_tre_max(bam, channel_id);
+
+		ret = ipa_cmd_pool_init(channel, tre_max);
+		if (ret)
+			goto err_trans_exit;
+	}
+
+	return 0;
+
+err_trans_exit:
+	ipa_channel_trans_exit(channel);
+err_dma_chan_free:
+	dma_release_channel(channel->dma_chan);
+err_clear_bam:
+	channel->dma_chan = NULL;
+	channel->dma_subsys = NULL;	/* Mark it not (fully) initialized */
+
+	return ret;
+}
+
+/* Inverse of bam_channel_init_one() */
+static void bam_channel_exit_one(struct ipa_channel *channel)
+{
+	if (!channel->dma_subsys)
+		return;
+
+	/*
+	 * Terminate and release the channel before freeing the command
+	 * and transaction pools: descriptors may still be queued or
+	 * in flight, and their completion callbacks (or a tasklet) must
+	 * not be able to touch freed memory.
+	 */
+	dmaengine_terminate_sync(channel->dma_chan);
+	dma_release_channel(channel->dma_chan);
+	channel->dma_chan = NULL;
+
+	if (channel->command)
+		ipa_cmd_pool_exit(channel);
+
+	ipa_channel_trans_exit(channel);
+	channel->dma_subsys = NULL;
+}
+
+/* Get channels from BAM_DMA */
+static int bam_channel_init(struct ipa_dma *bam, u32 count,
+			    const struct ipa_gsi_endpoint_data *data)
+{
+	int ret = 0;
+	u32 i;
+
+	for (i = 0; i < count; ++i) {
+		bool command = i == IPA_ENDPOINT_AP_COMMAND_TX;
+
+		if (ipa_gsi_endpoint_data_empty(&data[i]) ||
+		    data[i].ee_id == GSI_EE_MODEM)
+			continue;
+
+		ret = bam_channel_init_one(bam, &data[i], command);
+		if (ret)
+			goto err_unwind;
+	}
+
+	return ret;
+
+err_unwind:
+	while (i--) {
+		if (ipa_gsi_endpoint_data_empty(&data[i]) ||
+		    data[i].ee_id == GSI_EE_MODEM)
+			continue;
+
+		bam_channel_exit_one(&bam->channel[data[i].channel_id]);
+	}
+
+	return ret;
+}
+
+/* Inverse of bam_channel_init() */
+static void bam_channel_exit(struct ipa_dma *bam)
+{
+	u32 channel_id = BAM_CHANNEL_COUNT_MAX - 1;
+
+	do
+		bam_channel_exit_one(&bam->channel[channel_id]);
+	while (channel_id--);
+}
+
+/* Inverse of bam_init() */
+static void bam_exit(struct ipa_dma *bam)
+{
+	mutex_destroy(&bam->mutex);
+	bam_channel_exit(bam);
+	free_netdev(bam->dummy_dev);
+}
+
+/* Setup function for a single channel */
+static void bam_channel_setup_one(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+
+	if (!channel->dma_subsys)
+		return;		/* Ignore uninitialized channels */
+
+	if (channel->toward_ipa)
+		netif_napi_add_tx(bam->dummy_dev, &channel->napi,
+				  bam_channel_poll);
+	else
+		netif_napi_add(bam->dummy_dev, &channel->napi,
+			       bam_channel_poll);
+	napi_enable(&channel->napi);
+}
+
+static void bam_channel_teardown_one(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+
+	if (!channel->dma_subsys)
+		return;		/* Ignore uninitialized channels */
+
+	napi_disable(&channel->napi);
+	netif_napi_del(&channel->napi);
+}
+
+/* Setup function for channels */
+static int bam_channel_setup(struct ipa_dma *bam)
+{
+	u32 channel_id = 0;
+
+	mutex_lock(&bam->mutex);
+
+	do
+		bam_channel_setup_one(bam, channel_id);
+	while (++channel_id < BAM_CHANNEL_COUNT_MAX);
+
+	mutex_unlock(&bam->mutex);
+
+	return 0;
+}
+
+/* Inverse of bam_channel_setup() */
+static void bam_channel_teardown(struct ipa_dma *bam)
+{
+	u32 channel_id;
+
+	mutex_lock(&bam->mutex);
+
+	channel_id = BAM_CHANNEL_COUNT_MAX;
+	while (channel_id--)
+		bam_channel_teardown_one(bam, channel_id);
+
+	mutex_unlock(&bam->mutex);
+}
+
+static void bam_poll_work(struct work_struct *work)
+{
+	struct ipa_dma *bam = container_of(to_delayed_work(work),
+					   struct ipa_dma, poll_work);
+	u32 channel_id;
+
+	for (channel_id = 0; channel_id < bam->channel_count; channel_id++) {
+		struct ipa_channel *channel = &bam->channel[channel_id];
+
+		if (channel->dma_chan)
+			bam_dma_poll(channel->dma_chan);
+	}
+
+	/*
+	 * Re-arm under the mutex: bam_suspend() and bam_teardown() set
+	 * poll_disabled under the mutex before cancelling the work, so
+	 * an arming that races with the cancel cannot survive it.
+	 */
+	mutex_lock(&bam->mutex);
+	if (!bam->poll_disabled)
+		schedule_delayed_work(&bam->poll_work,
+				      msecs_to_jiffies(BAM_POLL_MS));
+	mutex_unlock(&bam->mutex);
+}
+
+static int bam_setup(struct ipa_dma *bam)
+{
+	int ret = bam_channel_setup(bam);
+
+	if (ret)
+		return ret;
+
+	schedule_delayed_work(&bam->poll_work, msecs_to_jiffies(BAM_POLL_MS));
+
+	return 0;
+}
+
+static void bam_teardown(struct ipa_dma *bam)
+{
+	mutex_lock(&bam->mutex);
+	bam->poll_disabled = true;
+	mutex_unlock(&bam->mutex);
+
+	cancel_delayed_work_sync(&bam->poll_work);
+	bam_channel_teardown(bam);
+}
+
+static u32 bam_channel_tre_max(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+
+	/* Hardware limit is channel->tre_count - 1 */
+	return channel->tre_count - (channel->trans_tre_max - 1);
+}
+
+static int bam_channel_start(struct ipa_dma *bam, u32 channel_id)
+{
+	return 0;
+}
+
+/* Wait for transaction activity on a channel to complete.  The wait is
+ * bounded: if the modem is gone the descriptors will never complete, and
+ * the caller terminates the channel rather than waiting indefinitely.
+ */
+static void bam_channel_trans_quiesce(struct ipa_channel *channel)
+{
+	struct ipa_trans_info *trans_info = &channel->trans_info;
+	struct ipa_trans *trans;
+	u16 trans_id;
+
+	/*
+	 * Transactions retire in order, so waiting for the last one that
+	 * is allocated but not yet retired also covers everything before
+	 * it.  bam_channel_stop() has issued all allocated transactions
+	 * by this point, so "allocated" covers everything in flight.
+	 */
+	if (trans_info->free_id == trans_info->polled_id)
+		return;
+
+	trans_id = trans_info->free_id - 1;
+
+	trans = &trans_info->trans[trans_id % channel->tre_count];
+
+	/* Caller will wait for this, so take a reference */
+	refcount_inc(&trans->refcount);
+
+	if (!wait_for_completion_timeout(&trans->completion,
+					 msecs_to_jiffies(1000)))
+		dev_warn(channel->dma_subsys->dev,
+			 "channel %u transaction %u not completed\n",
+			 trans->channel_id, trans_id);
+
+	ipa_trans_free(trans);
+}
+
+/*
+ * Retire all of a channel's transactions as cancelled.  Transactions
+ * committed for batching were never issued to hardware; mark them
+ * pending so ipa_channel_trans_cancel_pending() covers them too.  NAPI
+ * then retires everything: their descriptors have been terminated (or
+ * never issued), so no completion callbacks will run for them.
+ */
+static void bam_channel_trans_cancel(struct ipa_dma *bam,
+				     struct ipa_channel *channel)
+{
+	struct ipa_trans_info *trans_info = &channel->trans_info;
+
+	if (trans_info->committed_id != trans_info->free_id) {
+		struct ipa_trans *trans;
+
+		trans = &trans_info->trans[(trans_info->free_id - 1) %
+					   channel->tre_count];
+		ipa_trans_move_pending(trans);
+	}
+
+	mutex_lock(&bam->mutex);
+	ipa_channel_trans_cancel_pending(channel);
+	mutex_unlock(&bam->mutex);
+}
+
+static int bam_channel_stop(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+	struct ipa_trans_info *trans_info = &channel->trans_info;
+
+	/*
+	 * Transactions committed for batching have not been issued to
+	 * hardware yet.  Issue them (and account for them) so that the
+	 * quiesce below can wait for them to complete.
+	 */
+	if (trans_info->committed_id != trans_info->free_id) {
+		struct ipa_trans *trans;
+
+		trans = &trans_info->trans[(trans_info->free_id - 1) %
+					   channel->tre_count];
+
+		if (channel->toward_ipa)
+			gsi_trans_tx_queued(trans);
+
+		ipa_trans_move_pending(trans);
+		dma_async_issue_pending(channel->dma_chan);
+	}
+
+	/* Drain in-flight transactions, then flush the channel. */
+	bam_channel_trans_quiesce(channel);
+
+	return dmaengine_terminate_sync(channel->dma_chan);
+}
+
+static void bam_channel_reset(struct ipa_dma *bam, u32 channel_id, bool doorbell)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+
+	/*
+	 * Terminate flushes any in-flight descriptors; their completion
+	 * callbacks will not run, so retire the transactions as
+	 * cancelled via NAPI.
+	 */
+	dmaengine_terminate_sync(channel->dma_chan);
+	bam_channel_trans_cancel(bam, channel);
+}
+
+static int bam_channel_suspend(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+
+	return dmaengine_pause(channel->dma_chan);
+}
+
+static int bam_channel_resume(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+
+	return dmaengine_resume(channel->dma_chan);
+}
+
+static void bam_suspend(struct ipa_dma *bam)
+{
+	/*
+	 * Stop polling: the BAM clock and the IPA power are going away,
+	 * and retiring descriptors would hand transactions to the
+	 * endpoint layer after ipa_power_disable() turns the IPA clocks
+	 * off.
+	 */
+	mutex_lock(&bam->mutex);
+	bam->poll_disabled = true;
+	mutex_unlock(&bam->mutex);
+
+	cancel_delayed_work_sync(&bam->poll_work);
+}
+
+static void bam_resume(struct ipa_dma *bam)
+{
+	mutex_lock(&bam->mutex);
+	bam->poll_disabled = false;
+	mutex_unlock(&bam->mutex);
+
+	schedule_delayed_work(&bam->poll_work, msecs_to_jiffies(BAM_POLL_MS));
+}
+
+static void bam_trans_callback(void *arg)
+{
+	struct ipa_trans *trans = arg;
+	struct ipa_channel *channel =
+		&trans->dma_subsys->channel[trans->channel_id];
+
+	/*
+	 * The transaction is complete; let NAPI mark it and retire it
+	 * (see bam_channel_update()).
+	 */
+	napi_schedule(&channel->napi);
+}
+
+/* RX: the BAM reports how much of each buffer it did not receive as the
+ * DMA residue; subtract it from the expected total in trans->len.  On a
+ * failure result the residue is undefined: mark the transaction
+ * cancelled so the endpoint layer drops the (uninitialized) buffer.
+ */
+static void bam_rx_result_callback(void *arg,
+				   const struct dmaengine_result *result)
+{
+	struct ipa_trans *trans = arg;
+
+	if (result->result == DMA_TRANS_NOERROR)
+		trans->len -= result->residue;
+	else
+		trans->cancelled = true;
+}
+
+/* RX, last descriptor of a transaction: account for the residue, then
+ * let NAPI retire the transaction.  Intermediate descriptors complete
+ * before the last one, so trans->len is final by the time this runs.
+ */
+static void bam_rx_last_result_callback(void *arg,
+					const struct dmaengine_result *result)
+{
+	struct ipa_trans *trans = arg;
+	struct ipa_channel *channel =
+		&trans->dma_subsys->channel[trans->channel_id];
+
+	bam_rx_result_callback(arg, result);
+	napi_schedule(&channel->napi);
+}
+
+static void bam_trans_commit(struct ipa_trans *trans, bool ring_db)
+{
+	struct ipa_channel *channel =
+		&trans->dma_subsys->channel[trans->channel_id];
+	enum ipa_cmd_opcode opcode = IPA_CMD_NONE;
+	enum dma_transfer_direction direction;
+	struct scatterlist *sg;
+	u32 byte_count = 0;
+	u8 *cmd_opcode;
+	u32 i;
+
+	if (channel->toward_ipa)
+		direction = DMA_MEM_TO_DEV;
+	else
+		direction = DMA_DEV_TO_MEM;
+
+	/* A command channel's transaction supplies a command opcode in the
+	 * transfer length field, and requires the immediate command flag.
+	 */
+	cmd_opcode = channel->command ? &trans->cmd_opcode[0] : NULL;
+	for_each_sg(trans->sgl, sg, trans->used_count, i) {
+		bool last_tre = i == trans->used_count - 1;
+		dma_addr_t addr = sg_dma_address(sg);
+		u32 len = sg_dma_len(sg);
+		unsigned long dma_flags = 0;
+		struct dma_async_tx_descriptor *desc;
+
+		if (upper_32_bits(addr))
+			dev_err_ratelimited(trans->dma_subsys->dev,
+					    "BAM address 0x%llx exceeds 32 bits (channel %u)\n",
+					    (u64)addr, trans->channel_id);
+
+		byte_count += len;
+		if (cmd_opcode)
+			opcode = *cmd_opcode++;
+
+		if (opcode != IPA_CMD_NONE) {
+			len = opcode;
+			dma_flags |= BAM_DMA_PREP_IMM_CMD;
+		}
+
+		/*
+		 * Immediate commands are each a complete BAM transfer.  The
+		 * downstream SPS command path never batches several immediate
+		 * commands into one transfer, so mark every command descriptor
+		 * end-of-transfer (only the last one carries the callback).
+		 */
+		if (last_tre || channel->command)
+			dma_flags |= DMA_PREP_INTERRUPT;
+
+		desc = dmaengine_prep_slave_single(channel->dma_chan, addr, len,
+						   direction, dma_flags);
+		if (!desc) {
+			dev_err_ratelimited(trans->dma_subsys->dev,
+					    "BAM prep failed: channel %u, %u bytes, flags 0x%lx\n",
+					    trans->channel_id, len, dma_flags);
+			goto err;
+		}
+
+		if (direction == DMA_DEV_TO_MEM) {
+			/* RX: the result callbacks account for the residue */
+			desc->callback_result = last_tre ?
+				bam_rx_last_result_callback :
+				bam_rx_result_callback;
+			desc->callback_param = trans;
+		} else if (last_tre) {
+			desc->callback = bam_trans_callback;
+			desc->callback_param = trans;
+		}
+
+		desc->cookie = dmaengine_submit(desc);
+		if (dma_submit_error(desc->cookie)) {
+			dev_err_ratelimited(trans->dma_subsys->dev,
+					    "BAM submit failed: channel %u, error %d\n",
+					    trans->channel_id, desc->cookie);
+			goto err;
+		}
+
+		if (last_tre)
+			trans->cookie = desc->cookie;
+
+		/*
+		 * The downstream SPS command path submits one immediate command
+		 * per doorbell; ring the command channel for every command.
+		 */
+		if (channel->command)
+			dma_async_issue_pending(channel->dma_chan);
+	}
+
+	/*
+	 * For TX, the transaction length is the number of bytes submitted.
+	 * For RX, start from the total number of bytes submitted; each
+	 * completion callback subtracts the DMA residue (the bytes the BAM
+	 * did not receive), so trans->len is the number of bytes received
+	 * by the time the last descriptor completes.
+	 */
+	trans->len = byte_count;
+	if (channel->toward_ipa)
+		gsi_trans_tx_committed(trans);
+
+	/*
+	 * Hand the transaction to hardware: mark it pending and issue the
+	 * queued descriptors.  Like the GSI transport, transactions
+	 * committed for batching are issued with the last transaction of
+	 * the batch, or when TRE credits run out; command channels were
+	 * already issued per command in the loop above.
+	 */
+	if (channel->command || ring_db ||
+	    !atomic_read(&channel->trans_info.tre_avail)) {
+		if (channel->toward_ipa)
+			gsi_trans_tx_queued(trans);
+
+		ipa_trans_move_pending(trans);
+
+		if (!channel->command)
+			dma_async_issue_pending(channel->dma_chan);
+	}
+
+	return;
+
+err:
+	/*
+	 * Descriptors submitted before the failure are orphaned on the
+	 * channel (their callbacks reference this transaction); terminate
+	 * the channel and retire everything in flight, including this
+	 * transaction, as cancelled.
+	 */
+	dmaengine_terminate_sync(channel->dma_chan);
+	bam_channel_trans_cancel(trans->dma_subsys, channel);
+}
+
+/* BAM transport operations */
+static const struct ipa_dma_ops bam_dma_ops = {
+	.setup			= bam_setup,
+	.teardown		= bam_teardown,
+	.exit			= bam_exit,
+	.suspend		= bam_suspend,
+	.resume			= bam_resume,
+	.channel_tre_max	= bam_channel_tre_max,
+	.channel_start		= bam_channel_start,
+	.channel_stop		= bam_channel_stop,
+	.channel_reset		= bam_channel_reset,
+	.channel_suspend	= bam_channel_suspend,
+	.channel_resume	= bam_channel_resume,
+	.channel_update		= bam_channel_update,
+	.trans_commit		= bam_trans_commit,
+};
+
+/* Initialize the BAM DMA channels.
+ * Actual hardware initialization is handled by the BAM_DMA driver.
+ */
+int bam_init(struct ipa_dma *bam, struct platform_device *pdev,
+	     enum ipa_version version, u32 count,
+	     const struct ipa_gsi_endpoint_data *data)
+{
+	struct device *dev = &pdev->dev;
+	u32 i;
+	int ret;
+
+	bam->dev = dev;
+	bam->version = version;
+	bam->channel_count = BAM_CHANNEL_COUNT_MAX;
+
+	/* Assign the operations before anything can dispatch through
+	 * them: bam_channel_init() below reaches ipa_channel_tre_max()
+	 * via ipa_channel_trans_init().
+	 */
+	bam->ops = &bam_dma_ops;
+
+	/* BAM uses NAPI on all channels.  Create a dummy network device
+	 * for the channel NAPI contexts to be associated with.
+	 */
+	bam->dummy_dev = alloc_netdev_dummy(0);
+	if (!bam->dummy_dev)
+		return -ENOMEM;
+
+	ret = bam_channel_init(bam, count, data);
+	if (ret)
+		goto err_free_netdev;
+
+	/*
+	 * Hand the IPA-specific BAM configuration to the BAM_DMA driver,
+	 * which applies it without knowing that it is serving IPA.  Any
+	 * channel's dma_device reaches the shared BAM instance.
+	 */
+	ret = -ENODEV;
+	for (i = 0; i < bam->channel_count; i++) {
+		struct dma_chan *dma_chan = bam->channel[i].dma_chan;
+
+		if (dma_chan) {
+			struct dma_device *dma_dev = dma_chan->device;
+
+			ret = bam_dma_set_config(dma_dev, &ipa_bam_config);
+			break;
+		}
+	}
+
+	if (ret) {
+		dev_err(dev, "failed to configure BAM: %d\n", ret);
+		bam_channel_exit(bam);
+		goto err_free_netdev;
+	}
+
+	mutex_init(&bam->mutex);
+	INIT_DELAYED_WORK(&bam->poll_work, bam_poll_work);
+
+	return 0;
+
+err_free_netdev:
+	free_netdev(bam->dummy_dev);
+
+	return ret;
+}
diff --git a/drivers/net/ipa/ipa_data.h b/drivers/net/ipa/ipa_data.h
index 3eb9dc2ce339..dc744d46d31a 100644
--- a/drivers/net/ipa/ipa_data.h
+++ b/drivers/net/ipa/ipa_data.h
@@ -120,6 +120,7 @@ struct ipa_endpoint_data {
  * @channel_id:	GSI channel ID
  * @endpoint_id: IPA endpoint ID
  * @toward_ipa:	direction of data transfer
+ * @channel_name:	Name of the DMA channel, for BAM-based transports
  * @channel:	GSI channel configuration data (see above)
  * @endpoint:	IPA endpoint configuration data (see above)
  */
@@ -128,6 +129,7 @@ struct ipa_gsi_endpoint_data {
 	u8 channel_id;
 	u8 endpoint_id;
 	bool toward_ipa;
+	const char *channel_name;	/* used only for BAM DMA channels */
 
 	struct gsi_channel_data channel;
 	struct ipa_endpoint_data endpoint;
diff --git a/drivers/net/ipa/ipa_dma.h b/drivers/net/ipa/ipa_dma.h
index 9772dcaad38d..92ebae75b805 100644
--- a/drivers/net/ipa/ipa_dma.h
+++ b/drivers/net/ipa/ipa_dma.h
@@ -183,6 +183,7 @@ struct ipa_dma {
 
 	/* BAM channels may not deliver their completion interrupt; poll */
 	struct delayed_work poll_work;
+	bool poll_disabled;	/* Stop polling (set while suspended) */
 };
 
 /**

-- 
2.56.1

