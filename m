Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937982;
	b=ocPgCYYbuxEJQhUeSUipWC7wn0gaxG8/yPkbeoE2ZDpQyOxA4BDgD1Oph7wOBg4hwLRu
	 sWWaK2fIk3nKei24ThqcPPOsN9Rx5F1FUTAlJb3S4Dn4/zwlmR7YmdT1/pU2rBOG6cHXI
	 ASc70GO63cFa2MwNBVHxNoylq3dYwNMEEzkfCV1RNtJc6Gf9KZfVIlC+4h0ibUDOk6Uro
	 788h6phv+PK27zSd7JHdzFqAEBTvYhuvL+WvSsPyPBSAPJAIeNLc6VyEsh377ojRqy5ju
	 5LSuTuiyJqnrMSJdy6cxzop6BndJPKCsGfjuQVghxZgz8+wMs4/RIBQdeI42ZUzxj1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937982;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2guRzo2UeGXM5/8TJN3WWPvN4GPCO5b6AJhFxi7oWbk=;
	b=fJOZHzKrFgYmHtS+dOvFRmaOIZ0q9uVwOyGN0u0w7TyPjM4E7QopsSXoyqfeItlefa4g
	 ig/5RDA7DzYU5JVdS7x8+yH56XbaV6iQlzhMVhIFZ2k+PfsGQsE8CRQcyh3bu/fqMS3UD
	 zbbCx8b0JZoUrZIkMeBIlPM5nWblUioi/i0F94L2j5URjYSLvx699nKQLD3exaOBy3aXh
	 al2g//IRbFkbGsNX6Giw6J6VjP7bFMB/kVvop1YRj67tXKqageXYUv1PSJxQ/JRly0TOp
	 zQ1SArhVoHKvIHUXWvpy9wTjZIizfSvbQIks9SSRGnQk+ubMDIIH+s1NsS5QIRxEGGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=myTBZWvs;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=lw8PdDSx;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E598C60A2619;
	Thu, 10 Dec 2026 21:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E598C60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=myTBZWvs;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=lw8PdDSx
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937977; bh=2guRzo2UeGXM5/8TJN3WWPv
	N4GPCO5b6AJhFxi7oWbk=; b=myTBZWvslRqoa4rCOTaMNstLZ2GbkVrzMOecrkt7ZDiURUz6C/
	1/VgHumKfD/oHJ5vFtJOapidkoGnjBEC/8BA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937977; bh=2guRzo2UeGXM5/8TJN3WWPv
	N4GPCO5b6AJhFxi7oWbk=; b=lw8PdDSx/p/fKG2mBz4Hay1dCisSyOL+u4LTIzlZN2hSLdSKf1
	Lfs+hOc2VulWWCmo2SIYAHFl6e4YH7dmZG6AU9D6jCiVFRWATsmgzImzmYBSA/TXpYChEshUmZX
	HbNZ/mj512jxJub3Om4FwA6BoBv5+161k6th1tFDHYFE+1ghA569wYVBJw/Xmo1S1eh/RDkzPiT
	TxBmz9AdlI2VDWGrm3JrZ830Ad+BNO5Z6mgJuhw93WcL6Mi+rj9RIistccLDTTjTSXm/sKDtQJo
	eOzZ22ku7aKn1zNJwsR97OOFIcMuHaaYAAFj4WDF36JFJtW/Q0GTYXXVEdZ4kxs2cBw==;
Message-Instance: m=1; h=sha256:/fJkb+GMoJG8uwm+mhPT4mWt+d+u78Os8uRgWjKx
	g2o=:RGLR7EipxwUj6OfBqzbFJZmtQw6Axj+w2d2xXYB9iaE=;
DKIM2-Signature: i=1; m=1; t=1796937977; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PGFiZWx2ZXNhQGtlcm5l
	bC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNv
	bm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5v
	cmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsr
	ZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZr
	b3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQu
	Y29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtl
	cm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5l
	bEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:VpSg0FIpx7Z5KxwJflKRP1s/KBdWh/P039VW3Nc4
	sOn5wOb6254hIQnUgpAZNL9z7HzQAdog9xEOJJ+PkASMDw==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:l158cbo4TE3ykPLrQzqWrkUTf1ZA4y1l81llgGbYhuDiDny2
	xWc9vj3Ppaj1yY2UEWqpohjVgi4ralqGDzpYGkC55UQgIVwiy5lnQ3bErml5f/PBbI1oVvXj
	Cpr8g+7i73Xq4MZp3UA3KZWLX4DBgE2bpsp0cC/sjX5lknjIutuBc5e6xS/wLbjHkXoWalGE
	uQ08FYCD3b/+Qx0orE3o7DNXSv9nCu6CfON+AgjsXQt7tNjtNP7n5QFWACN75wuvTP6l8EIc
	pkMWYMheuXXwH9VTpfRFK//ZgFgDOcnPB83odJ9JBgEmwjIYtA7Kao0HON9N8yVXvmQDdtua
	y85Z1g==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:26:08 +0300
Subject: [PATCH v2 14/14] arm64: dts: qcom: sdm630: add IPA node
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
Message-Id: <20261211-qcom-ipa2-support-v2-14-262afa3b27bc@mainlining.org>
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
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=4920;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=RGLR7EipxwUj6OfBqzbFJZmtQw6Axj+w2d2xXYB9iaE=;
 b=xD1ZeV9E9YM1NtX+bIwdeawNF9ZX3NxzAD+En9RJ5JL6V941UM20lO9xqh38ePPj9uo9+r1Qy
 2r6CC4RaH0rCgs5AO7q/sgCAiVY4bsaEchHj09muASdNO/ftuRy4JsZ
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Describe the IPA v2.6L node on SDM630, including its register and
shared-memory regions, IPA interrupt, clocks, interconnects, and the
four AP BAM pipes, plus the IPA BAM DMA controller node.

Both nodes default to status = "disabled", as other Qualcomm SoC dtsi
files do; boards that use IPA enable them.

The IPA node declares a memory-region pointing at a reserved-memory
node with an iommu-addresses property.  This reserves the IOVA range
of the IPA v2.x system table window (0xfd900000, 1 MiB) in the IOMMU
DMA allocator: the driver maps the window directly at that IOVA, and
without the reservation the allocator could hand out an overlapping
IOVA and the mapping would fail.

The IPA node deliberately precedes the ipa_bam node despite its
higher unit address; see the comment for why (shared SMMU stream ID
and IOVA reservation ordering).

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 91 ++++++++++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..6984617e5faf 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -518,6 +518,16 @@ mdata_mem: mpss-metadata {
 			size = <0x0 0x4000>;
 			no-map;
 		};
+
+		/*
+		 * IPA v2.x system table window: the IPA hardware accesses the
+		 * system route/filter/header tables at this fixed IPA-bus
+		 * address range through the SMMU; the driver maps zeroed pages
+		 * there.
+		 */
+		ipa_sys_window: ipa-system-window {
+			iommu-addresses = <&ipa 0xfd900000 0x100000>;
+		};
 	};
 
 	smem: smem {
@@ -2324,6 +2334,87 @@ mmss_smmu: iommu@cd00000 {
 			status = "disabled";
 		};
 
+		/*
+		 * Note: the IPA node deliberately precedes ipa_bam even though
+		 * its unit address is higher.  The two nodes share SMMU stream
+		 * ID 0x19c0 (the IPA also declares 0x19c2); the IPA must
+		 * register first (registration order follows device tree order)
+		 * so that it forms the IOMMU group on the shared stream ID and
+		 * the BAM joins it.  Were the BAM to come first, the IPA's
+		 * second, ungrouped stream ID would split the group and
+		 * reprogram the shared S2CR, breaking the BAM's mappings.  The
+		 * IPA must also register first so that its system window IOVA
+		 * reservation (memory-region below) takes effect before the
+		 * shared domain's IOVA allocator is initialized.
+		 */
+		ipa: ipa@147c0000 {
+			compatible = "qcom,msm8953-ipa";	/* v2.6L (SDM630/636/660/632) */
+								/* or "qcom,msm8996-ipa" for v2.5 */
+
+			/*
+			 * v2.x has no GSI, so only the IPA register and shared-memory
+			 * regions are needed.
+			 */
+			reg = <0x147c0000 0x2000>,	/* "ipa-reg"  : IPA registers */
+			      <0x147c5000 0x2000>;	/* "ipa-shared": IPA SRAM */
+			reg-names = "ipa-reg", "ipa-shared";
+
+			/*
+			 * Only the IPA interrupt; no "gsi" and no SMP2P interrupts
+			 * on v2.x.  The BAM DMA interrupt belongs to the
+			 * qcom,bam-dma node below.
+			 */
+			interrupts = <GIC_SPI 333 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "ipa";
+
+			clocks = <&rpmcc RPM_SMD_IPA_CLK>;
+			clock-names = "core";
+
+			/*
+			 * Three interconnects, matching the driver's "memory"/"imem"/"config"
+			 * names.  The interconnect macros are SoC-specific.
+			 */
+			interconnects = <&a2noc MASTER_IPA &bimc SLAVE_EBI>,
+					<&a2noc MASTER_IPA &snoc SLAVE_IMEM>,
+					<&gnoc MASTER_APSS_PROC &snoc SLAVE_IPA>;
+			interconnect-names = "memory", "imem", "config";
+
+			/* The four AP BAM pipes, named to match the driver's channel names.
+			 * Pipe numbers equal the IPA channel IDs (see data/ipa_data-v2.6L.c):
+			 *   ap_lan_rx=2, cmd_tx=3, ap_modem_tx=4, ap_modem_rx=5
+			 */
+			dmas = <&ipa_bam 2>, <&ipa_bam 3>, <&ipa_bam 4>, <&ipa_bam 5>;
+			dma-names = "ap_lan_rx", "cmd_tx", "ap_modem_tx", "ap_modem_rx";
+
+			/* Keep if IPA sits behind the SMMU (SDM630 does). */
+			iommus = <&anoc2_smmu 0x19c0>, <&anoc2_smmu 0x19c2>;
+
+			/* Reserve the IOVAs of the system table window (see the
+			 * reserved-memory node above).
+			 */
+			memory-region = <&ipa_sys_window>;
+
+			status = "disabled";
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
+			status = "disabled";
+		};
+
 		lpi_tlmm: pinctrl@15070000 {
 			compatible = "qcom,sdm660-lpass-lpi-pinctrl";
 			reg = <0x15070000 0x20000>;

-- 
2.56.1

