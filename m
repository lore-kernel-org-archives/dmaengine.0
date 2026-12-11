Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024414;
	b=TXdAN18ARKVBhjyj34DSwYq2tujomuVC3CdpEV5BJj83Pczo7RFXCgB6I8l2dNW12mAM
	 W1z2npnhK6KkQObrLTPQifJY//tfxv8VyzSEIFG+icUdMYLm8uHfADl/WAgOSBhErXZbl
	 o2Gq+c/j5jSgdai1qSx59Mn0G22t4HIQ7IESLyFm17a1Qg5+zqR4SlsWtyhwH71Fgyhq5
	 r4Isq5ryPH0pJeVHh3jE7G7MqHB+yPBJOBzyr/ml5h8SaamTrPc032+K00/FdY/MhJJfc
	 lW6vjJVUfbBAs52w744jpFE5z6nv71jonens8tWshaAjr6tUgeOr+LXQbbnuhNoPp+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=csfCqaRFnjwKFb+VVDI7vUUzbxGq2mhehfxQ7B9G4fw=;
	b=w7OfNwRCwwrrxeKUSY0XPETiHAt7/DrDH1W8bs6GE+v1CyckIm6nUPTbl6ohcKzTYZa7
	 kZ3LpAkZCxBqDchnaRahpUyRzPgklcU0ODoJOYK/2iuycV8ikPZy93iNBKIN1zcrdgNJc
	 z825a2XXpozvvstCkVmfEDuGla/ok2t7WmZoZGc8SMMKEDbeLUc+ocdHjJjKBkYjZ6sb9
	 Fnl8ntO6OnlPWlZ1iU2TXX1mxNmDuWiG0mrARlOU6zzDfeQ9WWao5f5L6HkmfmPr73h4b
	 wCEd+pV+oZk48Jw+/pRwzp8TtSx6Y6ZsXurHLsS8muQw75sfV4rUHaSDJQLFiNPasMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bI6jajQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9936B606A329;
	Fri, 11 Dec 2026 21:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bI6jajQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F2FE1F01563;
	Fri, 11 Dec 2026 21:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024413;
	bh=csfCqaRFnjwKFb+VVDI7vUUzbxGq2mhehfxQ7B9G4fw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bI6jajQZW7wT5QySZkYBSSr5HRto967wBHZTULWC0sWNBWwz0j5Ko8przLpA7gCGy
	 fZcZTQIpBOFaBkhRJrVa0S9hhYTkOwi5gJrrbHtvN8K1q822JJ5w6XJGd1ROIMOhfo
	 tkQindGS0egMbsdM/zGy36l2y4rDRiWGZK+xdYurfQbNeGMSwUcaRFJYoU1VBOqjw5
	 xkeVrdBHMYXGqrIxfoRrP2azTOK+p9b1zJhH2xPzv22G+45I9VyJfw7EQeh+4zVWjL
	 Aa5HwcsMTQb2TIlyv0IotMDddcfTeaz4/9PIshxufPcvtzLVxoN8KbwZ97WoWM0Ntj
	 vkxkUSSFrGvTQ==
Message-ID: <sashiko-outbox-264637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/14] arm64: dts: qcom: sdm630: add IPA node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-qcom-ipa2-support-v2-14-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-14-262afa3b27bc@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:26:53 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] arm64: dts: qcom: sdm630 IPA system window mapped non-cacheable
  without flush
- [Medium] arm64: dts: qcom: sdm630 ipa node fails dtbs_check due to
  missing minItems
- [Medium] arm64: dts: qcom: sdm630: DT-order workaround for SMMU/IOVA
  shared-SID bugs
- [Medium] arm64: dts: qcom: sdm630: bam_clk on ipa_bam pins
  RPM_SMD_IPA_CLK prepared
- [Low] arm64: dts: qcom: sdm630 ipa node omits SoC-specific compatible
  string
--

commit 303a1ee62e141815baee1f2cadd4c41aad45c1e5
Author: Nickolay Goppen <setotau@mainlining.org>

arm64: dts: qcom: sdm630: add IPA node

This commit adds the IPA v2.6L node, its BAM DMA controller node, and
the reserved-memory node for the IPA system table window to
sdm630.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/q=
com/sdm630.dtsi
> index 327a8049f7072..6984617e5faf5 100644
> --- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi

[ ... ]

> @@ -2324,6 +2334,87 @@ mmss_smmu: iommu@cd00000 {
>  			status =3D "disabled";
>  		};
> =20
> +		/*
> +		 * Note: the IPA node deliberately precedes ipa_bam even though
> +		 * its unit address is higher.  The two nodes share SMMU stream
> +		 * ID 0x19c0 (the IPA also declares 0x19c2); the IPA must
> +		 * register first (registration order follows device tree order)
> +		 * so that it forms the IOMMU group on the shared stream ID and
> +		 * the BAM joins it.  Were the BAM to come first, the IPA's
> +		 * second, ungrouped stream ID would split the group and
> +		 * reprogram the shared S2CR, breaking the BAM's mappings.  The
> +		 * IPA must also register first so that its system window IOVA
> +		 * reservation (memory-region below) takes effect before the
> +		 * shared domain's IOVA allocator is initialized.
> +		 */
> +		ipa: ipa@147c0000 {

[Severity: Medium]
Should this workaround be fixed in the IOMMU layer instead of inverting
the ascending unit-address order in sdm630.dtsi?

Relying on DT node order breaks if a runtime DT overlay enables ipa_bam
before ipa via of_platform_notify().  When ipa_bam registers first,
arm_smmu_device_group() clears group on ipa's ungrouped stream ID 0x19c2
and reprograms S2CR[0x19c0], breaking ipa_bam's SMMU translations.

Even with a shared group, iommu_dma_init_domain() returns early once
iovad->start_pfn is set and skips iova_reserve_iommu_regions(), dropping
the 0xfd900000 window reservation.  Fixing both in arm-smmu and dma-iommu
would let dma-controller@14784000 precede ipa@147c0000 in address order.

> +			compatible =3D "qcom,msm8953-ipa";	/* v2.6L (SDM630/636/660/632) */
> +								/* or "qcom,msm8996-ipa" for v2.5 */

[Severity: Low]
Should this include a "qcom,sdm630-ipa" compatible ahead of the
"qcom,msm8953-ipa" fallback, as other SoCs do in qcom,ipa.yaml?  Without
an SoC-specific compatible, SDM630-specific IPA quirks cannot be added
later without breaking DT backwards compatibility.

[ ... ]

> +			interrupts =3D <GIC_SPI 333 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names =3D "ipa";

[Severity: Medium]
Does this fail make dtbs_check against qcom,ipa.yaml?

Top-level interrupts and interrupt-names in qcom,ipa.yaml list four
items without minItems, so dt-schema infers minItems: 4, conflicting
with the IPA v2.x allOf branch that requires maxItems: 1.  Adding
minItems: 1 to both top-level properties would allow this node.

[ ... ]

> +			/* Keep if IPA sits behind the SMMU (SDM630 does). */
> +			iommus =3D <&anoc2_smmu 0x19c0>, <&anoc2_smmu 0x19c2>;
> +
> +			/* Reserve the IOVAs of the system table window (see the
> +			 * reserved-memory node above).
> +			 */
> +			memory-region =3D <&ipa_sys_window>;

[Severity: High]
Can attaching ipa to anoc2_smmu without dma-coherent cause DMA cache
coherency corruption on the 1 MiB system table window?

When ipa probes behind anoc2_smmu, ipa_mem_init() allocates zeroed pages
with alloc_pages(GFP_KERNEL | __GFP_ZERO, 0) without cache maintenance
and maps them via iommu_map() without IOMMU_CACHE.  In
arm_lpae_prot_to_pte(), that leaves stage-1 PTEs Normal Non-Cacheable.

Because SMMU reads bypass CPU caches, IPA and modem DMA can read up to
1 MiB of stale DRAM from previously freed pages instead of zeroes, and
later dirty cache-line evictions can overwrite active table entries.

Either flush the pages (or use the DMA API) in ipa_mem_init() for
non-coherent devices, or if SDM630 IPA is hardware-coherent, allow and
set dma-coherent and pass IOMMU_CACHE when dev_is_dma_coherent() is true.

[ ... ]

> +		ipa_bam: dma-controller@14784000 {
> +			compatible =3D "qcom,bam-v1.7.0";
> +			reg =3D <0x14784000 0x27000>;
> +			interrupts =3D <GIC_SPI 432 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&rpmcc RPM_SMD_IPA_CLK>;
> +			clock-names =3D "bam_clk";

[Severity: Medium]
Does wiring RPM_SMD_IPA_CLK to ipa_bam prevent IPA from gating the clock
during runtime idle?

bam_dma_probe() prepares bamclk and enables pm_runtime_irq_safe(), so
bam_dma_runtime_suspend() only calls clk_disable() and leaves bamclk
prepared until system suspend or removal.  Because clk_smd_rpm_ops only
implements .prepare and .unprepare, clk_disable() is a no-op here.

When ipa runtime-suspends, ipa_power_disable() -> clk_disable_unprepare()
cannot drop prepare_count to zero, keeping the RPM active and sleep votes
pinned at 200 MHz while awake (or INT_MAX if ipa_bam probes without ipa).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-ipa2-=
support-v2-0-262afa3b27bc@mainlining.org?part=3D14
