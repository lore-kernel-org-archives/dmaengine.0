Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937979;
	b=gLeF5GjgEKfHBHLZp9z4VH76OzkbxKPBwgTvejR8YUh7oMhN6kvWxYQfvKKJ5iycfJcZ
	 nVlCKUlcRL0ha9hPANBKvEGsaA+ug+ZtVsYgAsnm6PWg+LFss8Dba7KLnIvajkLCZ4IqV
	 VXJaCgTmraDHGHAqLXUQ+IwydyLdygYSAIyA1q7qFZQ4VYDJzGveNPT68zvjsl3AmxhI/
	 yn4BYCdSb23WsJ+T6F+KwRwCdDtCArKuzlPJ6YKOufJwoCkFTUojXO3+zA5LN8T8ojpeL
	 GMfXlBc3wySwEFL/4tWPLFP1+YWLcIav3TsEc33LwSzh19PDRRRNWBij3ADka2VByjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937979;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VXwLG2BuUkLEPjF35BOGLozNFlcYbwX9y+sz9SWU92s=;
	b=ixyHKUpXtCa6vkuboq3Yefmyf3yldfeZY+SiVrgQqNBeve5MvMdzRie0tpZvTIpG4oZ/
	 otrDd1QtRK8Dk9JAvwBJHSzFwXrkaqXtUQYc/SziK6tacMHZuiVsLULXkrOmfMl+ajKFg
	 8ybIf9wo9IqpsOojESg897Dhjj/JJWPT9FNxzOzCC+UrFoQNdK7/AxSNXppHhqxVK/+bf
	 Qmvnj3s8v95eiByvR2/j3FWXeunskPLXFW2rgtWjLmciz4q/2JBFFCawNUBGDR8Xlv8oY
	 7QL++GK/5hQoRGazRYs7hY5PY1AOku12KXk1MscE/CXij9lrEtH2qeoNXYk3uQJAbGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=fwkuIrzH;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=c1AJiLv9;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57BF606A329;
	Thu, 10 Dec 2026 21:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57BF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=fwkuIrzH;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=c1AJiLv9
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937973; bh=VXwLG2BuUkLEPjF35BOGLoz
	NFlcYbwX9y+sz9SWU92s=; b=fwkuIrzH7+b4vYt6j4OAbwqikKyMEL56NRYbDh7xmSElTibYXz
	o6PfduUFsiUjCs/DnbrNgJIUsZpSei5S1ACg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937973; bh=VXwLG2BuUkLEPjF35BOGLoz
	NFlcYbwX9y+sz9SWU92s=; b=c1AJiLv9/AV+vdC5jMHoWFFnXn0bDTW+mQxQ/U2pwJWhsyvsti
	Ax0rK6HAueFF3aiUW1YfQSY2KrhHP+zlJSBg3KobTK4wkwqtB1OipM9W2HyQFcWN75nSHJMmb9+
	2LHVOnn3vi8ZlZvbYCDkbcN/X/9G4p/B84oi561lSa0y7nOVZSnhFAt3wXQRjT+yVt60IN9S9Ow
	7nvJCKoiWx7u22rvxBVxMxyxNl3uInpmHC/4/rIO4K1br5Qy9iQH6glVHRJ+QhiFGIdg0eYlJKZ
	lgmzb/EBLo/s5WdwLwxPL/tVkvK+jKQL6kLbcb8xR83Qoz3WQu1MlWigo9fJLZsd8IQ==;
Message-Instance: m=1; h=sha256:NS/JtttcQh48AZA5O9vKEpNSerVtHrboGPeFxfCS
	QfI=:9SPaeBayi0G/0l4PsHDNqqwR/FT+jQc6p1xq2y8be+c=;
DKIM2-Signature: i=1; m=1; t=1796937973; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:rvyaHD19B7G3lWne
	aCf5bl5PwwFvxVirlnhgAvXZeQPUCMuG2BSHVybshXGKH8avZlowlEswNJAt1+h/q0ycBQ==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAoYJjY=|v2-rsa-20261206:rsa-sha256:fXryTOvUWVr//v2QMiuJgtWUXLNB
	dsh4XG3E8e7FCAMWGIw3COYYKL7rjG6nKvVvHo8jTjjuE8fbvuyMciWVGxdxXDujA4wr207g
	FRxgpEqNX0bSLi08dQlVFrJncsr8hpB3B/ZQh+/dHBKSwUf5LTkF+ABo7Kumjo5duyCdULqM
	Oa+1lTyC00TdMgPXwjwnckReP3ewzjC9K54F5IQdlQA8r6S07WFVybTBo2G2CETEG4br3BeB
	fh0qshomRFIpzV+Uelifc51Y2s7LTy6W4cFzLDk1M+F36oqOg50ZzblkEKv6dKQ2qmRf/PBt
	B/3I2dpEG0Wu+mRFxe6KajdLoQ==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:26:05 +0300
Subject: [PATCH v2 11/14] net: ipa: add IPA v2.6L initialization sequence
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
Message-Id: <20261211-qcom-ipa2-support-v2-11-262afa3b27bc@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=7623;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=9SPaeBayi0G/0l4PsHDNqqwR/FT+jQc6p1xq2y8be+c=;
 b=pQ4+AxLZLs78r+0DcOAv8/rbRroaodjF+eKfoZYHUnLNGeGM3qZ+/IqDndf/4WOV1UZNyptj7
 oemoVyx6/UPBOe4DMBN9Jg8ToQBiLCdMHyxOatwtCOv5id2WUbY5wDM
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x has no GSI, so the initialization sequence differs from v3.x
in several places:

- Hardware config: v2.x needs a software reset (COMP_SW_RESET) and the
  core clock enabled (COMP_CFG), instead of the v3.x TX/clock-on/
  compression/DCD sequence.  Also program the aggregation timer
  granularity (COUNTER_CFG), which is 0 after reset.

- DMA: use bam_init() instead of gsi_init(); there is no GSI to set up.

- Firmware: v2.x has no GSI firmware to load; skip the load, and treat
  the loader specification as IPA_LOADER_SKIP, so a modem-init or
  missing-property DT cannot leave the driver waiting for a load (or a
  Trust Zone firmware) that will never happen.

- SMP2P: v2.x uses plain IPA interrupts, so the SMP2P setup is skipped;
  the microcontroller panic notification is set up on its own (on panic,
  tell the uC to save state if the device is runtime-active), so the uC
  is still notified when the AP dies.

- Resource config: v2.x has no resource groups to configure.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_main.c     | 47 +++++++++++++++++++++++++++++++++-----
 drivers/net/ipa/ipa_resource.c |  4 ++++
 drivers/net/ipa/ipa_smp2p.c    | 51 +++++++++++++++++++++++++++++++++++++-----
 3 files changed, 92 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index 1e97e07dd436..96351e03deb0 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -502,6 +502,28 @@ static void ipa_hardware_dcd_deconfig(struct ipa *ipa)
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
+		/* Program the aggregation timer granularity; it is 0
+		 * after reset, and the endpoint configuration assumes
+		 * IPA_AGGR_GRANULARITY.
+		 */
+		ipa_hardware_config_timing(ipa);
+
+		return;
+	}
+
 	ipa_hardware_config_bcr(ipa, data);
 	ipa_hardware_config_tx(ipa);
 	ipa_hardware_config_clkon(ipa);
@@ -521,7 +543,8 @@ static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
 static void ipa_hardware_deconfig(struct ipa *ipa)
 {
 	/* Mostly we just leave things as we set them. */
-	ipa_hardware_dcd_deconfig(ipa);
+	if (ipa->version > IPA_VERSION_2_6L)
+		ipa_hardware_dcd_deconfig(ipa);
 }
 
 /**
@@ -823,6 +846,13 @@ static int ipa_probe(struct platform_device *pdev)
 	}
 
 	loader = ipa_firmware_loader(dev);
+
+	/* IPA v2.x (BAM) has no GSI firmware to load; the loader
+	 * specification is irrelevant.
+	 */
+	if (!IPA_HAS_GSI(data->version))
+		loader = IPA_LOADER_SKIP;
+
 	if (loader == IPA_LOADER_INVALID)
 		return -EINVAL;
 	if (loader == IPA_LOADER_DEFER)
@@ -872,8 +902,12 @@ static int ipa_probe(struct platform_device *pdev)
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
 
@@ -908,8 +942,11 @@ static int ipa_probe(struct platform_device *pdev)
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
index 331c00ad02c0..a1c0fe824799 100644
--- a/drivers/net/ipa/ipa_smp2p.c
+++ b/drivers/net/ipa/ipa_smp2p.c
@@ -122,6 +122,19 @@ static int ipa_smp2p_panic_notifier(struct notifier_block *nb,
 
 	smp2p = container_of(nb, struct ipa_smp2p, panic_notifier);
 
+	/* SMP2P is not used on IPA v2.x; just tell the microcontroller
+	 * to save state, and only if the device is runtime-active (a
+	 * panic must not wake it up).
+	 */
+	if (smp2p->ipa->version <= IPA_VERSION_2_6L) {
+		if (pm_runtime_get_if_active(smp2p->ipa->dev) > 0) {
+			ipa_uc_panic_notifier(smp2p->ipa);
+			pm_runtime_put_noidle(smp2p->ipa->dev);
+		}
+
+		return NOTIFY_DONE;
+	}
+
 	ipa_smp2p_notify(smp2p);
 
 	if (smp2p->power_on)
@@ -228,6 +241,28 @@ ipa_smp2p_init(struct ipa *ipa, struct platform_device *pdev, bool modem_init)
 	u32 valid_bit;
 	int ret;
 
+	/* IPA v2.x uses plain IPA interrupts instead of SMP2P; set up
+	 * just the microcontroller panic notification.
+	 */
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		smp2p = kzalloc_obj(*smp2p);
+		if (!smp2p)
+			return -ENOMEM;
+
+		smp2p->ipa = ipa;
+		mutex_init(&smp2p->mutex);
+		ipa->smp2p = smp2p;
+
+		ret = ipa_smp2p_panic_notifier_register(smp2p);
+		if (ret) {
+			ipa->smp2p = NULL;
+			mutex_destroy(&smp2p->mutex);
+			kfree(smp2p);
+		}
+
+		return ret;
+	}
+
 	valid_state = qcom_smem_state_get(dev, "ipa-clock-enabled-valid",
 					  &valid_bit);
 	if (IS_ERR(valid_state))
@@ -309,16 +344,22 @@ void ipa_smp2p_exit(struct ipa *ipa)
 {
 	struct ipa_smp2p *smp2p = ipa->smp2p;
 
+	if (!smp2p)
+		return;
+
 	if (smp2p->setup_ready_irq)
 		ipa_smp2p_irq_exit(smp2p, smp2p->setup_ready_irq);
 	ipa_smp2p_panic_notifier_unregister(smp2p);
-	ipa_smp2p_irq_exit(smp2p, smp2p->clock_query_irq);
+	if (smp2p->clock_query_irq)
+		ipa_smp2p_irq_exit(smp2p, smp2p->clock_query_irq);
 	/* We won't get notified any more; drop power reference (if any) */
 	ipa_smp2p_power_release(ipa);
 	ipa->smp2p = NULL;
 	mutex_destroy(&smp2p->mutex);
-	qcom_smem_state_put(smp2p->enabled_state);
-	qcom_smem_state_put(smp2p->valid_state);
+	if (smp2p->enabled_state)
+		qcom_smem_state_put(smp2p->enabled_state);
+	if (smp2p->valid_state)
+		qcom_smem_state_put(smp2p->valid_state);
 	kfree(smp2p);
 }
 
@@ -326,7 +367,7 @@ void ipa_smp2p_irq_disable_setup(struct ipa *ipa)
 {
 	struct ipa_smp2p *smp2p = ipa->smp2p;
 
-	if (!smp2p->setup_ready_irq)
+	if (!smp2p || !smp2p->setup_ready_irq)
 		return;
 
 	mutex_lock(&smp2p->mutex);
@@ -345,7 +386,7 @@ void ipa_smp2p_notify_reset(struct ipa *ipa)
 	struct ipa_smp2p *smp2p = ipa->smp2p;
 	u32 mask;
 
-	if (!smp2p->notified)
+	if (!smp2p || !smp2p->notified)
 		return;
 
 	ipa_smp2p_power_release(ipa);

-- 
2.56.1

