Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734034;
	b=42IXJ6rUx/pqfZFmF+P0FNwwM5awJPuqQk3en4wROvgW4Kh0dHZOyeVBifRapsY5ypSY
	 yYxsuG6ljYGs6KLQ3yZZjuSKDUhYeKqUhJ7bW9HutFRdbPRl6lY5c2lBeyY/d3y8tpdJe
	 E41iceSLdTGXwIXn209X9wpcvQBq5MKe6fSzuu/IzyAof81DqTpXLhmRBrVcCKVhAGDu/
	 nmHM19SGLK3/o0wqt2Gz0jty5/T1hlERqg36+Zfsam3Az7zO+0XL/4Ha0sAQYRYSshBIm
	 0Ah3UWvJHdf2+Kb/cS0IlN7SCrFCWKI6AW53BmrhO9t2CziwexD7EqcBqNnk08SCz8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734034;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+zPuLOrwDAFz/tHvVevT8MNZWZ/NtAtWqg+Dw6llAjQ=;
	b=uiMBwpY8dyxRxWn2O+37BaQKEKUSnwxhUfcCGPC0xZ5kItYmxdqAKNoYtX5ic9waWExP
	 jsyN6K1iQPoRMXrjkxAhKHHrVtA1vFqGW06zZrBHBNvQLvjJ0LSf4Pen7txE7h7IwatAF
	 o1SOcl7QtE1AZdl+dSOm/dGerEaSw939KAmap4g6Tphfl6j8kA4OFFIjfQVesR30/tBfu
	 abRrQbSdbEfw287lyF+iTX4kCdeTbuQH1tHBE29QP6TiJTmUTjyIXdb4kSaMXLK9WmdQ/
	 vqoi6YmVF5AzmBtlACWgX2/CAdGz2JWQTBFWaAiiNX2Vpc6xz2aDLIuTZLtO5N+9+uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlftIszg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F872606A688;
	Tue,  8 Dec 2026 12:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlftIszg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 288371F00A10;
	Tue,  8 Dec 2026 12:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734034;
	bh=+zPuLOrwDAFz/tHvVevT8MNZWZ/NtAtWqg+Dw6llAjQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SlftIszgYvnvq5EDRK1ErVn7AKcIK7yLNze9/IxqAuxVnPO3pcuFPiRtFt8Ali3ED
	 ZrBk5vSOlyynKhHnWGorMWEj5SyCxrZ0D26t1JIC1TdeYddesx0VOr84+gq81IiJpG
	 YebrB+AzTrR6GLEnjP/OkJ6XNPZgPGNVtcd3bfksuGhWWlY0tDY4aXGrHUOo2r1Xit
	 FBCTP6hfsJWMOYqwGbZ7UWrmEwa99DzYBZuhz/fCr3jyGgl3kFu7013KGVSPulO2KJ
	 nrxp6NFXqVhcZVvxmCZ9Z/NKPWN1u31mzIGMiGVBH8Jni25YW2MxF+fGhq8DhBbOxV
	 m+V1P2C0tlWow==
Message-ID: <sashiko-outbox-256517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/16] arm64: dts: qcom: sdm630: add IPA node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-16-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-16-b8c03d7f69d2@mainlining.org>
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
Date: Tue, 08 Dec 2026 12:47:13 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] arm64: dts: qcom: sdm630 unconditionally enables ipa and
  ipa_bam
- [High] arm64: dts: qcom: sdm630 IPA/BAM order and asymmetric SMMU SIDs
- [High] net: ipa: unreserved IPA_V2_SYSTEM_WINDOW collides with
  iommu-dma IOVAs
- [Medium] arm64: dts: qcom: sdm630 IPA dmas properties violate
  qcom,ipa.yaml
- [Medium] arm64: dts: qcom: sdm630 IPA uses unverified illustrative reg
  map
- [Medium] net: ipa: ipa_mem_init() leaks system_window_page and IOMMU
  map on error
- [Low] arm64: dts: qcom: sdm630 IPA omits SoC-specific compatible
  string
- [Low] arm64: dts: qcom: sdm630: duplicate exclusive ipa_bam IRQ on ipa
  node
--

commit cc6e01f5176c28e3d2910af23a3e5e529cf1a8c3
Author: Nickolay Goppen <setotau@mainlining.org>

arm64: dts: qcom: sdm630: add IPA node

This commit adds the IPA v2.6L and IPA BAM device tree nodes to
sdm630.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/q=
com/sdm630.dtsi
> index 327a8049f7072..62444d06acbae 100644
> --- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
> @@ -2324,6 +2324,73 @@ mmss_smmu: iommu@cd00000 {
>  			status =3D "disabled";
>  		};
> =20
> +		ipa: ipa@147c0000 {
> +			compatible =3D "qcom,msm8953-ipa";	/* v2.6L (SDM630/636/660/632) */
> +								/* or "qcom,msm8996-ipa" for v2.5 */

[Severity: Low]
Should this compatible list include an SDM630-specific string first, such as
"qcom,sdm630-ipa", "qcom,msm8953-ipa"?

Using only "qcom,msm8953-ipa" prevents the driver from distinguishing
SDM630-specific IPA quirks or clock differences later without breaking DT
backwards compatibility, and Documentation/devicetree/bindings/net/qcom,ipa=
.yaml
already follows the SoC-specific plus fallback pattern for other SoCs.

> +			/*
> +			 * v2.x has no GSI, so only the IPA register and shared-memory
> +			 * regions are needed.  Split of the 0x47000-byte IPA block at
> +			 * 0x14780000 is illustrative -- verify against the SoC memory map.
> +			 */
> +			reg =3D <0x147c0000 0x2000>,	/* "ipa-reg"  : IPA registers */
> +			      <0x147c5000 0x2000>;	/* "ipa-shared": IPA SRAM */
> +			reg-names =3D "ipa-reg", "ipa-shared";

[Severity: Medium]
Have the 0x147c0000 and 0x147c5000 register and SRAM offsets been verified
against the SDM630 memory map?

The comment directly above states that this split is illustrative and still
needs verification.  Because ipa_probe() ioremaps ipa-reg, memremaps
ipa-shared, resets hardware registers, and writes SRAM canary patterns, an
unverified split risks invalid MMIO accesses or bus faults at boot.

Several other comments in this node also look like draft template leftovers,
such as "or qcom,msm8996-ipa for v2.5", "The endpoint phandles/macros are
SoC-specific", and the reference to data/ipa_data-v2.5.c even though
qcom,msm8953-ipa binds to ipa_data_v2_6L in data/ipa_data-v2.6L.c.

> +			/* IPA interrupt only; no "gsi" and no SMP2P interrupts on v2.x */
> +			interrupts =3D <GIC_SPI 333 IRQ_TYPE_EDGE_RISING>,
> +				     <GIC_SPI 432 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names =3D "ipa", "dma";

[Severity: Low]
Why is GIC_SPI 432 ("dma") listed on the ipa node when it is also assigned =
to
ipa_bam below?

bam_dma_probe() requests GIC_SPI 432 exclusively without IRQF_SHARED, while
drivers/net/ipa/ never requests a "dma" interrupt and the comment above even
says "IPA interrupt only".  Assigning an exclusive BAM interrupt to both
nodes misdescribes hardware ownership and would fail with -EBUSY if the IPA
driver ever requested it.

Commit "dt-bindings: net: qcom,ipa: add support for MSM8953 and MSM8996 IPA"
in this series currently requires two interrupts ("ipa" and "dma"); relaxing
the binding to a single "ipa" interrupt for v2.x would allow dropping the
duplicate entry here.

[ ... ]

> +			dmas =3D <&ipa_bam 2>, <&ipa_bam 3>, <&ipa_bam 4>, <&ipa_bam 5>;
> +			dma-names =3D "ap_lan_rx", "cmd_tx", "ap_modem_tx", "ap_modem_rx";

[Severity: Medium]
Will make dtbs_check fail on this node?

Documentation/devicetree/bindings/net/qcom,ipa.yaml enforces
additionalProperties: false and does not define dmas or dma-names, so
dtbs_check will reject sdm630.dtsi and every derived board DTB until the
binding declares them for IPA v2.x.

[ ... ]

> +			/* Keep if IPA sits behind the SMMU (SDM630 does). */
> +			iommus =3D <&anoc2_smmu 0x19c0>, <&anoc2_smmu 0x19c2>;

[Severity: High]
Can attaching IPA v2.6L to anoc2_smmu cause IOVA collisions with iommu-dma
mappings under network traffic?

In commit "net: ipa: add support for IPA v2.x memory map", ipa_mem_init()
sets a 32-bit DMA mask and calls iommu_map() directly on the default
iommu-dma domain at fixed address IPA_V2_SYSTEM_WINDOW (0xfd900000, 1 MiB)
without reserving that range in the IOVA allocator.  Because iommu-dma
allocates 32-bit IOVAs top-down from 0xffffffff, normal RX/TX buffer
allocations and per-CPU rcaches traverse the 39 MiB down to 0xfd900000 and
collide with the existing leaf PTEs.

When that happens, arm_lpae_init_pte() triggers WARN_ON and returns -EEXIST,
causing DMA_MAPPING_ERROR and returning the colliding IOVA to the per-CPU
rcache so subsequent DMA mappings on that CPU keep failing.

[Severity: Medium]
Does ipa_mem_init() leak ipa->system_window_page and its IOMMU mapping if
initialization fails or defers after mapping IPA_V2_SYSTEM_WINDOW?

Once IPA is attached to anoc2_smmu, ipa_mem_init() allocates 1 MiB of
GFP_DMA32 pages and maps IPA_V2_SYSTEM_WINDOW before calling
ipa_smem_init() -> qcom_smem_alloc().  If qcom_smem has not probed yet and
returns -EPROBE_DEFER, ipa_mem_init() unwinds without unmapping
IPA_V2_SYSTEM_WINDOW or freeing system_window_page, and ipa_probe() skips
ipa_mem_exit().

That leaks 1 MiB and leaves 0xfd900000 mapped in the persistent IOMMU domai=
n,
so the deferred probe retry fails at iommu_map() with -EEXIST and aborts
with -ENOMEM.

> +			status =3D "okay";
> +		};

[Severity: High]
Should both ipa and ipa_bam default to status =3D "disabled" in sdm630.dtsi?

Every other Qualcomm SoC dtsi disables IPA by default, and sdm630.dtsi
disables remoteproc_mss and its other optional nodes.  Leaving ipa enabled
with qcom,gsi-loader =3D "skip" causes ipa_probe() -> ipa_setup() ->
bam_setup() to arm bam_poll_work() every 2 ms indefinitely, which keeps
resetting ipa_bam's runtime autosuspend timer and waking CPUs 500 times per
second even on boards with no modem.

Even if CONFIG_QCOM_IPA is disabled, ipa_bam probing unconditionally holds
RPM_SMD_IPA_CLK active and sleep votes permanently, because
bam_dma_runtime_suspend() calls clk_disable() without clk_unprepare() and
clk_smd_rpm_ops only implements .prepare and .unprepare.

> +		ipa_bam: dma-controller@14784000 {
> +			compatible =3D "qcom,bam-v1.7.0";
> +			reg =3D <0x14784000 0x27000>;
> +			interrupts =3D <GIC_SPI 432 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&rpmcc RPM_SMD_IPA_CLK>;
> +			clock-names =3D "bam_clk";
> +			#dma-cells =3D <1>;
> +			qcom,ee =3D <0>;
> +
> +			/*
> +			 * The IPA BAM fetches its descriptor FIFO through the same
> +			 * SMMU context as the IPA core.
> +			 */
> +			iommus =3D <&anoc2_smmu 0x19c0>;

[Severity: High]
Can the asymmetric SMMU stream IDs between ipa and ipa_bam break SMMU
translation when ipa_bam probes before ipa?

First, dma-controller@14784000 is placed after ipa@147c0000, violating
ascending unit-address order.  Second, ipa declares stream IDs 0x19c0 and
0x19c2 while ipa_bam declares only 0x19c0, which only happens to share an
IOMMU group today because ipa is ordered first.

In arm_smmu_device_group():

drivers/iommu/arm/arm-smmu/arm-smmu.c:arm_smmu_device_group() {
	...
	for_each_cfg_sme(cfg, fwspec, i, idx) {
		if (group && smmu->s2crs[idx].group &&
		    group !=3D smmu->s2crs[idx].group) {
			mutex_unlock(&smmu->stream_map_mutex);
			return ERR_PTR(-EINVAL);
		}

		group =3D smmu->s2crs[idx].group;
	}
	...
}

Once dma-controller@14784000 is sorted before ipa@147c0000 (or otherwise ge=
ts
its IOMMU group first), ipa_bam creates a group on 0x19c0; when ipa runs
arm_smmu_device_group(), the second iteration (0x19c2, NULL group) overwrit=
es
group with NULL.  ipa then allocates a separate group and context bank and
overwrites the S2CR for 0x19c0, so ipa_bam's descriptor FIFO mappings in its
original domain fail with SMMU translation faults.

Sorting dma-controller@14784000 before ipa@147c0000 and giving both nodes
matching stream IDs (or fixing arm_smmu_device_group()) would avoid splitti=
ng
the shared stream ID across domains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D16
