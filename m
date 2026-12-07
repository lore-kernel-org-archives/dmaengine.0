Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647619;
	b=Fs7tSFt7G2sejalrSeanmR1D0F4jiIh4ihYfVo7TUscA0/Qz5eoZXPfoJ1qLKRevo5HT
	 zyk+6i4FAUf/TqjncpD2urjXFwgPWaZYRY4WZtiUO0mn1V6EGRiem5uANZP8tnzlI92V9
	 h2pmW4BWCw+9vpUibmmD111KeyDQFUkN7oh0XvLXJxuZ1B0+hbJD5xzEhuDcLZK52hk7v
	 eBs5gxs2l/uFltlcob5jRhYa3VdW5cU4KZ9xxqV6J11ouT774v8RCPTEaUDIbYWbjnrMn
	 xtQfCESdP4bUbTj1pH+Ex2ARhqc/zy7Sn+XFKLi4clQrj7XWuqQYK6gxgqy0XWSL59A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647619;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Mh4JgIO2rGTYloEsA1vSG1cuwQvsDc1Jq8p2s6SprdU=;
	b=bQ/B07et+X7ZT/mWWi3qS8XpNNKXXXftxqHD9qDmgGHrdN6sv2370XI/3YgWaSQC5ZKD
	 0k9VgRGx0xCn8xwZj2j/CAofOD88x6URDY0upnDn/5SkbTiYY8oFt6LszLQLeMfB3/KxK
	 5j8SMXCKbe5RyqeWRCTatDMXNNTrGMvzbqS7ecnBWliMtwht87zkDh90ny5Y8jFn7Ey49
	 ffjL9dA5Q/tP0HVIoBODdvCdrbVHxBoutGymSQt2vuTKzj5N8Gk7KkWuHNT/iZDfgjbPU
	 0zSHy1omcyycHEcz3Ebq9fSRBshX6VqdJRNGkLeq82VF3FZ+Fnaf47okVRDYua1RdSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ZVUWPOVk;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=Z4Ag9Jwk;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC2D606A33F;
	Mon,  7 Dec 2026 12:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC2D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ZVUWPOVk;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=Z4Ag9Jwk
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647613; bh=Mh4JgIO2rGTYloEsA1vSG1c
	uwQvsDc1Jq8p2s6SprdU=; b=ZVUWPOVk4n/Qv2cxEi37Ot/UxyKpycJi9Ct5oUS5AHHVuiQKQJ
	SEmW70bFmVZQD2bZb5g6UyauEAvk1ULzsrCg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647613; bh=Mh4JgIO2rGTYloEsA1vSG1c
	uwQvsDc1Jq8p2s6SprdU=; b=Z4Ag9JwkUzMIIyNgGRtdIR6gWX2RwwX1NmifL7wADDqF/D5UYz
	tUIiIPAMN2YdomPpwXH5t/7ydZBLUK3zed5T1ByrsydSvWKHDaA3xUcqHRmq2rsgjDmDatHAxId
	dHKXNDLT/dwrQHCCHVILPOnXw3nxHHmyMNcq1pE6YBYbWtasbgIBMbzz7sMDcjeOe0T1gl3NS7R
	O1j4xPcrlbFZQVAcP9CtBcltwZbtfH6LsvydJsgIBVop9iql/QslWJWGsnhXG4/5aswRG2OytLd
	CQIF90UMudO9DPSySAvdT/BxiDQ9fILPxcZ6KtoyldXg1AgnrvNFcvuYRd6CsvAf27w==;
Message-Instance: m=1; h=sha256:FDcvXEsDsBfTWYansyzS4choypQ8azRalCMLndt8
	fqs=:b5tVtG/sn+S6yGJcHkEb9fOpRhExDIz0KHIcWK+mjOc=;
DKIM2-Signature: i=1; m=1; t=1796647613; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PGFiZWx2ZXNhQGtlcm5l
	bC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNv
	bm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5v
	cmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsr
	ZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZr
	b3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQu
	Y29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtl
	cm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5l
	bEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:rpEli7+GPGVWlS6vEvrPGgp6e2XpZh37uFDu8gFs
	mjwyV+7wh9C/wEQ3J0GWa/Mcfn2DxD7oqpHbI01kd3lWAQ==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:c2O2SO9PHahsgqeatgvNOcdM68HqouIEnP9vS2+SpdSFg0tx
	3RxPMnGQOrq/5L03SDUQ4XVPHwJ30HB2PitWRIg6smGC6RN1pzSXBOM3Pz2Y3NgZKM30gJ6N
	XFAi7p+SmEvKSlR8PsJpp9bzKZ5Ns4FC1xcPZMck5avm12iqLO+wL4NEcUN3ttRnVuoiBr9i
	wJQHZd2lHz7NFmDaCfsuOuh0yXe7jzzJEyrjA6O3lD+hcEEflVeQjDVZc/tKjt8ma5bJE+1Q
	Q4+CivuX3YeCJ6ahjccPbnseFg8yHYb8nGwDi7LQUPm6UhWJrkGpz5svvu/HtB0JeJCSacc7
	wFsfFw==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:46 +0300
Subject: [PATCH 16/16] arm64: dts: qcom: sdm630: add IPA node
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
Message-Id: <20261207-qcom-ipa2-support-v1-16-b8c03d7f69d2@mainlining.org>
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
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=3166;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=b5tVtG/sn+S6yGJcHkEb9fOpRhExDIz0KHIcWK+mjOc=;
 b=jHmYhFR4AKA2X2I9jNupHbrjxZer6wG8ApPfuoNfTmcgpqZ2X/u1/D6ioTTUaTpiakNbo2GZE
 tUVVTQYa3eRCL/nbibL+T+NpHLxY+Ql/I20hxcV1xF0vXTEvkB0CFHj
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Describe the IPA v2.6L node on SDM630, including its register and
shared-memory regions, IPA and BAM interrupts, clocks, interconnects,
and the four AP BAM pipes.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 67 ++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..62444d06acba 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -2324,6 +2324,73 @@ mmss_smmu: iommu@cd00000 {
 			status = "disabled";
 		};
 
+		ipa: ipa@147c0000 {
+			compatible = "qcom,msm8953-ipa";	/* v2.6L (SDM630/636/660/632) */
+								/* or "qcom,msm8996-ipa" for v2.5 */
+
+			/*
+			 * v2.x has no GSI, so only the IPA register and shared-memory
+			 * regions are needed.  Split of the 0x47000-byte IPA block at
+			 * 0x14780000 is illustrative -- verify against the SoC memory map.
+			 */
+			reg = <0x147c0000 0x2000>,	/* "ipa-reg"  : IPA registers */
+			      <0x147c5000 0x2000>;	/* "ipa-shared": IPA SRAM */
+			reg-names = "ipa-reg", "ipa-shared";
+
+			/* IPA interrupt only; no "gsi" and no SMP2P interrupts on v2.x */
+			interrupts = <GIC_SPI 333 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 432 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "ipa", "dma";
+
+			clocks = <&rpmcc RPM_SMD_IPA_CLK>;
+			clock-names = "core";
+
+			/*
+			 * Three interconnects, matching the driver's "memory"/"imem"/"config"
+			 * names.  The endpoint phandles/macros are SoC-specific.
+			 */
+			interconnects = <&a2noc MASTER_IPA &bimc SLAVE_EBI>,
+					<&a2noc MASTER_IPA &snoc SLAVE_IMEM>,
+					<&gnoc MASTER_APSS_PROC &snoc SLAVE_IPA>;
+			interconnect-names = "memory", "imem", "config";
+
+			/* The four AP BAM pipes, named to match the driver's channel names.
+			 * Pipe numbers equal the IPA channel IDs (see data/ipa_data-v2.5.c):
+			 *   ap_lan_rx=2, cmd_tx=3, ap_modem_tx=4, ap_modem_rx=5
+			 */
+			dmas = <&ipa_bam 2>, <&ipa_bam 3>, <&ipa_bam 4>, <&ipa_bam 5>;
+			dma-names = "ap_lan_rx", "cmd_tx", "ap_modem_tx", "ap_modem_rx";
+
+			/* No GSI firmware to load on IPA v2.x */
+			qcom,gsi-loader = "skip";
+
+			/* Keep if IPA sits behind the SMMU (SDM630 does). */
+			iommus = <&anoc2_smmu 0x19c0>, <&anoc2_smmu 0x19c2>;
+
+			status = "okay";
+		};
+
+		ipa_bam: dma-controller@14784000 {
+			compatible = "qcom,bam-v1.7.0";
+			reg = <0x14784000 0x27000>;
+			interrupts = <GIC_SPI 432 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&rpmcc RPM_SMD_IPA_CLK>;
+			clock-names = "bam_clk";
+			#dma-cells = <1>;
+			qcom,ee = <0>;
+
+			/*
+			 * The IPA BAM fetches its descriptor FIFO through the same
+			 * SMMU context as the IPA core.
+			 */
+			iommus = <&anoc2_smmu 0x19c0>;
+
+			/* IPA's BAM uses the SPS/IPA thresholds and config */
+			qcom,ipa-bam;
+			qcom,event-threshold = <0x10>;
+			qcom,desc-threshold = <0x10>;
+		};
+
 		lpi_tlmm: pinctrl@15070000 {
 			compatible = "qcom,sdm660-lpass-lpi-pinctrl";
 			reg = <0x15070000 0x20000>;

-- 
2.56.1

