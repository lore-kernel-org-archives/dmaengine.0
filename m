Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647604;
	b=sImMIfDkKf3UJ2OH/5d2fH28omqLqdtS/n5VddiGpUK3LCbtcURDwlXLw7FHuSILcZ7/
	 Q5/jPFDG4LplCIYsa0YtIm2Zr+pIsqn96SLIXhD61eeb/9JTlt2B61WOp1kkSiiJswgH8
	 HuW5m6Sf45BlVSuMFIe94PgFTIDySoZowPL3nMZSj1ZDdWryM9LuOG9yIOjFUywpVR4f1
	 ZtLwpJS4GrWYB3/6FRsmow6rTtJ9rQnqgzD73tbpmbzee1YbrMff+kI/bTjktYRG9KtUO
	 K4+qNyHTtbEeJAm3pB6/SJrG+Z6zzrdKhepGnLA5FOqiVECRyFkSNExQhnOB/aQ9sJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647604;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kquu8Qv7+3lWDwjajCVFUdy2YE3s7nXfAUBv64vLgI8=;
	b=n45O8Cop/6fgTuu/eEFL83GOzBk68OngSIQpAcj2x6LAJul3XxbVt3H9Q74GKghh21aQ
	 A4LLXM0FYDwjKrcxxpwhhwchK3ZHA8+Lbj8BkDbcxKl/DevU/EVhkQYIfhcPQZly0JtGH
	 zrLzsvTLUz6+b73ovpwu172mx7b1dqxTsDLdk5iZ7GtUhjV1Tvg5SgAMtdTq3J91Jzb0A
	 9UT6vUT4Taod+vR22ZqXYnCaarco0OxbLIWhiwqtq79i7wYDYDsOtZSTZBEg86oXXgsKn
	 jzhYqFsExbVFJYjFQxNWfz2kZLKelX/ieW6AbqCqiwFlFn4BL6pcde51aRGp2bkXozA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b="ylj/Y0sV";
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=CEm6ytZr;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414C760A3802;
	Mon,  7 Dec 2026 12:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 414C760A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ylj/Y0sV;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=CEm6ytZr
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647601; bh=kquu8Qv7+3lWDwjajCVFUdy
	2YE3s7nXfAUBv64vLgI8=; b=ylj/Y0sVMaEmjz9jywSDYZR3bOywUUoqSzmTS/eb4GJfMWvHOg
	I+WppiE5h83YmaMhbhjjDYaxvbTsdoK9rNAA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647601; bh=kquu8Qv7+3lWDwjajCVFUdy
	2YE3s7nXfAUBv64vLgI8=; b=CEm6ytZrTZCS9XHXZF5edA8653VeUNQjRR0ArpWP9/O8VOW5bX
	OblLOK9olHFckD5wA5KTLHxwPSOJZRdYN61w5Ig4coaFNMPBqtpArGdJ8hgX+4Ftc9Hu37KmXMa
	eI0q0u17YBz0CGosakkHHQJY7yTk++poT4c4zQtUBqlqHP3UUPnoniJ7ooMEk0xhVLTVjKNaNoU
	bV/FXA9f/8PK20EmGtEnF1ibOoYSeH6MKS44LKcb07bxuy4QCO0uk9VW5mZzLf4vaN2N6XB2Xao
	LvQO6fS3154kGgg1iRsqfey4o0/KbkK6svuY4rOxVlQ8CIbGbGzn3zUb1QSWp6sp2ew==;
Message-Instance: m=1; h=sha256:t0y5Nkzf8mdCr4Ghrf/pgVGi+zGeeUCi5e47bXII
	084=:n6vapXIWjZpbTZ4TgDNMfQioyKHsHqRAwTWbP1mOpIU=;
DKIM2-Signature: i=1; m=1; t=1796647601; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PHBhYmVuaUByZWRoYXQuY29t
	Pg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5l
	bC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2
	Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:u4Cgymde/hUTscHh3hRmV/lGnWE4i3ZboHaIN9YC
	1zqjyNyrVlIbaQgpREnEnuclcuHQjvHoqKRZbh0VyzVgAw==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:C6K7epQ7sVmUGohfsYsj1BLarrDJWwAok9K6E2EhPCFdc75k
	eB3ntSQrxGJulek3BK/02JNXm3pgJYDfJDSH96RXxn0DU690gLvEWkO2+F8wbya2993mpxau
	ojo9aOHyv++PxsYBypF0edxWbcDvKGGQK6tR987tFw5erD8qGK2WU9RGbNQHUllKicYY85/M
	zsAtfmqJX9+UQ62uv7f3yUtkrBXpsiAHTyOQaqcFstF2XOfPTHoXw68PThifnMESbhVMYJ+c
	gmxHjrPF+1E/gqUyu6IrykfeAGAgXmAlk7UaweX0xPjsQzc32PS3460tnaamxHt/cIqHXIWq
	AteckA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:36 +0300
Subject: [PATCH 06/16] net: ipa: add support for using BAM as a DMA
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
Message-Id: <20261207-qcom-ipa2-support-v1-6-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
In-Reply-To: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=16612;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=n6vapXIWjZpbTZ4TgDNMfQioyKHsHqRAwTWbP1mOpIU=;
 b=xqcwp30rXksAjzjYme8syLjq9Dol/wWuVH2HYTdqPux8WqqS74upfulp+giplvxU6upPRdj+f
 rCwvgdkwY2aDQUJG7fv9bq4ekm/8lBG80FA391sTSIRCs7YjQ+wRK/0
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/bam.c | 580 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 580 insertions(+)

diff --git a/drivers/net/ipa/bam.c b/drivers/net/ipa/bam.c
new file mode 100644
index 000000000000..7f3a44c26873
--- /dev/null
+++ b/drivers/net/ipa/bam.c
@@ -0,0 +1,580 @@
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
+ * descriptor FIFO lives in memory owned by the AP.  The BAM's global
+ * configuration and per-pipe thresholds are set up by the qcom_bam_dma
+ * driver using the "qcom,ipa-bam" device tree properties.  IPA immediate
+ * commands are transferred one at a time, each in one BAM transfer.
+ */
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
+	/* Take a reference to keep it from completing before we give the
+	 * completed transactions back to the transaction layer.
+	 */
+	refcount_inc(&trans->refcount);
+
+	/* For RX channels the received byte count has already been recorded
+	 * in trans->len by the DMA completion callbacks.  For TX channels
+	 * report the number of transactions and bytes this completion
+	 * represents up the network stack.
+	 */
+	if (channel->toward_ipa)
+		gsi_trans_tx_completed(trans);
+
+	ipa_trans_move_complete(trans);
+
+	ipa_trans_free(trans);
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
+	struct dma_slave_config bam_config;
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
+	if (channel->command)
+		ipa_cmd_pool_exit(channel);
+	ipa_channel_trans_exit(channel);
+	dmaengine_terminate_sync(channel->dma_chan);
+	dma_release_channel(channel->dma_chan);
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
+	schedule_delayed_work(&bam->poll_work, msecs_to_jiffies(BAM_POLL_MS));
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
+static int bam_channel_stop(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+
+	return dmaengine_terminate_sync(channel->dma_chan);
+}
+
+static void bam_channel_reset(struct ipa_dma *bam, u32 channel_id, bool doorbell)
+{
+	bam_channel_stop(bam, channel_id);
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
+	/* No-op for now */
+}
+
+static void bam_resume(struct ipa_dma *bam)
+{
+	/* No-op for now */
+}
+
+static void bam_trans_callback(void *arg)
+{
+	struct ipa_trans *trans = arg;
+
+	ipa_trans_complete(trans);
+}
+
+/* RX: the BAM reports how much of each buffer it did not receive as the
+ * DMA residue; subtract it from the expected total in trans->len.  On a
+ * failure result the residue is undefined, so leave trans->len alone.
+ */
+static void bam_rx_result_callback(void *arg,
+				   const struct dmaengine_result *result)
+{
+	struct ipa_trans *trans = arg;
+
+	if (result->result == DMA_TRANS_NOERROR)
+		trans->len -= result->residue;
+}
+
+/* RX, last descriptor of a transaction: account for the residue, then
+ * hand the transaction to the transaction layer.  Intermediate
+ * descriptors complete before the last one, so trans->len is final by
+ * the time this runs.
+ */
+static void bam_rx_last_result_callback(void *arg,
+					const struct dmaengine_result *result)
+{
+	bam_rx_result_callback(arg, result);
+	ipa_trans_complete(arg);
+}
+
+static void bam_trans_commit(struct ipa_trans *trans, bool unused)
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
+			return;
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
+			return;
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
+	ipa_trans_move_pending(trans);
+
+	dma_async_issue_pending(channel->dma_chan);
+}
+
+/* Initialize the BAM DMA channels.
+ * Actual hardware initialization is handled by the BAM_DMA driver.
+ */
+int bam_init(struct ipa_dma *bam, struct platform_device *pdev,
+	     enum ipa_version version, u32 count,
+	     const struct ipa_gsi_endpoint_data *data)
+{
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	bam->dev = dev;
+	bam->version = version;
+	bam->channel_count = BAM_CHANNEL_COUNT_MAX;
+
+	bam->setup = bam_setup;
+	bam->teardown = bam_teardown;
+	bam->exit = bam_exit;
+	bam->suspend = bam_suspend;
+	bam->resume = bam_resume;
+	bam->channel_tre_max = bam_channel_tre_max;
+	bam->channel_start = bam_channel_start;
+	bam->channel_stop = bam_channel_stop;
+	bam->channel_reset = bam_channel_reset;
+	bam->channel_suspend = bam_channel_suspend;
+	bam->channel_resume = bam_channel_resume;
+	bam->channel_update = bam_channel_update;
+	bam->trans_commit = bam_trans_commit;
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

-- 
2.56.1

