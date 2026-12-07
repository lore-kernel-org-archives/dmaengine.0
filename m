Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647620;
	b=BRSz3n5bowiWIpzRfVAXy4lP5DSWlg5YxcMWLWtyjLjy8ng+7DNOC/oLgWUG2VqkVedE
	 Yk8snr2Ud/UBFy87dxE0m0QjiCppGTdEoR6kAkwNv4kGWSPmEGP0YLvYpX64hBuO4BS9Z
	 iOI0XKw0VMA1JcyMX56DMZEiCltDKMNIOgsvkik4sG1BG9dbUOh5NQm/JUsba/ANI/ATr
	 dahfktfpt7OwS/Hf+ac9gnAuf1TZ/Vu8crCmKJvdBDDDbRjbMfltE3SA2L4HnRAoNVTo8
	 j2+JsvD9nT3enJ7+YmCNrJSFTjeH6idszJL+UrofS4CWHwMwU+U+lfTJAWcfLg6b1CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647620;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DPtmgX6ea8rkOfzPRVnlZKi2pSAtrdGXJKIv3hms8yE=;
	b=VEygGRB7TIrCHsfKDYef/np7kkOpLMOEAEqYUvuLxaCRhDSNp8j/4MVZZ8sOsulMcZbV
	 An1RAEEIoM6zvxyVZBiIsZF0Qf9PMN0oySX/zMMpleX+cXinFd2b+5tuZCj/G9/AJWLFF
	 +CGGZMQYACvfePIKXkYELrmT9f7yvqxuNEapxTCRdvzO2dNotGMFLhWf6F+bJss/0bH1K
	 TXJEDgQPkWRNhZX7/NahiLCsnfbpOx7fxntfoTGCcAPzJk0mP9krvvOyHWft8VdxI6e+L
	 BeK3R+YsESclOz9sO0rBPxORRMx3RmkbuhkXy7yAVf4AZL/EXQZdyOdRcDL0FGnKRLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b="N//QV9Gd";
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=q46BlTM7;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10440606A339;
	Mon,  7 Dec 2026 12:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10440606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=N//QV9Gd;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=q46BlTM7
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647610; bh=DPtmgX6ea8rkOfzPRVnlZKi
	2pSAtrdGXJKIv3hms8yE=; b=N//QV9GdtvtYLA8K6Sn/S/gbq0D1cMZwroPGJl98u+GsJD7GFq
	PmD151hO4OMncsElBThIhIos1cp7TTRSiLAA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647610; bh=DPtmgX6ea8rkOfzPRVnlZKi
	2pSAtrdGXJKIv3hms8yE=; b=q46BlTM7MtlkzQnSGhtlvO/mhai7bqVa7zLqUPP6r8kybaA4BU
	Rq+ooMTlUrFl9yMJtl95xkTX2LbkY1dYT+S4ac9IXdjbiDgd9+t+LZOWeKQwYHvEJYj3WgzTojT
	z41spFvXvuqoRCDQeGBy1HS1ANbtvS40jjh8zPhi5Bb9U4VDKpyCuQZy9DsrwQQEAb5/YEZp0H2
	gEeoVhIVwAanNdIctCj5/i75SZoKFOOP04dwQCNrFTLkIo0lrqWbNXZ0eKsd+By/IGic2O4zd8f
	aJSzbIbpz3r1y6kBq3lOwcPfXwRyZ3DFMSOm62kycMXRd2hQLKaAW/mVzakU7IesUhg==;
Message-Instance: m=1; h=sha256:T2busBsCbYMhrLaI1mcUnJVbIfX13wsnHJCxqkar
	5Ns=:U6t4vgXfjS7Pqf4ZwJQDcPVxbSE/VHhP6fFx5/OKMJI=;
DKIM2-Signature: i=1; m=1; t=1796647610; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:Ehw9RcVHwIFX7MAy
	/+lcpOmutQaWef79iAnqreeioiK51VJ5k7bteGETPY20nuWW2T1/MTXELUpAG8Wm9N2nDQ==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABMnNEA=|v2-rsa-20261206:rsa-sha256:TxWOmoNQc2uz2l6XwjypFmivi1w+
	bKMUDqQ3Q2ZshpBc+7KlbgUzAAPNFdoz6fYKWbpB2OmJ6YI48HE+fjQwoUkM+jeQzXDP/XuD
	axBir9nRuVhyVglKCPO5eTCWXIGT5hq8P6VBkFdt/txQB05YRqAbI9+SPp/dk1NnCeRsKazZ
	jMx9yJoE4+3bakbLO9qgEhxmqh/3szsXMw0m2YjmdO2wtRZwGsCIgHWDm4JSIvuNi0KOi+Na
	g1I70BChklulLdqVj8I2wdUYvE5+PwjNG0WNeB3NzySihPePMDUz9afH/QkpnvoBDRAR1PGV
	8fOt63wtnDZbFNoWr+7d6yTqAA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:43 +0300
Subject: [PATCH 13/16] net: ipa: add IPA v2.6L initialization sequence
 support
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
Message-Id: <20261207-qcom-ipa2-support-v1-13-b8c03d7f69d2@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=4436;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=U6t4vgXfjS7Pqf4ZwJQDcPVxbSE/VHhP6fFx5/OKMJI=;
 b=I7dMzMUMPCYTsA/7Zmloi5ogAyYX2Zcggb3n9xFMhaFJWnNepxMi7U+kltJ4gcGepEbbXx6YR
 mf7pnFb/IOEA8A8iFCtOZA5SLcTsHIzbQs6Y0ThF8F9kBD1CYR7vzmr
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_main.c     | 34 +++++++++++++++++++++++++++++-----
 drivers/net/ipa/ipa_resource.c |  4 ++++
 drivers/net/ipa/ipa_smp2p.c    | 11 +++++++++--
 3 files changed, 42 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index 3c05fadbd452..5cee1b2bf4d4 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -509,6 +509,22 @@ static void ipa_hardware_dcd_deconfig(struct ipa *ipa)
  */
 static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
 {
+	const struct reg *reg;
+
+	/* IPA v2.x requires a software reset and the core clock enabled */
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		reg = ipa_reg(ipa, COMP_SW_RESET);
+		iowrite32(1, ipa->reg_virt + reg_offset(reg));
+		iowrite32(0, ipa->reg_virt + reg_offset(reg));
+
+		reg = ipa_reg(ipa, COMP_CFG);
+		iowrite32(1, ipa->reg_virt + reg_offset(reg));
+
+		ipa_hardware_config_bcr(ipa, data);
+
+		return;
+	}
+
 	ipa_hardware_config_bcr(ipa, data);
 	ipa_hardware_config_tx(ipa);
 	ipa_hardware_config_clkon(ipa);
@@ -528,7 +544,8 @@ static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
 static void ipa_hardware_deconfig(struct ipa *ipa)
 {
 	/* Mostly we just leave things as we set them. */
-	ipa_hardware_dcd_deconfig(ipa);
+	if (ipa->version > IPA_VERSION_2_6L)
+		ipa_hardware_dcd_deconfig(ipa);
 }
 
 /**
@@ -878,8 +895,12 @@ static int ipa_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_mem_exit;
 
-	ret = gsi_init(&ipa->dma_subsys, pdev, ipa->version, data->endpoint_count,
-		       data->endpoint_data);
+	if (IPA_HAS_GSI(ipa->version))
+		ret = gsi_init(&ipa->dma_subsys, pdev, ipa->version,
+			       data->endpoint_count, data->endpoint_data);
+	else
+		ret = bam_init(&ipa->dma_subsys, pdev, ipa->version,
+			       data->endpoint_count, data->endpoint_data);
 	if (ret)
 		goto err_mem_exit;
 
@@ -914,8 +935,11 @@ static int ipa_probe(struct platform_device *pdev)
 		goto done;
 
 	if (loader == IPA_LOADER_SELF) {
-		/* The AP is loading GSI firmware; do so now */
-		ret = ipa_firmware_load(dev);
+		/* The AP is loading GSI firmware; do so now.  IPA v2.x
+		 * (BAM) has no GSI firmware to load.
+		 */
+		if (ipa->version > IPA_VERSION_2_6L)
+			ret = ipa_firmware_load(dev);
 		if (ret)
 			goto err_deconfig;
 	} /* Otherwise loader == IPA_LOADER_SKIP */
diff --git a/drivers/net/ipa/ipa_resource.c b/drivers/net/ipa/ipa_resource.c
index 1b0c4695c32a..8ff5d63b4dce 100644
--- a/drivers/net/ipa/ipa_resource.c
+++ b/drivers/net/ipa/ipa_resource.c
@@ -164,6 +164,10 @@ int ipa_resource_config(struct ipa *ipa, const struct ipa_resource_data *data)
 {
 	u32 i;
 
+	/* IPA v2.x has no resource groups to configure */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		return 0;
+
 	if (!ipa_resource_limits_valid(ipa, data))
 		return -EINVAL;
 
diff --git a/drivers/net/ipa/ipa_smp2p.c b/drivers/net/ipa/ipa_smp2p.c
index 331c00ad02c0..ebec1ef6cf73 100644
--- a/drivers/net/ipa/ipa_smp2p.c
+++ b/drivers/net/ipa/ipa_smp2p.c
@@ -228,6 +228,10 @@ ipa_smp2p_init(struct ipa *ipa, struct platform_device *pdev, bool modem_init)
 	u32 valid_bit;
 	int ret;
 
+	/* IPA v2.x uses plain IPA interrupts instead of SMP2P */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		return 0;
+
 	valid_state = qcom_smem_state_get(dev, "ipa-clock-enabled-valid",
 					  &valid_bit);
 	if (IS_ERR(valid_state))
@@ -309,6 +313,9 @@ void ipa_smp2p_exit(struct ipa *ipa)
 {
 	struct ipa_smp2p *smp2p = ipa->smp2p;
 
+	if (!smp2p)
+		return;
+
 	if (smp2p->setup_ready_irq)
 		ipa_smp2p_irq_exit(smp2p, smp2p->setup_ready_irq);
 	ipa_smp2p_panic_notifier_unregister(smp2p);
@@ -326,7 +333,7 @@ void ipa_smp2p_irq_disable_setup(struct ipa *ipa)
 {
 	struct ipa_smp2p *smp2p = ipa->smp2p;
 
-	if (!smp2p->setup_ready_irq)
+	if (!smp2p || !smp2p->setup_ready_irq)
 		return;
 
 	mutex_lock(&smp2p->mutex);
@@ -345,7 +352,7 @@ void ipa_smp2p_notify_reset(struct ipa *ipa)
 	struct ipa_smp2p *smp2p = ipa->smp2p;
 	u32 mask;
 
-	if (!smp2p->notified)
+	if (!smp2p || !smp2p->notified)
 		return;
 
 	ipa_smp2p_power_release(ipa);

-- 
2.56.1

