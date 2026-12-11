Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797020282;
	b=KsWzLMSlGUvma4IF5xCP0JJwjp+S3SPWMZtkIHR5FqrZbDnR9G4DPTRPNu68K0y+L6Dy
	 WDHXCZkHom2c+G1Cc2eEtd/xPgZ+edisf4jAP6qBKmOqMk7W0rVm7pLyYnqOZYzhBt1wH
	 9aEcrlwcTLysHWfsW+mIXCcMnacFT+9QZGys7umaKllrS9H1tOIDnBTJZ1E2I480fCUWM
	 2bbMmZrW5/0mnxLzLj8ouq3RhHIk//Oe8dLbyJg1IV3eyeEaHaCXl0wgPI7e24luRi2PQ
	 5AJnOCoYInlJ5vc9j5fgpX7RmUwWm7piPQu/7Q7pVEM31oCInrScXB3uHETHugR5R/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020282;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lxJNVUjPZi6lEqMkPQ/mHQVCoiTa+zCrAaG+3/RT1R0=;
	b=iZcAfAl5v+Jz6sduveVNQro+/dy52NtgEOvD4f+GDn8g0w/spcbEVoJCSE8U9YCqQaY5
	 su7Vg/WGWtego5UmdFw3Xo4LhhHiXg/gx4oe42aZay2rrkyxpDBwjxS7FK3yXhNmXcp+e
	 SijqpdoXmTJCXI4xFtjMLU6GV6mKJw28esObT40fuNKDAiQXv00EoFdn1Dx/IkmkPzy1l
	 RnL39FYBAMXkGy0vF0A3w4rTptZC7Mc227Uup5av9dhQ4zdUe0WfzVmW8gAqHN9EyyMcQ
	 F5O9i+SGUWDjCSOEzHZ8NXfsmV37yVnSsxZ5ieW1MYA/HI6KJTZrHUDoJDPK7g5F+Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R68z3OT5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AE0606A334;
	Fri, 11 Dec 2026 20:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R68z3OT5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797020282;
	b=N6t28zVy/B2IUrN/lv8Lb4OJ2IIBe4/bJ+OKLV3fpiRvJJqiEXZW8Adn0fHOa5fwtyhI
	 3oxSurFlzLFZv/eojZuAkaJ7rEh5DT4DGVSCnuZ5yYXrs+LT2pHW0tYKVg/oDSYPYxY3l
	 ArjG0XNtLlO/WUcz4U9c1SV+SNSzcdeuaFb5fP4H7bWmyqlYXUushK8jk7PLtjt94L4oO
	 z572c9r/LMBVEngqjJywoAZS75qGlQkTz4pX3ZROtuyMRL9gZoPI/x4d4YCb/enPuZJyF
	 dq806WJQxgfPgACnHc0fuUVvedYQC8ame4LTaboAQ3vKBonj+EQDwGWNY4cVsBB9hAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797020282;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lxJNVUjPZi6lEqMkPQ/mHQVCoiTa+zCrAaG+3/RT1R0=;
	b=meUUXQslQF/LzveND1PA/AgGgLPfPN0Ak+wdl3a+S8Ui0AyelGbrB576AtAWU9J8zMvQ
	 5s7ljc00wlFjfQrqdApdXKGDsRtIuboT1ze/2zKfZ9P6/NzRpVqVdADgsJx8WmfRS9Q4V
	 V5bU7m9Oho5Ed1ivRAWsSbWDwGu6HVR/0z2ZH+1giSo+C6quzDf5l832ECTAx5RfBN7jp
	 hG+vw/UniKehmse4Khz59l8A4ZQvIjxLnxU/JeeWGQZtichh93o2Y6kXEo0fHAXt2HFtt
	 9M3/saDRaFSJj07E3fabR/vOovbVUoIC/fG6mIfkbNLBTQT+SP0Gmahn/kVNU7RrBGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE2F91F01808;
	Fri, 11 Dec 2026 20:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020282;
	bh=lxJNVUjPZi6lEqMkPQ/mHQVCoiTa+zCrAaG+3/RT1R0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R68z3OT5s9j5AENneKOqjrV8F/L5tuq4jthomHDliw3+rpMViFxYK00WauB9jeKfV
	 +bjtyNTn6Nhq6FO353sNZXd8qt3vSqw+Hv59NSR7gDrrGhFeHbp/W8qdgaGAnyNDXP
	 7kAjk/6V0uwpMuwHx40/jrPwaSK3I8QFN1Gas48cqp5LomZdyNDumR4uEduB6n8mZ0
	 /EHe8OCmaKi2Jc0mQ+TNY4JlempDjunofqIOOQfpD9BGJOVZ/HkyTYYGlDjnmkAzuj
	 0gh4If8DlvE5bNupJAVt/Jz2wSK38EEb5XwhW2jAir5UJFaPDE2weimHB9i5rbQ7Nm
	 UuGcRIHzBhoUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 039BE52A1C;
	Fri, 11 Dec 2026 20:17:49 +0000 (UTC)
From: Sai Sree Kartheek Adivi via B4 Relay <devnull+s-adivi.ti.com@kernel.org>
Date: Sat, 12 Dec 2026 01:47:45 +0530
Subject: [PATCH v14 12/20] dmaengine: ti: k3-udma: pin owning module while
 glue clients hold a udma_dev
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
Message-Id: <20261212-dma-upstream-v13-v14-12-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
In-Reply-To: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sebin Francis <sebin.francis@ti.com>, 
 Sai Sree Kartheek Adivi <s-adivi@ti.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797020263; l=4014;
 i=s-adivi@ti.com; s=20261124; h=from:subject:message-id;
 bh=D/3IHRp+pCqI16OrJFlIjnW2rfDRBhxJ7oYhxdJSfRs=;
 b=VFFd7/ZjwZpmKMSGNBkKDuO9tHqURrSI7bIn6BtNYUe2S7RYjCI6D9MOk32O1czgASKHmL836
 35LrZEkQ9qlDQPe/txp4RqpMRM6qemPv/RU+Dj/g/Qa5EcnMFUkab6+
X-Developer-Key: i=s-adivi@ti.com; a=ed25519;
 pk=EtOwVxmXDuYMgw3DqFtPDBpf8ZvbO89w1fJm4w5yPI8=
X-Endpoint-Received: by B4 Relay for s-adivi@ti.com/20261124 with
 auth_id=1627
X-Original-From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
Reply-To: s-adivi@ti.com
Content-Transfer-Encoding: 7bit

From: Sai Sree Kartheek Adivi <s-adivi@ti.com>

k3_udma_glue clients obtain a struct udma_dev pointer via
of_xudma_dev_get() and keep using it afterwards (e.g. through function
pointers like ud->psil_pair) well beyond the call that returned it.
This bypasses the dmaengine core's own try_module_get() protection,
leaving no guard against the k3-udma driver module being unloaded
while a glue client still holds a live reference.

Set ud->ddev.owner so the module can be identified, take a reference
on it in of_xudma_dev_get() with try_module_get(), and add
xudma_dev_put() to release it. Update k3_udma_glue_release_tx_chn()
and k3_udma_glue_release_rx_chn() to call xudma_dev_put() when
releasing their channels.

Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
---
 drivers/dma/ti/k3-udma-glue.c    |  5 +++++
 drivers/dma/ti/k3-udma-private.c | 21 ++++++++++++++++++++-
 drivers/dma/ti/k3-udma.c         |  1 +
 drivers/dma/ti/k3-udma.h         |  1 +
 4 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/ti/k3-udma-glue.c b/drivers/dma/ti/k3-udma-glue.c
index f10f61a40f914..34b282d9a727a 100644
--- a/drivers/dma/ti/k3-udma-glue.c
+++ b/drivers/dma/ti/k3-udma-glue.c
@@ -466,6 +466,9 @@ void k3_udma_glue_release_tx_chn(struct k3_udma_glue_tx_channel *tx_chn)
 		device_unregister(&tx_chn->common.chan_dev);
 		tx_chn->common.chan_dev.parent = NULL;
 	}
+
+	if (!IS_ERR_OR_NULL(tx_chn->common.udmax))
+		xudma_dev_put(tx_chn->common.udmax);
 }
 EXPORT_SYMBOL_GPL(k3_udma_glue_release_tx_chn);
 
@@ -1258,6 +1261,8 @@ void k3_udma_glue_release_rx_chn(struct k3_udma_glue_rx_channel *rx_chn)
 		device_unregister(&rx_chn->common.chan_dev);
 		rx_chn->common.chan_dev.parent = NULL;
 	}
+
+	xudma_dev_put(rx_chn->common.udmax);
 }
 EXPORT_SYMBOL_GPL(k3_udma_glue_release_rx_chn);
 
diff --git a/drivers/dma/ti/k3-udma-private.c b/drivers/dma/ti/k3-udma-private.c
index 44c097fff5ee6..2f40dc1b01a73 100644
--- a/drivers/dma/ti/k3-udma-private.c
+++ b/drivers/dma/ti/k3-udma-private.c
@@ -48,16 +48,35 @@ struct udma_dev *of_xudma_dev_get(struct device_node *np, const char *property)
 	}
 
 	ud = platform_get_drvdata(pdev);
-	put_device(&pdev->dev);
 	if (!ud) {
+		put_device(&pdev->dev);
 		pr_debug("UDMA has not been probed\n");
 		return ERR_PTR(-EPROBE_DEFER);
 	}
 
+	/*
+	 * Callers keep using ud (via function pointers stored in it, e.g.
+	 * ud->psil_pair) after this call returns, bypassing the dmaengine
+	 * core's own try_module_get() protection. Pin the owning driver's
+	 * module here so it can't be unloaded out from under a live glue
+	 * client; xudma_dev_put() releases it.
+	 */
+	if (!try_module_get(ud->ddev.owner)) {
+		put_device(&pdev->dev);
+		return ERR_PTR(-ENODEV);
+	}
+
+	put_device(&pdev->dev);
 	return ud;
 }
 EXPORT_SYMBOL(of_xudma_dev_get);
 
+void xudma_dev_put(struct udma_dev *ud)
+{
+	module_put(ud->ddev.owner);
+}
+EXPORT_SYMBOL(xudma_dev_put);
+
 struct device *xudma_get_device(struct udma_dev *ud)
 {
 	return ud->dev;
diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
index 8a8e2b5e0f473..1df869ecab2cb 100644
--- a/drivers/dma/ti/k3-udma.c
+++ b/drivers/dma/ti/k3-udma.c
@@ -2693,6 +2693,7 @@ static int udma_probe(struct platform_device *pdev)
 	}
 
 	ud->ddev.dev = dev;
+	ud->ddev.owner = THIS_MODULE;
 	ud->dev = dev;
 	ud->psil_base = ud->match_data->psil_base;
 
diff --git a/drivers/dma/ti/k3-udma.h b/drivers/dma/ti/k3-udma.h
index 67800d4a7815a..eb1c95267d1c9 100644
--- a/drivers/dma/ti/k3-udma.h
+++ b/drivers/dma/ti/k3-udma.h
@@ -653,6 +653,7 @@ int xudma_navss_psil_unpair(struct udma_dev *ud, u32 src_thread,
 			    u32 dst_thread);
 
 struct udma_dev *of_xudma_dev_get(struct device_node *np, const char *property);
+void xudma_dev_put(struct udma_dev *ud);
 struct device *xudma_get_device(struct udma_dev *ud);
 struct k3_ringacc *xudma_get_ringacc(struct udma_dev *ud);
 u32 xudma_dev_get_psil_base(struct udma_dev *ud);

-- 
2.56.1


