Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734023;
	b=FxKcqoR8DWIbfUWg++xZdjgr0DgpfX0fxdkrtlug+lSGsViY762t7HYxEGC8DstpfwC3
	 lLO1F+vJWodKzwtn9vpJlsW4vMuut17xOjYN/ODJyrLdRgl6woDqcD8W0yrcG6qZu7qtp
	 N9+tqTXM0xGvjJXgiVZkd5ICs2IBQ9I4S7U3ROnsEyzvVI5JCyAgubESltJMdsTRvyfuH
	 cbCM44B5GTpCHs7YsGE3ztS5z8aF+bcRHNdoj/8cxDHh/QXBB+UxonePL7GehikQvConS
	 zxVkcuZ6gxiRb+swQY1t2kBJtlp1Qlx9fO72/l3lJQBt6mKppfGULAVvAx5a+hNe9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GLAOaa/2Kvv8C7xARXETS1EOGAet1ugRLzPwctkkQN8=;
	b=pGLLZekfhuOWTR/fL0fkFwL7lPob6gLpBND59WkRLBxD4Ce7cuhYOjdh9zWWZ4K5pl52
	 XRDPh6OWCa7jmJX42YHbH/Sk2UZehraXMvAidNxVLufETJtdAlTvsMk4ovHtpfH1UEvAi
	 PouJ+RY9TU5MEAIxK+M31/B0xdgJ+HGh5W18kk3XJjp1nx54yqVxnZ/OKmSMlOII3cOJz
	 eWB8VDhN43XQWqvS1QsIwtgxRESdW+hixPR8pnuzF/ik7r+JEbc09ZdMYep413YNJuf5u
	 uk+djBozuZT4G+e8gTj1rK2b+uh+c7Pkivx8DxGmV4mEPEYGczAMIQ44HZlbXnrpkHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gV/AxQSp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB9360A2600;
	Tue,  8 Dec 2026 12:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gV/AxQSp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16081F0092B;
	Tue,  8 Dec 2026 12:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734023;
	bh=GLAOaa/2Kvv8C7xARXETS1EOGAet1ugRLzPwctkkQN8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gV/AxQSpIuCSz9rMs7aC8oh+Jrg4KlPXuZXbE2xZa1F4bzrjeiWXBaOPerz7D9Ref
	 uShOaThRkSSGrLqPEvoX828bOepFt9veYWt6roFuIVtHrFEn9PbY3iSIxY05MvPoUQ
	 RouOkzn6j5jX726zvGdMFmDIkmSAE6ithybpfDTHv5gDdU6kh0ZqE5CCjL5hJMgpv8
	 M2dLQ8DmF6OIgmyWVHlaj/96C3VmWYQnGjdLWHM5ZOR9W/tVyVJNwWDT51yP5L+h2e
	 ZYa9CTWPzfeVK/JjH9gnSUHzcATKa8Esj+uX161DkuX7MgbGo2H5ngDNFVNS03sgGM
	 t5JjEwtPPRkmA==
Message-ID: <sashiko-outbox-256506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/16] dt-bindings: dma: qcom,bam-dma: add IPA v2.x
 options
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-5-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-5-b8c03d7f69d2@mainlining.org>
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
Date: Tue, 08 Dec 2026 12:47:00 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] dt-bindings: dma: qcom,ipa-bam refers to downstream driver
  instead of hardware
- [Medium] dt-bindings: dma: threshold properties lack units, defaults,
  and IPA semantics
- [Low] dt-bindings: dma: qcom,event-threshold allows 0 skipped by
  bam_chan_init_hw()
- [Low] dt-bindings: dma: binding patch ordered after bam_dma driver
  commit
- [Low] dt-bindings: dma: commit message lacks hardware rationale for
  new properties
--

commit f8ed6c949a102150993058700d076490dc1aa7b4
Author: Nickolay Goppen <setotau@mainlining.org>

> dt-bindings: dma: qcom,bam-dma: add IPA v2.x options
>
> Add the IPA BAM properties used by the v2.x IPA driver: the
> qcom,ipa-bam flag and the event and descriptor thresholds.
>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
Can the commit message explain the hardware rationale for adding these
properties instead of framing them around the v2.x IPA driver?

It would help reviewers to know what hardware differences distinguish IPA
v2.x BAM instances, why a specific compatible string cannot imply them, and
why the event and descriptor thresholds belong in DT.

[Severity: Low]
Should this binding patch come before commit "dmaengine: qcom: bam_dma: add
the IPA BAM configuration" in the series?

Documentation/devicetree/bindings/submitting-patches.rst requires the
Documentation/ binding patch to precede the driver code implementing it,
while bam_dma_probe() already parses these three properties in the earlier
commit.

> diff --git a/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml b/Do=
cumentation/devicetree/bindings/dma/qcom,bam-dma.yaml
> index e72adc172af10..7179816d3a9d2 100644
> --- a/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml
> +++ b/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml
> @@ -69,6 +69,28 @@ properties:
>        Indicates the active Execution Environment identifier (0-7) used i=
n the
>        secure world.
>=20
> +  qcom,ipa-bam:
> +    type: boolean
> +    description:
> +      Indicates that this BAM is the IPA's DMA transport.  The IPA BAM
> +      needs the same global workaround configuration and thresholds the
> +      downstream SPS driver uses.

[Severity: Medium]
Does qcom,ipa-bam violate DT binding rules by naming a consumer block and
referring to the downstream SPS driver instead of describing hardware?

Documentation/devicetree/bindings/writing-bindings.rst advises against
referencing device drivers or adding boolean quirks instead of a specific
compatible.

In drivers/dma/qcom/bam_dma.c, bdev->ipa_bam bundles hardware reset
configuration in bam_reset() with client transfer policy in
bam_prep_slave_sg() (selecting DESC_FLAG_INT over DESC_FLAG_EOT for
DMA_DEV_TO_MEM).

Hardware differences of an IPA BAM variant should be expressed via a
specific compatible string or self-contained hardware properties, while
per-transfer descriptor policy belongs in the dmaengine client interface.

> +  qcom,event-threshold:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    maximum: 65535
> +    description:
> +      Event generation threshold programmed into each BAM pipe.  Used by
> +      the IPA BAM (typically 0x10).

[Severity: Low]
Is 0 valid for qcom,event-threshold when bam_chan_init_hw() treats 0 as
unset and skips writing BAM_P_EVNT_GEN_TRSHLD?

A DT setting qcom,event-threshold =3D <0> passes schema validation but leav=
es
the hardware reset default unchanged.  Adding minimum: 1 like
qcom,desc-threshold, or documenting that 0 keeps the hardware default, would
keep the schema and driver in sync.

> +  qcom,desc-threshold:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    minimum: 1
> +    maximum: 65535
> +    description:
> +      Descriptor count threshold programmed into the BAM.  Used by the
> +      IPA BAM (typically 0x10).

[Severity: Medium]
Should qcom,event-threshold and qcom,desc-threshold be in DT at all when
BAM_P_EVNT_GEN_TRSHLD is a per-pipe register and BAM_DESC_CNT_TRSHLD is
already programmed dynamically from dmaengine slave maxburst for non-IPA
BAMs?

Neither property specifies its unit.  Describing qcom,desc-threshold as a
descriptor count threshold also conflicts with bam_dma.c, which treats
DEFAULT_CNT_THRSHLD and the slave maxburst values written to
BAM_DESC_CNT_TRSHLD as bytes, inviting unit confusion.

qcom,desc-threshold omits default: 4 even though bam_dma_probe() falls back
to DEFAULT_CNT_THRSHLD (4) when the property is absent.

The schema also allows qcom,desc-threshold on any BAM node without requiring
qcom,ipa-bam, yet bam_apply_new_config() overwrites BAM_DESC_CNT_TRSHLD with
slave maxburst whenever !bdev->controlled_remotely && !bdev->ipa_bam,
silently discarding the DT value on non-IPA locally controlled BAMs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D5
